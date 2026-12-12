package com.audioconverter.service;

import com.audioconverter.util.FFmpegUtil;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;
import java.util.concurrent.atomic.AtomicReference;
import java.util.function.IntConsumer;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class AudioConversionService {

    private static final Pattern DURATION_PATTERN =
        Pattern.compile("Duration:\\s*(\\d+):(\\d{2}):(\\d{2}(?:\\.\\d+)?)");
    private static final Pattern PROGRESS_MICROS_PATTERN = Pattern.compile("^out_time_us=(\\d+)$");
    private static final Pattern PROGRESS_TIME_PATTERN =
        Pattern.compile("^out_time=(\\d+):(\\d{2}):(\\d{2}(?:\\.\\d+)?)$");

    public boolean convertAudio(String inputPath, String outputPath, String targetFormat, String sessionId) {
        return convertAudio(inputPath, outputPath, targetFormat, sessionId, percentage -> { });
    }

    public boolean convertAudio(
            String inputPath,
            String outputPath,
            String targetFormat,
            String sessionId,
            IntConsumer progressListener) {
        Objects.requireNonNull(progressListener, "progressListener");

        File outputFile = new File(outputPath);
        File outputDir = outputFile.getParentFile();
        if (outputDir != null && !outputDir.exists() && !outputDir.mkdirs()) {
            System.err.println("Could not create output directory: " + outputDir);
            return false;
        }

        File inputFile = new File(inputPath);
        if (!inputFile.exists()) {
            System.err.println("Input file does not exist: " + inputPath);
            return false;
        }

        String[] command = buildFFmpegCommand(inputPath, outputPath, targetFormat);
        if (command == null) {
            System.err.println("No command built for format: " + targetFormat);
            return false;
        }

        double durationSeconds = 0;
        try {
            durationSeconds = FFmpegUtil.getAudioDurationSeconds(inputPath);
        } catch (IOException e) {
            System.err.println("Could not determine audio duration; reading it from FFmpeg output: " + e.getMessage());
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return false;
        }

        System.out.println("Starting audio conversion for session " + sessionId);
        ProcessBuilder processBuilder = new ProcessBuilder(command);
        processBuilder.redirectErrorStream(true);

        Process process = null;
        StringBuilder ffmpegOutput = new StringBuilder();
        AtomicReference<IOException> outputReadError = new AtomicReference<>();

        try {
            process = processBuilder.start();
            final Process conversionProcess = process;
            final double probedDurationSeconds = durationSeconds;
            Thread outputReader = new Thread(() -> {
                try (BufferedReader reader = new BufferedReader(
                        new InputStreamReader(conversionProcess.getInputStream(), StandardCharsets.UTF_8))) {
                    String line;
                    double mediaDurationSeconds = probedDurationSeconds;
                    while ((line = reader.readLine()) != null) {
                        ffmpegOutput.append(line).append('\n');
                        if (line.contains("error") || line.contains("Error")) {
                            System.err.println("FFmpeg [" + sessionId + "]: " + line);
                        }
                        if (mediaDurationSeconds <= 0) {
                            mediaDurationSeconds = parseDurationSeconds(line);
                        }
                        reportProgress(line, mediaDurationSeconds, progressListener);
                    }
                } catch (IOException e) {
                    outputReadError.set(e);
                }
            }, "ffmpeg-progress-" + sessionId);
            outputReader.setDaemon(true);
            outputReader.start();

            process.waitFor();
            outputReader.join();
            if (outputReadError.get() != null) {
                throw outputReadError.get();
            }

            int exitCode = process.exitValue();
            long outputSize = outputFile.exists() ? outputFile.length() : 0;
            boolean success = exitCode == 0 && outputSize > 0;
            System.out.println("FFmpeg exit code: " + exitCode + ", output size: " + outputSize + " bytes");
            if (!success) {
                System.err.println("FFmpeg conversion failed:\n" + ffmpegOutput);
            }
            return success;
        } catch (IOException e) {
            System.err.println("FFmpeg I/O error: " + e.getMessage());
            return false;
        } catch (InterruptedException e) {
            if (process != null) {
                process.destroyForcibly();
            }
            Thread.currentThread().interrupt();
            System.err.println("Audio conversion was interrupted");
            return false;
        }
    }

    private void reportProgress(String line, double durationSeconds, IntConsumer progressListener) {
        if (durationSeconds <= 0) {
            return;
        }

        long outputTimeMicros = parseOutputTimeMicros(line);
        if (outputTimeMicros < 0) {
            return;
        }

        double fraction = outputTimeMicros / (durationSeconds * 1_000_000d);
        int percentage = (int) Math.floor(fraction * 100d);
        progressListener.accept(Math.max(0, Math.min(99, percentage)));
    }

    private long parseOutputTimeMicros(String line) {
        Matcher microsMatcher = PROGRESS_MICROS_PATTERN.matcher(line);
        if (microsMatcher.matches()) {
            try {
                return Long.parseLong(microsMatcher.group(1));
            } catch (NumberFormatException e) {
                System.err.println("Invalid FFmpeg progress time: " + line);
                return -1;
            }
        }

        Matcher timeMatcher = PROGRESS_TIME_PATTERN.matcher(line);
        if (timeMatcher.matches()) {
            try {
                double seconds = parseClockSeconds(timeMatcher);
                return (long) (seconds * 1_000_000d);
            } catch (NumberFormatException e) {
                System.err.println("Invalid FFmpeg progress time: " + line);
            }
        }
        return -1;
    }

    private double parseDurationSeconds(String line) {
        Matcher matcher = DURATION_PATTERN.matcher(line);
        if (!matcher.find()) {
            return 0;
        }
        try {
            return parseClockSeconds(matcher);
        } catch (NumberFormatException e) {
            System.err.println("Invalid FFmpeg duration: " + line);
            return 0;
        }
    }

    private double parseClockSeconds(Matcher matcher) {
        double hours = Double.parseDouble(matcher.group(1));
        double minutes = Double.parseDouble(matcher.group(2));
        double seconds = Double.parseDouble(matcher.group(3));
        return hours * 3600d + minutes * 60d + seconds;
    }

    private String[] buildFFmpegCommand(String inputPath, String outputPath, String format) {
        String formatLower = format.toLowerCase();

        switch (formatLower) {
            case "mp3":
                return buildCommand(inputPath, outputPath, "-c:a", "libmp3lame", "-b:a", "128k");
            case "wav":
                return buildCommand(inputPath, outputPath, "-c:a", "pcm_s16le");
            case "ogg":
                return buildCommand(inputPath, outputPath, "-c:a", "libvorbis", "-b:a", "128k");
            case "aac":
                return buildCommand(inputPath, outputPath, "-c:a", "aac", "-b:a", "128k", "-aac_coder", "fast");
            case "flac":
                return buildCommand(inputPath, outputPath, "-c:a", "flac", "-compression_level", "5");
            case "m4a":
                return buildCommand(inputPath, outputPath, "-c:a", "aac", "-b:a", "128k",
                    "-aac_coder", "fast", "-movflags", "+faststart");
            case "wma":
                return buildCommand(inputPath, outputPath, "-c:a", "wmav2", "-b:a", "128k");
            case "opus":
                return buildCommand(inputPath, outputPath, "-c:a", "libopus", "-b:a", "128k",
                    "-compression_level", "5");
            default:
                return null;
        }
    }

    private String[] buildCommand(String inputPath, String outputPath, String... codecOptions) {
        List<String> command = new ArrayList<>();
        command.add("ffmpeg");
        command.add("-i");
        command.add(inputPath);
        command.add("-vn");
        command.add("-sn");
        command.add("-dn");
        command.addAll(Arrays.asList(codecOptions));
        command.add("-progress");
        command.add("pipe:1");
        command.add("-nostats");
        command.add("-y");
        command.add(outputPath);
        return command.toArray(new String[0]);
    }
}
