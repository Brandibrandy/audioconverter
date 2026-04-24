package com.audioconverter.service;

import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.util.concurrent.TimeUnit;

public class AudioConversionService {
    
    private static final int CONVERSION_TIMEOUT_SECONDS = 45; // 45 seconds for audio
    
    public boolean convertAudio(String inputPath, String outputPath, String targetFormat, String sessionId) {
        
        System.out.println("=== AudioConversionService.convertAudio STARTED ===");
        System.out.println("Input: " + inputPath);
        System.out.println("Output: " + outputPath);
        System.out.println("Target format: " + targetFormat);
        
        File outputFile = new File(outputPath);
        File outputDir = outputFile.getParentFile();
        if (outputDir != null && !outputDir.exists()) {
            outputDir.mkdirs();
        }
        
        File inputFile = new File(inputPath);
        if (!inputFile.exists()) {
            System.err.println("Input file does not exist: " + inputPath);
            return false;
        }
        
        System.out.println("Input file size: " + inputFile.length() + " bytes");
        
        String[] command = buildFFmpegCommand(inputPath, outputPath, targetFormat);
        
        if (command == null) {
            System.err.println("No command built for format: " + targetFormat);
            return false;
        }
        
        System.out.println("FFmpeg command: " + String.join(" ", command));
        
        ProcessBuilder processBuilder = new ProcessBuilder(command);
        processBuilder.redirectErrorStream(true);
        
        try {
            Process process = processBuilder.start();
            
            StringBuilder ffmpegOutput = new StringBuilder();
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    ffmpegOutput.append(line).append("\n");
                    if (line.contains("error") || line.contains("Error") || line.contains("frame=")) {
                        System.out.println("FFmpeg [" + sessionId + "]: " + line);
                    }
                }
            }
            
            boolean finished = process.waitFor(CONVERSION_TIMEOUT_SECONDS, TimeUnit.SECONDS);
            int exitCode = process.exitValue();
            
            System.out.println("FFmpeg exit code: " + exitCode);
            System.out.println("FFmpeg finished in time: " + finished);
            
            if (!finished) {
                process.destroyForcibly();
                System.err.println("FFmpeg timed out after " + CONVERSION_TIMEOUT_SECONDS + " seconds");
                return false;
            }
            
            boolean fileExists = outputFile.exists();
            long fileSize = fileExists ? outputFile.length() : 0;
            
            System.out.println("Output file exists: " + fileExists);
            System.out.println("Output file path: " + outputPath);
            System.out.println("Output file size: " + fileSize + " bytes");
            
            boolean success = exitCode == 0 && fileExists && fileSize > 0;
            System.out.println("Conversion success: " + success);
            
            if (!success && exitCode != 0) {
                System.err.println("FFmpeg error output: " + ffmpegOutput.toString());
            }
            
            return success;
            
        } catch (Exception e) {
            System.err.println("FFmpeg exception: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    private String[] buildFFmpegCommand(String inputPath, String outputPath, String format) {
        
        String formatLower = format.toLowerCase();
        
        switch (formatLower) {
            case "mp3":
                return new String[]{
                    "ffmpeg", "-i", inputPath,
                    "-c:a", "libmp3lame", "-b:a", "128k",
                    "-y", outputPath
                };
                
            case "wav":
                return new String[]{
                    "ffmpeg", "-i", inputPath,
                    "-c:a", "pcm_s16le",
                    "-y", outputPath
                };
                
            case "ogg":
                return new String[]{
                    "ffmpeg", "-i", inputPath,
                    "-c:a", "libvorbis", "-b:a", "128k",
                    "-y", outputPath
                };
                
            case "aac":
                return new String[]{
                    "ffmpeg", "-i", inputPath,
                    "-c:a", "aac", "-b:a", "128k",
                    "-y", outputPath
                };
                
            case "flac":
                return new String[]{
                    "ffmpeg", "-i", inputPath,
                    "-c:a", "flac", "-compression_level", "5",
                    "-y", outputPath
                };
                
            case "m4a":
                return new String[]{
                    "ffmpeg", "-i", inputPath,
                    "-c:a", "aac", "-b:a", "128k",
                    "-movflags", "+faststart",
                    "-y", outputPath
                };
                
            case "wma":
                return new String[]{
                    "ffmpeg", "-i", inputPath,
                    "-c:a", "wmav2", "-b:a", "128k",
                    "-y", outputPath
                };
                
            case "opus":
                return new String[]{
                    "ffmpeg", "-i", inputPath,
                    "-c:a", "libopus", "-b:a", "128k",
                    "-y", outputPath
                };
                
            default:
                return null;
        }
    }
}