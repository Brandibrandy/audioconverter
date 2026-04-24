package com.audioconverter.util;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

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