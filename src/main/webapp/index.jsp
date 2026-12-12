<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Clear any previous session attributes for fresh start
    session.removeAttribute("uploadSuccess");
    session.removeAttribute("conversionStatus");
    session.removeAttribute("conversionError");
    session.removeAttribute("conversionProgress");
    session.removeAttribute("conversionComplete");
    session.removeAttribute("conversionSuccess");
%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <meta name="theme-color" content="#667eea">
    <meta name="description" content="Free online audio converter. Convert MP3, WAV, OGG, AAC, FLAC, M4A, WMA, OPUS. Fast, secure, and no registration required.">
    <title>Audio Converter - Convert Any Audio Format Online Free</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: #1e293b;
        }
        
        .container {
            max-width: 700px;
            margin: 0 auto;
            padding: 24px 20px;
        }
        
        .hero {
            text-align: center;
            padding: 40px 20px;
            color: white;
        }
        
        .hero h1 {
            font-size: clamp(2rem, 7vw, 3rem);
            font-weight: 800;
            margin-bottom: 12px;
            animation: fadeInDown 0.6s ease;
            letter-spacing: -0.02em;
        }
        
        .hero p {
            font-size: clamp(1rem, 4vw, 1.2rem);
            opacity: 0.92;
            animation: fadeInUp 0.6s ease;
        }
        
        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .main-card {
            background: rgba(255,255,255,0.98);
            backdrop-filter: blur(10px);
            border-radius: 32px;
            padding: clamp(24px, 6vw, 40px);
            box-shadow: 0 25px 50px -12px rgba(0,0,0,0.25);
            animation: fadeIn 0.6s ease;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.96); }
            to { opacity: 1; transform: scale(1); }
        }
        
        .upload-area {
            border: 2px dashed #cbd5e1;
            border-radius: 24px;
            padding: clamp(40px, 8vw, 60px) clamp(20px, 5vw, 30px);
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            background: #f8fafc;
        }
        
        .upload-area:hover {
            border-color: #667eea;
            background: #f1f5f9;
            transform: translateY(-3px);
        }
        
        .upload-area.drag-over {
            border-color: #10b981;
            background: #ecfdf5;
            transform: scale(1.01);
        }
        
        .upload-icon {
            font-size: clamp(3rem, 10vw, 4rem);
            margin-bottom: 16px;
            transition: transform 0.3s ease;
            display: inline-block;
        }
        
        .upload-area:hover .upload-icon {
            transform: scale(1.1);
        }
        
        .upload-area h3 {
            color: #1e293b;
            margin-bottom: 8px;
            font-size: clamp(1.1rem, 4vw, 1.3rem);
            font-weight: 600;
        }
        
        .upload-area p {
            color: #64748b;
            font-size: clamp(0.75rem, 3vw, 0.85rem);
        }
        
        #fileInput {
            display: none;
        }
        
        .file-info-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 24px;
            padding: 24px;
            color: white;
            animation: slideUp 0.5s ease;
        }
        
        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .file-info-card .file-icon {
            font-size: 3rem;
            text-align: center;
            margin-bottom: 12px;
        }
        
        .file-info-card .file-name {
            font-size: 1rem;
            font-weight: 500;
            text-align: center;
            word-break: break-all;
            margin-bottom: 16px;
            opacity: 0.95;
        }
        
        .file-details-grid {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-bottom: 16px;
        }
        
        .file-detail-item {
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            border-radius: 14px;
            padding: 10px 20px;
            text-align: center;
        }
        
        .file-detail-item .label {
            font-size: 0.7rem;
            opacity: 0.8;
            letter-spacing: 0.5px;
        }
        
        .file-detail-item .value {
            font-size: 1rem;
            font-weight: 700;
            margin-top: 4px;
        }
        
        .change-file-btn {
            background: rgba(255,255,255,0.2);
            border: none;
            color: white;
            padding: 10px 24px;
            border-radius: 40px;
            cursor: pointer;
            font-size: 0.85rem;
            font-weight: 500;
            transition: all 0.3s ease;
            width: 100%;
        }
        
        .change-file-btn:hover {
            background: rgba(255,255,255,0.35);
            transform: translateY(-2px);
        }
        
        .format-section {
            margin-top: 28px;
        }
        
        .format-section label {
            display: block;
            font-weight: 600;
            margin-bottom: 10px;
            color: #1e293b;
            font-size: 0.9rem;
        }
        
        .format-select {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e2e8f0;
            border-radius: 16px;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            cursor: pointer;
            background: white;
            font-family: 'Inter', sans-serif;
        }
        
        .format-select:hover {
            border-color: #667eea;
        }
        
        .format-select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.2);
        }
        
        .format-info {
            margin-top: 10px;
            font-size: 0.75rem;
            color: #64748b;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .format-info::before {
            content: "🎵";
            font-size: 0.8rem;
        }

        .format-info:empty::before {
            display: none;
        }
        
        .convert-btn {
            width: 100%;
            margin-top: 28px;
            padding: 16px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 16px;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        
        .convert-btn:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px -5px rgba(102,126,234,0.4);
        }
        
        .convert-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }
        
        .convert-btn .btn-text {
            position: relative;
            z-index: 1;
        }
        
        /* Inline Loading Indicator */
        .inline-loading {
            display: none;
            margin-top: 20px;
            padding: 20px;
            background: #f8fafc;
            border-radius: 20px;
            text-align: center;
            animation: fadeIn 0.3s ease;
        }
        
        .inline-loading .loading-spinner-small {
            width: 40px;
            height: 40px;
            margin: 0 auto 15px;
            border: 3px solid #e2e8f0;
            border-top: 3px solid #667eea;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }
        
        .inline-loading p {
            color: #667eea;
            font-size: 0.9rem;
            font-weight: 500;
        }
        
        .conversion-section {
            margin-top: 28px;
            display: none;
            animation: fadeIn 0.4s ease;
        }
        
        .progress-container {
            margin: 20px 0;
        }
        
        /* Taller progress bar to show percentage clearly */
        .progress-bar {
            position: relative;
            width: 100%;
            height: 36px;
            background: #e2e8f0;
            border-radius: 18px;
            overflow: hidden;
        }

        .progress-label {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 8px;
            color: #64748b;
            font-size: 0.8rem;
        }

        .progress-label strong {
            color: #4f46e5;
            font-size: 0.95rem;
            font-variant-numeric: tabular-nums;
        }
        
        .progress-fill {
            width: 0%;
            height: 100%;
            border-radius: inherit;
            background: linear-gradient(100deg, #4f46e5 0%, #2563eb 55%, #0ea5e9 100%);
            transition: width 220ms cubic-bezier(0.2, 0.75, 0.25, 1);
            position: relative;
            overflow: hidden;
        }
        
        .progress-fill::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, 
                rgba(255,255,255,0) 0%, 
                rgba(255,255,255,0.3) 50%, 
                rgba(255,255,255,0) 100%);
            animation: shimmer 1.5s infinite;
            pointer-events: none;
        }
        
        @keyframes shimmer {
            0% { transform: translateX(-100%); }
            100% { transform: translateX(100%); }
        }
        
        .progress-text {
            color: #475569;
            font-size: 0.85rem;
            margin-top: 12px;
            text-align: center;
            font-weight: 500;
        }
        
        .spinner-container {
            margin: 25px auto;
            position: relative;
            width: 60px;
            height: 60px;
        }
        
        .spinner {
            position: absolute;
            width: 100%;
            height: 100%;
            border: 3px solid #e2e8f0;
            border-top: 3px solid #667eea;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }
        
        .spinner-inner {
            position: absolute;
            top: 14px;
            left: 14px;
            width: 32px;
            height: 32px;
            border: 2px solid #e2e8f0;
            border-bottom: 2px solid #764ba2;
            border-radius: 50%;
            animation: spinReverse 0.6s linear infinite;
        }
        
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        
        @keyframes spinReverse {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(-360deg); }
        }
        
        .time-elapsed {
            font-size: 0.75rem;
            color: #94a3b8;
            margin-top: 12px;
            text-align: center;
            font-family: monospace;
            font-weight: 500;
        }
        
        .success-message {
            background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
            border-radius: 20px;
            padding: 24px;
            text-align: center;
            margin-top: 24px;
            display: none;
            animation: bounceIn 0.5s ease;
            border: 1px solid #bbf7d0;
        }
        
        @keyframes bounceIn {
            0% { opacity: 0; transform: scale(0.9); }
            50% { opacity: 1; transform: scale(1.02); }
            100% { opacity: 1; transform: scale(1); }
        }
        
        .success-message p {
            color: #166534;
            font-weight: 700;
            margin-bottom: 18px;
            font-size: 1rem;
        }
        
        .btn-download {
            background: linear-gradient(135deg, #22c55e 0%, #16a34a 100%);
            color: white;
            border: none;
            padding: 12px 32px;
            border-radius: 40px;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .btn-download:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px -5px rgba(34,197,94,0.4);
        }
        
        .btn-reset {
            margin-top: 14px;
            background: #e2e8f0;
            color: #1e293b;
            border: none;
            padding: 10px 28px;
            border-radius: 40px;
            font-size: 0.85rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .btn-reset:hover {
            background: #cbd5e1;
            transform: translateY(-2px);
        }
        
        .supported-formats {
            margin-top: 28px;
            padding-top: 24px;
            border-top: 1px solid #e2e8f0;
        }
        
        .supported-formats h4 {
            color: #1e293b;
            margin-bottom: 14px;
            font-size: 0.85rem;
            font-weight: 600;
        }
        
        .format-badges {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 10px;
        }
        
        .badge {
            padding: 6px 14px;
            background: #f1f5f9;
            border-radius: 30px;
            font-size: 0.7rem;
            font-weight: 500;
            color: #475569;
            transition: all 0.3s ease;
            cursor: pointer;
        }
        
        .badge:hover {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            transform: translateY(-3px);
        }
        
        /* ===== TOAST NOTIFICATION - Fixed Top-Right ===== */
        .page-toast {
            position: fixed;
            top: 10px;
            right: 3px;
            background: #1e293b;
            border-radius: 12px;
            box-shadow: 0 10px 25px -5px rgba(0,0,0,0.3);
            z-index: 9999;
            border-left: 4px solid #22c55e;
            opacity: 0;
            visibility: hidden;
            transition: all 0.3s ease;
        }

        .page-toast.show {
            opacity: 1;
            visibility: visible;
            animation: slideInRight 0.3s ease;
        }

        .page-toast.hide {
            animation: fadeOutToast 0.5s ease forwards;
        }

        .toast-content {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 14px 24px;
        }

        .toast-icon {
            font-size: 1.2rem;
            color: white;
        }

        .toast-message-text {
            color: white;
            font-size: 0.9rem;
            font-weight: 500;
        }

        @keyframes slideInRight {
            from { transform: translateX(100%); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }

        @keyframes fadeOutToast {
            to { opacity: 0; visibility: hidden; }
        }

        /* Mobile responsive - adjust for small screens */
        @media (max-width: 768px) {
            .page-toast {
                top: 70px;
                right: 15px;
                left: auto;
            }
        }

        @media (max-width: 480px) {
            .page-toast {
                top: 60px;
                right: 10px;
                left: 10px;
            }
            .toast-content {
                justify-content: center;
            }
        }
        
        .error-message {
            background: #fef2f2;
            color: #dc2626;
            padding: 14px;
            border-radius: 16px;
            margin-top: 16px;
            display: none;
            font-size: 0.85rem;
            text-align: center;
            font-weight: 500;
            border: 1px solid #fecaca;
        }
        
        .error-message.show {
            display: block;
            animation: shake 0.4s ease;
        }
        
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }
        
        .footer-note {
            text-align: center;
            margin-top: 24px;
            color: rgba(255,255,255,0.7);
            font-size: 0.7rem;
        }
        
        .loading-dots {
            display: inline-block;
            animation: dots 1.5s steps(4, end) infinite;
        }
        
        @keyframes dots {
            0%, 20% { content: '.'; }
            40% { content: '..'; }
            60%, 100% { content: '...'; }
        }
        
        @media (max-width: 480px) {
            .container { padding: 16px; }
            .page-toast { bottom: 20px; right: 20px; left: 20px; }
            .toast-content { justify-content: center; }
            .main-card { padding: 20px; }
            .file-details-grid { gap: 12px; }
            .file-detail-item { padding: 8px 16px; }
            .progress-bar { height: 32px; }
            .progress-fill { font-size: 0.8rem; }
        }

        body {
            background:
                radial-gradient(ellipse at 12% 0%, rgba(199, 210, 254, 0.48), transparent 34rem),
                radial-gradient(ellipse at 92% 10%, rgba(186, 230, 253, 0.38), transparent 30rem),
                #f5f7fb;
            color: #172033;
            transition: background-color 180ms ease, color 180ms ease;
        }

        .container {
            max-width: 820px;
            padding: 30px 24px 12px;
        }

        .hero {
            padding: 54px 20px 34px;
            color: #172554;
        }

        .hero h1 {
            margin-bottom: 14px;
            font-size: clamp(2.15rem, 6vw, 3.45rem);
            letter-spacing: -0.055em;
        }

        .hero p {
            max-width: 580px;
            margin: 0 auto;
            color: #59677f;
            font-size: clamp(1rem, 2.4vw, 1.15rem);
            line-height: 1.7;
        }

        .main-card {
            padding: clamp(22px, 5vw, 38px);
            border: 1px solid rgba(226, 232, 240, 0.9);
            border-radius: 26px;
            background: rgba(255, 255, 255, 0.96);
            box-shadow: 0 24px 64px rgba(30, 41, 59, 0.1), 0 3px 10px rgba(30, 41, 59, 0.04);
        }

        .upload-area {
            border: 1.5px dashed #b9c5d8;
            border-radius: 20px;
            background: #f8faff;
            transition: border-color 180ms ease, background-color 180ms ease, transform 180ms ease;
        }

        .upload-area:hover,
        .upload-area:focus-visible {
            border-color: #6366f1;
            background: #f1f4ff;
            outline: none;
        }

        .upload-area.drag-over {
            border-color: #0f9f8f;
            background: #ecfdf8;
        }

        .upload-icon {
            color: #4f46e5;
        }

        .format-section label {
            margin-bottom: 12px;
            color: #25324a;
        }

        .format-select {
            min-height: 52px;
            border: 1px solid #d8e0ec;
            border-radius: 13px;
            color: #263248;
        }

        .format-select:focus {
            border-color: #6366f1;
            box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.13);
        }

        .convert-btn {
            min-height: 54px;
            border-radius: 13px;
            background: linear-gradient(110deg, #4f46e5, #2563eb);
            box-shadow: 0 8px 18px rgba(79, 70, 229, 0.18);
        }

        .convert-btn:disabled {
            box-shadow: none;
        }

        .supported-formats {
            border-color: #e8edf5;
        }

        .badge {
            padding: 7px 13px;
            border: 1px solid #e1e7f0;
            background: #f8faff;
            color: #526078;
            cursor: pointer;
            font: inherit;
            font-size: 0.7rem;
        }

        .badge:hover {
            border-color: transparent;
        }

        .page-toast {
            top: 92px;
            right: max(20px, calc((100vw - 1200px) / 2));
            left: auto;
            max-width: min(420px, calc(100vw - 32px));
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-left: 4px solid #10b981;
        }

        .page-toast--error {
            border-left-color: #f87171;
        }

        .page-toast--info {
            border-left-color: #60a5fa;
        }

        .page-toast .toast-content {
            padding: 14px 18px;
        }

        .page-toast .toast-message-text {
            line-height: 1.45;
        }

        .footer-note {
            color: #718096;
            font-size: 0.78rem;
        }

        .error-message {
            text-align: left;
        }

        .upload-area:focus-visible,
        button:focus-visible,
        a:focus-visible,
        .badge:focus-visible {
            outline: 3px solid rgba(79, 70, 229, 0.45);
            outline-offset: 3px;
        }

        body.dark-mode {
            background: #0b1220;
            color: #e2e8f0;
        }

        body.dark-mode .hero,
        body.dark-mode .hero h1,
        body.dark-mode .format-section label,
        body.dark-mode .upload-area h3,
        body.dark-mode .supported-formats h4 {
            color: #e2e8f0;
        }

        body.dark-mode .hero p,
        body.dark-mode .footer-note,
        body.dark-mode .upload-area p,
        body.dark-mode .format-info {
            color: #a7b4c8;
        }

        body.dark-mode .main-card {
            border-color: #273449;
            background: #131e31;
            box-shadow: 0 24px 64px rgba(0, 0, 0, 0.24);
        }

        body.dark-mode .upload-area,
        body.dark-mode .inline-loading {
            border-color: #3a4960;
            background: #18253b;
        }

        body.dark-mode .format-select {
            border-color: #3a4960;
            background: #101a2b;
            color: #e2e8f0;
        }

        body.dark-mode .supported-formats {
            border-color: #2a3850;
        }

        body.dark-mode .badge {
            border-color: #34445c;
            background: #1a2940;
            color: #cbd5e1;
        }

        body.dark-mode .progress-bar {
            background: #29374d;
        }

        body.dark-mode .progress-text,
        body.dark-mode .time-elapsed {
            color: #a7b4c8;
        }

        body.dark-mode .progress-label {
            color: #a7b4c8;
        }

        body.dark-mode .progress-label strong {
            color: #a5b4fc;
        }

        @media (max-width: 700px) {
            .container {
                padding-top: 18px;
            }

            .hero {
                padding: 42px 12px 28px;
            }
        }

        @media (max-width: 480px) {
            .container {
                padding: 10px 14px 8px;
            }

            .hero {
                padding: 38px 8px 24px;
            }

            .main-card {
                padding: 20px 16px;
                border-radius: 20px;
            }

            .upload-area {
                padding: 38px 16px;
            }

            .page-toast {
                top: auto;
                right: 12px;
                bottom: 14px;
                left: 12px;
                max-width: none;
            }

            .page-toast .toast-content {
                justify-content: flex-start;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            *,
            *::before,
            *::after {
                scroll-behavior: auto !important;
                animation-duration: 0.01ms !important;
                animation-iteration-count: 1 !important;
                transition-duration: 0.01ms !important;
            }
        }
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />
    <div id="pageToast" class="page-toast" role="status" aria-live="polite" aria-atomic="true">
        <div class="toast-content">
            <span class="toast-icon" id="toastIcon" aria-hidden="true">✓</span>
            <span class="toast-message-text" id="toastMessage"></span>
        </div>
    </div>
    
    <div class="container">
        <div class="hero">
            <h1>🎵 Audio Converter</h1>
            <p>Convert your audio to the format you need. Fast, simple, and no account required.</p>
        </div>
        
        <div class="main-card">
            <!-- Upload Area -->
            <div id="uploadArea" class="upload-area" role="button" tabindex="0"
                 aria-label="Choose an audio file or drag and drop it here" aria-controls="fileInput">
                <div class="upload-icon">🎧</div>
                <h3>Click or drag & drop to upload</h3>
                <p>MP3, WAV, OGG, AAC, FLAC, M4A, WMA, OPUS (Max 500MB)</p>
                <input type="file" name="audioFile" id="fileInput" accept=".mp3,.wav,.ogg,.aac,.flac,.m4a,.wma,.opus,audio/*">
            </div>
            
            <!-- File Info Card -->
            <div id="fileInfoCard" style="display: none;">
                <div class="file-info-card">
                    <div class="file-icon">🎵</div>
                    <div class="file-name" id="displayFileName"></div>
                    <div class="file-details-grid">
                        <div class="file-detail-item">
                            <div class="label">Size</div>
                            <div class="value" id="displayFileSize"></div>
                        </div>
                        <div class="file-detail-item">
                            <div class="label">Format</div>
                            <div class="value" id="displayFileFormat"></div>
                        </div>
                    </div>
                    <button type="button" class="change-file-btn" onclick="resetFile()">📁 Change file</button>
                </div>
            </div>
            
            <!-- Format Selection -->
            <div class="format-section">
                <label for="targetFormat">🎯 Convert to</label>
                <select id="targetFormat" class="format-select" required>
                    <option value="">Select format...</option>
                    <option value="mp3">MP3 — Most compatible, great quality</option>
                    <option value="wav">WAV — Uncompressed, studio quality</option>
                    <option value="ogg">OGG — Open source, efficient</option>
                    <option value="aac">AAC — Advanced Audio Coding</option>
                    <option value="flac">FLAC — Lossless, perfect archive</option>
                    <option value="m4a">M4A — Apple optimized</option>
                    <option value="wma">WMA — Windows compatible</option>
                    <option value="opus">OPUS — Modern, high efficiency</option>
                </select>
                <div class="format-info" id="formatInfo"></div>
            </div>
            
            <!-- Convert Button -->
            <button class="convert-btn" id="convertBtn" disabled>
                <span class="btn-text">🎚️ Convert Audio</span>
            </button>
            
            <!-- Inline Loading Indicator -->
            <div id="inlineLoading" class="inline-loading">
                <div class="loading-spinner-small"></div>
                <p>Uploading your audio<span class="loading-dots"></span></p>
            </div>
            
            <!-- Conversion Animation Section -->
            <div id="conversionSection" class="conversion-section">
                <div class="spinner-container">
                    <div class="spinner"></div>
                    <div class="spinner-inner"></div>
                </div>
                <div class="progress-container">
                    <div class="progress-label">
                        <span>Conversion progress</span>
                        <strong id="progressPercent">0%</strong>
                    </div>
                    <div class="progress-bar" id="progressBar" role="progressbar"
                         aria-label="Audio conversion progress" aria-valuemin="0"
                         aria-valuemax="100" aria-valuenow="0" aria-valuetext="0 percent">
                        <div class="progress-fill" id="progressFill"></div>
                    </div>
                    <div class="progress-text" id="progressText">Starting conversion...</div>
                    <div class="time-elapsed" id="timeElapsed">Elapsed: 0s</div>
                </div>
            </div>
            
            <!-- Success Section -->
            <div id="successSection" class="success-message">
                <p>✅ Conversion completed successfully!</p>
                <button onclick="downloadFile()" class="btn-download">⬇️ Download converted audio</button>
                <div><button onclick="resetAll()" class="btn-reset">🔄 Convert another audio</button></div>
            </div>
            
            <!-- Fixed Toast Notification Element -->
            
            
            <!-- Supported Formats -->
            <div class="supported-formats">
                <h4>📋 Supported formats</h4>
                <div class="format-badges">
                    <button class="badge" type="button" onclick="selectFormat('mp3')">MP3</button>
                    <button class="badge" type="button" onclick="selectFormat('wav')">WAV</button>
                    <button class="badge" type="button" onclick="selectFormat('ogg')">OGG</button>
                    <button class="badge" type="button" onclick="selectFormat('aac')">AAC</button>
                    <button class="badge" type="button" onclick="selectFormat('flac')">FLAC</button>
                    <button class="badge" type="button" onclick="selectFormat('m4a')">M4A</button>
                    <button class="badge" type="button" onclick="selectFormat('wma')">WMA</button>
                    <button class="badge" type="button" onclick="selectFormat('opus')">OPUS</button>
                </div>
            </div>
            
            <!-- Error Message -->
            <div class="error-message" id="errorMessage" role="alert"></div>
        </div>
        
        <div class="footer-note">
            500 MB maximum file size • No registration required
        </div>
    </div>
    
    <jsp:include page="footer.jsp" />
    
    <script>
        // DOM Elements
        const uploadArea = document.getElementById('uploadArea');
        const fileInput = document.getElementById('fileInput');
        const fileInfoCard = document.getElementById('fileInfoCard');
        const displayFileName = document.getElementById('displayFileName');
        const displayFileSize = document.getElementById('displayFileSize');
        const displayFileFormat = document.getElementById('displayFileFormat');
        const convertBtn = document.getElementById('convertBtn');
        const targetFormat = document.getElementById('targetFormat');
        const formatInfo = document.getElementById('formatInfo');
        const errorMessage = document.getElementById('errorMessage');
        const conversionSection = document.getElementById('conversionSection');
        const successSection = document.getElementById('successSection');
        const progressBar = document.getElementById('progressBar');
        const progressFill = document.getElementById('progressFill');
        const progressPercent = document.getElementById('progressPercent');
        const progressText = document.getElementById('progressText');
        const timeElapsed = document.getElementById('timeElapsed');
        const inlineLoading = document.getElementById('inlineLoading');
        const pageToast = document.getElementById('pageToast');
        const toastIcon = document.getElementById('toastIcon');
        const toastMessage = document.getElementById('toastMessage');
        
        let selectedFile = null;
        let startTime = null;
        let elapsedInterval = null;
        let pollInterval = null;
        let toastTimeout = null;
        let errorTimeout = null;
        
        const formatDescriptions = {
            'mp3': '🎵 MP3 — Most compatible, great quality',
            'wav': '🎶 WAV — Uncompressed, studio quality',
            'ogg': '🎙️ OGG — Open source, great compression',
            'aac': '🎧 AAC — Advanced Audio Coding',
            'flac': '💿 FLAC — Lossless, perfect quality',
            'm4a': '🍎 M4A — Apple optimized format',
            'wma': '💻 WMA — Windows compatible',
            'opus': '⚡ OPUS — Modern, low latency'
        };
        
        function showToast(message, icon = '✓', type = 'success') {
            if (toastTimeout) clearTimeout(toastTimeout);
            pageToast.classList.remove('page-toast--error', 'page-toast--info', 'hide');
            if (type !== 'success') pageToast.classList.add('page-toast--' + type);
            pageToast.setAttribute('role', type === 'error' ? 'alert' : 'status');
            pageToast.setAttribute('aria-live', type === 'error' ? 'assertive' : 'polite');
            toastIcon.textContent = icon;
            toastMessage.textContent = message || 'Notification';
            pageToast.classList.add('show');

            toastTimeout = setTimeout(() => {
                pageToast.classList.remove('show');
                pageToast.classList.add('hide');
                toastTimeout = setTimeout(() => {
                    pageToast.classList.remove('hide');
                }, 350);
            }, 4000);
        }
        
        function selectFormat(format) {
            targetFormat.value = format;
            targetFormat.dispatchEvent(new Event('change'));
            document.querySelector('.format-section').scrollIntoView({ behavior: 'smooth', block: 'center' });
        }
        
        targetFormat.addEventListener('change', function() {
            const format = this.value;
            if (format && formatDescriptions[format]) {
                formatInfo.textContent = formatDescriptions[format];
                formatInfo.style.color = '#667eea';
            } else {
                formatInfo.textContent = '';
            }
            checkFormValidity();
        });
        
        uploadArea.addEventListener('click', () => fileInput.click());
        uploadArea.addEventListener('keydown', (event) => {
            if (event.key === 'Enter' || event.key === ' ') {
                event.preventDefault();
                fileInput.click();
            }
        });
        
        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            uploadArea.classList.add('drag-over');
        });
        
        uploadArea.addEventListener('dragleave', () => {
            uploadArea.classList.remove('drag-over');
        });
        
        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            uploadArea.classList.remove('drag-over');
            const files = e.dataTransfer.files;
            if (files.length > 0) handleFileSelect(files[0]);
        });
        
        fileInput.addEventListener('change', (e) => {
            if (e.target.files.length > 0) handleFileSelect(e.target.files[0]);
        });
        
        function handleFileSelect(file) {
            const maxSize = 500 * 1024 * 1024;
            const extension = file.name.includes('.') ? file.name.split('.').pop().toLowerCase() : '';
            
            if (file.size > maxSize) {
                fileInput.value = '';
                checkFormValidity();
                showError('File too large. Maximum size is 500MB.');
                return;
            }

            if (!formatDescriptions[extension]) {
                fileInput.value = '';
                checkFormValidity();
                showError('Unsupported audio format. Choose MP3, WAV, OGG, AAC, FLAC, M4A, WMA, or OPUS.');
                return;
            }
            
            selectedFile = file;
            
            displayFileName.textContent = file.name.length > 50 ? file.name.substring(0, 47) + '...' : file.name;
            displayFileSize.textContent = formatFileSize(file.size);
            displayFileFormat.textContent = extension.toUpperCase();
            
            uploadArea.style.opacity = '0';
            setTimeout(() => {
                uploadArea.style.display = 'none';
                fileInfoCard.style.display = 'block';
                fileInfoCard.style.opacity = '0';
                fileInfoCard.style.transform = 'translateY(20px)';
                setTimeout(() => {
                    fileInfoCard.style.opacity = '1';
                    fileInfoCard.style.transform = 'translateY(0)';
                }, 50);
            }, 200);
            
            hideError();
            checkFormValidity();
            showToast('Audio loaded successfully!', '🎵');
        }
        
        function resetFile() {
            selectedFile = null;
            fileInput.value = '';
            
            fileInfoCard.style.opacity = '0';
            fileInfoCard.style.transform = 'translateY(20px)';
            setTimeout(() => {
                fileInfoCard.style.display = 'none';
                uploadArea.style.display = 'block';
                uploadArea.style.opacity = '0';
                setTimeout(() => {
                    uploadArea.style.opacity = '1';
                }, 50);
            }, 200);
            
            convertBtn.disabled = true;
            targetFormat.value = '';
            formatInfo.textContent = '';
            showToast('File selection cleared', '📁');
        }
        
        async function fullReset() {
            if (elapsedInterval) clearInterval(elapsedInterval);
            if (pollInterval) clearTimeout(pollInterval);
            
            try {
                const response = await fetch('${pageContext.request.contextPath}/clear', {
                method: 'POST',
                cache: 'no-store'
                });
                if (!response.ok) throw new Error('Reset request failed.');
                window.location.reload();
            } catch (error) {
                showError('Could not reset the conversion. Please try again.');
            }
        }
        
        function resetAll() {
            fullReset();
        }
        
        function formatFileSize(bytes) {
            if (bytes < 1024) return bytes + ' B';
            if (bytes < 1024 * 1024) return (bytes / 1024).toFixed(1) + ' KB';
            return (bytes / (1024 * 1024)).toFixed(1) + ' MB';
        }
        
        function checkFormValidity() {
            convertBtn.disabled = !(selectedFile && targetFormat.value);
        }
        
        function showError(message) {
            errorMessage.textContent = message;
            errorMessage.classList.add('show');
            showToast(message, '!', 'error');
            if (errorTimeout) clearTimeout(errorTimeout);
            errorTimeout = setTimeout(() => {
                errorMessage.classList.remove('show');
                errorTimeout = null;
            }, 5000);
        }
        
        function hideError() {
            errorMessage.classList.remove('show');
            if (errorTimeout) clearTimeout(errorTimeout);
            errorTimeout = null;
        }
        
        function updateElapsedTime() {
            if (!startTime) return;
            const elapsed = Math.floor((Date.now() - startTime) / 1000);
            const minutes = Math.floor(elapsed / 60);
            const seconds = elapsed % 60;
            timeElapsed.textContent = minutes > 0 ? `Elapsed: ${minutes}m ${seconds}s` : `Elapsed: ${seconds}s`;
        }
        
        async function uploadFile() {
            const formData = new FormData();
            formData.append('audioFile', selectedFile);
            formData.append('targetFormat', targetFormat.value);
            
            // Show inline loading animation
            if (inlineLoading) inlineLoading.style.display = 'block';
            convertBtn.disabled = true;
            
            try {
                const response = await fetch('${pageContext.request.contextPath}/upload', { method: 'POST', body: formData });
                
                // Hide inline loading
                if (inlineLoading) inlineLoading.style.display = 'none';
                
                if (response.ok) {
                    startConversion();
                } else {
                    convertBtn.disabled = false;
                    showError('Upload failed. Check the file and try again.');
                }
            } catch (err) {
                if (inlineLoading) inlineLoading.style.display = 'none';
                convertBtn.disabled = false;
                showError('Upload failed: ' + err.message);
            }
        }
        
        function stopConversionTimers() {
            if (elapsedInterval) clearInterval(elapsedInterval);
            if (pollInterval) clearTimeout(pollInterval);
            elapsedInterval = null;
            pollInterval = null;
        }

        function failConversion(message) {
            stopConversionTimers();
            conversionSection.style.display = 'none';
            successSection.style.display = 'none';
            convertBtn.disabled = !(selectedFile && targetFormat.value);
            showError(message);
        }

        function renderProgress(value) {
            const percentage = Math.max(0, Math.min(100, Math.round(Number(value) || 0)));
            progressFill.style.width = percentage + '%';
            progressPercent.textContent = percentage + '%';
            progressBar.setAttribute('aria-valuenow', String(percentage));
            progressBar.setAttribute('aria-valuetext', percentage + ' percent');
        }

        function startConversion() {
            stopConversionTimers();
            
            conversionSection.style.display = 'block';
            successSection.style.display = 'none';
            renderProgress(0);
            progressText.textContent = 'Preparing conversion...';
            startTime = Date.now();
            elapsedInterval = setInterval(updateElapsedTime, 1000);
            
            fetch('${pageContext.request.contextPath}/convert', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
            })
            .then(res => {
                if (!res.ok) throw new Error('The conversion request was rejected.');
                return res.json();
            })
            .then(data => {
                if (data.started === true) {
                    pollConversionStatus();
                } else {
                    failConversion('Could not start the conversion. Please try again.');
                }
            })
            .catch(err => {
                failConversion(err.message || 'Could not start the conversion. Please try again.');
            });
        }

        async function pollConversionStatus() {
            try {
                const response = await fetch('${pageContext.request.contextPath}/convert', {
                    cache: 'no-store',
                    headers: { 'Cache-Control': 'no-cache' }
                });
                if (!response.ok) throw new Error('Could not check conversion status.');

                const pollData = await response.json();
                renderProgress(pollData.progress);

                if (pollData.status === 'completed' || pollData.success === true) {
                    stopConversionTimers();
                    renderProgress(100);
                    progressText.textContent = 'Conversion completed!';
                    conversionSection.style.display = 'none';
                    successSection.style.display = 'block';
                    showToast('Conversion completed successfully!', '✅');
                } else if (pollData.status === 'failed') {
                    failConversion('Conversion failed. Please try again.');
                } else {
                    progressText.textContent = pollData.progress >= 99
                        ? 'Finalizing audio...'
                        : 'Converting audio...';
                    pollInterval = setTimeout(pollConversionStatus, 300);
                }
            } catch (err) {
                failConversion('Could not check conversion status. Please try again.');
            }
        }
        
        function downloadFile() { 
            window.location.href = '${pageContext.request.contextPath}/download'; 
        }
        
        convertBtn.addEventListener('click', function() {
            if (!selectedFile || !targetFormat.value) {
                showError('Please select an audio file and target format');
                return;
            }
            uploadFile();
        });
    </script>
</body>
</html>