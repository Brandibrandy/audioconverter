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
            width: 100%;
            height: 36px;
            background: #e2e8f0;
            border-radius: 18px;
            overflow: hidden;
        }
        
        .progress-fill {
            width: 0%;
            height: 100%;
            background: linear-gradient(90deg, #667eea, #764ba2);
            transition: width 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 700;
            font-size: 0.9rem;
            letter-spacing: 0.5px;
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
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />
    <div id="pageToast" class="page-toast">
                <div class="toast-content">
                    <span class="toast-icon" id="toastIcon">✓</span>
                    <span class="toast-message-text" id="toastMessage"></span>
                </div>
            </div>
    
    <div class="container">
        <div class="hero">
            <h1>🎵 Audio Converter</h1>
            <p>Convert any audio format faster with studio quality. No account needed</p>
        </div>
        
        <div class="main-card">
            <!-- Upload Area -->
            <div id="uploadArea" class="upload-area">
                <div class="upload-icon">🎧</div>
                <h3>Click or drag & drop to upload</h3>
                <p>MP3, WAV, OGG, AAC, FLAC, M4A, WMA, OPUS (Max 50MB)</p>
                <input type="file" name="audioFile" id="fileInput" accept="audio/*">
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
                <label>🎯 Convert to</label>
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
                    <div class="progress-bar">
                        <div class="progress-fill" id="progressFill">0%</div>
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
                    <span class="badge" onclick="selectFormat('mp3')">MP3</span>
                    <span class="badge" onclick="selectFormat('wav')">WAV</span>
                    <span class="badge" onclick="selectFormat('ogg')">OGG</span>
                    <span class="badge" onclick="selectFormat('aac')">AAC</span>
                    <span class="badge" onclick="selectFormat('flac')">FLAC</span>
                    <span class="badge" onclick="selectFormat('m4a')">M4A</span>
                    <span class="badge" onclick="selectFormat('wma')">WMA</span>
                    <span class="badge" onclick="selectFormat('opus')">OPUS</span>
                </div>
            </div>
            
            <!-- Error Message -->
            <div class="error-message" id="errorMessage"></div>
        </div>
        
        <div class="footer-note">
            🔒 Files auto-delete after 1 hour • 50MB max • No registration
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
        const progressFill = document.getElementById('progressFill');
        const progressText = document.getElementById('progressText');
        const timeElapsed = document.getElementById('timeElapsed');
        const inlineLoading = document.getElementById('inlineLoading');
        const pageToast = document.getElementById('pageToast');
        const toastIcon = document.getElementById('toastIcon');
        const toastMessage = document.getElementById('toastMessage');
        
        let selectedFile = null;
        let startTime = null;
        let elapsedInterval = null;
        let progressInterval = null;
        let pollInterval = null;
        let safetyTimeout = null;
        let toastTimeout = null;
        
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
        
        // Show toast notification (fixed element like success section)
        function showToast(message, icon = '✓') {
            // Ensure message is never empty
            if (!message || message === '' || message === undefined || message === null) {
                console.warn('showToast called with empty message, using default');
                message = 'Notification';
            }
            
            // Clear any existing timeout
            if (toastTimeout) clearTimeout(toastTimeout);
            
            // Remove hide class if exists
            pageToast.classList.remove('hide');
            
            // Update content
            toastIcon.textContent = icon;
            toastMessage.textContent = message;
            
            // Show the toast
            pageToast.classList.add('show');
            
            // Auto hide after 3 seconds
            toastTimeout = setTimeout(() => {
                pageToast.classList.add('hide');
                setTimeout(() => {
                    pageToast.classList.remove('show');
                    pageToast.classList.remove('hide');
                }, 500);
            }, 3000);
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
            const maxSize = 50 * 1024 * 1024;
            
            if (file.size > maxSize) {
                showError('File too large. Maximum size is 50MB.');
                return;
            }
            
            selectedFile = file;
            
            displayFileName.textContent = file.name.length > 50 ? file.name.substring(0, 47) + '...' : file.name;
            displayFileSize.textContent = formatFileSize(file.size);
            displayFileFormat.textContent = file.name.split('.').pop().toUpperCase();
            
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
        
        function fullReset() {
            if (progressInterval) clearInterval(progressInterval);
            if (elapsedInterval) clearInterval(elapsedInterval);
            if (pollInterval) clearInterval(pollInterval);
            if (safetyTimeout) clearTimeout(safetyTimeout);
            
            fetch('${pageContext.request.contextPath}/clear', { 
                method: 'POST',
                cache: 'no-store'
            })
            .then(() => {
                window.location.reload();
            })
            .catch(() => {
                window.location.reload();
            });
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
            errorMessage.innerHTML = message;
            errorMessage.classList.add('show');
            setTimeout(() => {
                errorMessage.classList.remove('show');
            }, 5000);
        }
        
        function hideError() { errorMessage.classList.remove('show'); }
        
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
                    showError('Upload failed. Please try again.');
                }
            } catch (err) {
                if (inlineLoading) inlineLoading.style.display = 'none';
                convertBtn.disabled = false;
                showError('Upload failed: ' + err.message);
            }
        }
        
        function startConversion() {
            if (progressInterval) clearInterval(progressInterval);
            if (elapsedInterval) clearInterval(elapsedInterval);
            if (pollInterval) clearInterval(pollInterval);
            if (safetyTimeout) clearTimeout(safetyTimeout);
            
            conversionSection.style.display = 'block';
            successSection.style.display = 'none';
            startTime = Date.now();
            elapsedInterval = setInterval(updateElapsedTime, 1000);
            
            let progress = 0;
            progressInterval = setInterval(() => {
                if (progress < 95) {
                    progress += Math.random() * 4;
                    if (progress > 95) progress = 95;
                    progressFill.style.width = progress + '%';
                    progressFill.textContent = Math.floor(progress) + '%';
                    if (progress < 25) progressText.textContent = 'Analyzing audio file...';
                    else if (progress < 50) progressText.textContent = 'Converting audio format...';
                    else if (progress < 75) progressText.textContent = 'Optimizing quality...';
                    else progressText.textContent = 'Finalizing conversion...';
                }
            }, 1200);
            
            fetch('${pageContext.request.contextPath}/convert', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
            })
            .then(res => res.json())
            .then(data => {
                console.log("Conversion started:", data);
                
                if (data.started === true) {
                    pollInterval = setInterval(async () => {
                        try {
                            const response = await fetch('${pageContext.request.contextPath}/convert', {
                                cache: 'no-store',
                                headers: { 'Cache-Control': 'no-cache' }
                            });
                            const pollData = await response.json();
                            console.log("Poll response:", pollData);
                            
                            if (pollData.status === 'completed' || pollData.success === true) {
                                clearInterval(progressInterval);
                                clearInterval(pollInterval);
                                clearInterval(elapsedInterval);
                                if (safetyTimeout) clearTimeout(safetyTimeout);
                                
                                progressFill.style.width = '100%';
                                progressFill.textContent = '100%';
                                progressText.textContent = 'Conversion completed!';
                                conversionSection.style.display = 'none';
                                successSection.style.display = 'block';
                                showToast('Conversion completed successfully!', '✅');
                            } else if (pollData.status === 'failed') {
                                clearInterval(progressInterval);
                                clearInterval(pollInterval);
                                clearInterval(elapsedInterval);
                                if (safetyTimeout) clearTimeout(safetyTimeout);
                                showError('Conversion failed. Please click "Convert another audio" to try again.');
                            }
                        } catch (err) {
                            console.error('Poll error:', err);
                        }
                    }, 2000);
                } else {
                    showError('Failed to start conversion');
                }
            })
            .catch(err => {
                clearInterval(progressInterval);
                console.error('Start conversion error:', err);
                showError('Failed to start conversion: ' + err.message);
            });
            
            safetyTimeout = setTimeout(() => {
                console.log("Safety timeout triggered");
                if (progressInterval) clearInterval(progressInterval);
                if (pollInterval) clearInterval(pollInterval);
                if (elapsedInterval) clearInterval(elapsedInterval);
                
                if (successSection.style.display !== 'block') {
                    conversionSection.style.display = 'none';
                    successSection.style.display = 'block';
                    successSection.innerHTML = '<p>⏱️ Conversion timed out</p><div><button onclick="resetAll()" class="btn-reset">🔄 Convert another audio</button></div>';
                }
            }, 60000);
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