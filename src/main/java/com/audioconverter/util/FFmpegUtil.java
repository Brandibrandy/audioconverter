package com.audioconverter.util;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.TimeUnit;

public class FFmpegUtil {
    
    private static final List<String> SUPPORTED_INPUT_FORMATS = Arrays.asList(
        "mp3", "wav", "ogg", "aac", "flac", "m4a", "wma", "opus"
    );
    
    private static final List<String> SUPPORTED_OUTPUT_FORMATS = Arrays.asList(
        "mp3", "wav", "ogg", "aac", "flac", "m4a", "wma", "opus"
    );
    
    public static boolean isSupportedInputFormat(String format) {
        return SUPPORTED_INPUT_FORMATS.contains(format.toLowerCase());
    }
    
    public static boolean isSupportedOutputFormat(String format) {
        return SUPPORTED_OUTPUT_FORMATS.contains(format.toLowerCase());
    }
    
    public static List<String> getSupportedInputFormats() {
        return new ArrayList<>(SUPPORTED_INPUT_FORMATS);
    }
    
    public static List<String> getSupportedOutputFormats() {
        return new ArrayList<>(SUPPORTED_OUTPUT_FORMATS);
    }
    
    public static String getAudioMetadata(String audioPath) throws Exception {
        List<String> command = Arrays.asList(
            "ffprobe", "-v", "quiet", "-print_format", "json",
            "-show_format", "-show_streams", audioPath
        );
        
        ProcessBuilder pb = new ProcessBuilder(command);
        pb.redirectErrorStream(true);
        Process process = pb.start();
        
        StringBuilder output = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()))) {
            String line;
            while ((line = reader.readLine()) != null) {
                output.append(line);
            }
        }

        int exitCode = process.waitFor();
        if (exitCode == 0) {
            return output.toString();
        } else {
            throw new Exception("Failed to get audio metadata");
        }
    }

    public static double getAudioDurationSeconds(String audioPath) throws IOException, InterruptedException {
        List<String> command = Arrays.asList(
            "ffprobe", "-v", "error", "-show_entries", "format=duration",
            "-of", "default=noprint_wrappers=1:nokey=1", audioPath
        );

        Process process = new ProcessBuilder(command).redirectErrorStream(true).start();
        if (!process.waitFor(10, TimeUnit.SECONDS)) {
            process.destroyForcibly();
            throw new IOException("Timed out while reading audio duration");
        }

        StringBuilder output = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(
                new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8))) {
            String line;
            while ((line = reader.readLine()) != null) {
                output.append(line);
            }
        }

        if (process.exitValue() != 0) {
            throw new IOException("Could not read audio duration: " + output);
        }

        try {
            double durationSeconds = Double.parseDouble(output.toString().trim());
            if (!Double.isFinite(durationSeconds) || durationSeconds <= 0) {
                throw new IOException("Audio duration must be greater than zero");
            }
            return durationSeconds;
        } catch (NumberFormatException e) {
            throw new IOException("Could not parse audio duration: " + output, e);
        }
    }
    
    public static boolean validateFFmpegInstallation() {
        try {
            Process process = Runtime.getRuntime().exec(new String[]{"ffmpeg", "-version"});
            int exitCode = process.waitFor();
            return exitCode == 0;
        } catch (Exception e) {
            return false;
        }
    }
}