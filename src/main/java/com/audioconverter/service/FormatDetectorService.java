package com.audioconverter.service;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;

public class FormatDetectorService {
    
    public static String detectFormat(File file) throws IOException {
        byte[] header = new byte[12];
        
        try (FileInputStream fis = new FileInputStream(file)) {
            int bytesRead = fis.read(header);
            if (bytesRead < 4) {
                return null;
            }
        }
        
        // Check MP3 (ID3 tag)
        if (header[0] == 0x49 && header[1] == 0x44 && header[2] == 0x33) {
            return "mp3";
        }
        
        // Check WAV (RIFF header)
        if (header[0] == 0x52 && header[1] == 0x49 && header[2] == 0x46 && header[3] == 0x46) {
            return "wav";
        }
        
        // Check FLAC
        if (header[0] == 0x66 && header[1] == 0x4C && header[2] == 0x61 && header[3] == 0x43) {
            return "flac";
        }
        
        // Check OGG
        if (header[0] == 0x4F && header[1] == 0x67 && header[2] == 0x67 && header[3] == 0x53) {
            return "ogg";
        }
        
        // Check M4A / AAC (ftyp box)
        if (header[4] == 0x66 && header[5] == 0x74 && header[6] == 0x79 && header[7] == 0x70) {
            return "m4a";
        }
        
        return null;
    }
    
    public static boolean isValidAudioFile(File file) throws IOException {
        String format = detectFormat(file);
        return format != null;
    }
}