package com.audioconverter.servlet;

import com.audioconverter.util.FFmpegUtil;
import com.audioconverter.util.JsonUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/formats")
public class FormatServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        Map<String, Object> formatsMap = new HashMap<>();
        formatsMap.put("inputFormats", FFmpegUtil.getSupportedInputFormats());
        formatsMap.put("outputFormats", FFmpegUtil.getSupportedOutputFormats());
        
        Map<String, String> formatDescriptions = new HashMap<>();
        formatDescriptions.put("mp3", "MP3 - Most compatible, good quality");
        formatDescriptions.put("wav", "WAV - Uncompressed, highest quality");
        formatDescriptions.put("ogg", "OGG - Open source, good compression");
        formatDescriptions.put("aac", "AAC - Advanced Audio Coding");
        formatDescriptions.put("flac", "FLAC - Lossless compression");
        formatDescriptions.put("m4a", "M4A - Apple audio format");
        formatDescriptions.put("wma", "WMA - Windows Media Audio");
        formatDescriptions.put("opus", "OPUS - Modern, high efficiency");
        
        formatsMap.put("descriptions", formatDescriptions);
        
        String jsonResponse = JsonUtil.toJson(formatsMap);
        
        PrintWriter out = response.getWriter();
        out.print(jsonResponse);
        out.flush();
    }
}