<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <meta name="theme-color" content="#667eea">
    <title>Terms of Service - Audio Converter</title>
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
            max-width: 900px;
            margin: 0 auto;
            padding: 40px 20px;
        }
        
        .terms-card {
            background: rgba(255,255,255,0.98);
            backdrop-filter: blur(10px);
            border-radius: 32px;
            padding: clamp(30px, 6vw, 50px);
            box-shadow: 0 25px 50px -12px rgba(0,0,0,0.25);
            animation: fadeIn 0.5s ease;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        h1 {
            font-size: clamp(2rem, 5vw, 2.8rem);
            font-weight: 800;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 12px;
        }
        
        .effective-date {
            color: #94a3b8;
            margin-bottom: 40px;
            font-size: 0.85rem;
        }
        
        .section {
            margin: 32px 0;
        }
        
        .section h2 {
            font-size: 1.4rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .section h2 .icon {
            font-size: 1.5rem;
        }
        
        .section p {
            color: #475569;
            line-height: 1.7;
            margin-bottom: 16px;
        }
        
        .section ul {
            margin-left: 24px;
            color: #475569;
            line-height: 1.7;
            margin-bottom: 16px;
        }
        
        .section li {
            margin: 8px 0;
        }
        
        .warning-box {
            background: #fef2f2;
            border-left: 4px solid #dc2626;
            padding: 20px;
            border-radius: 16px;
            margin: 24px 0;
        }
        
        .warning-box p {
            margin: 0;
            color: #991b1b;
        }
        
        @media (max-width: 768px) {
            .container { padding: 20px; }
            .terms-card { padding: 24px; }
            .section h2 { font-size: 1.2rem; }
        }
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container">
        <div class="terms-card">
            <h1>Terms of Service</h1>
            <div class="effective-date">Effective Date: April 24, 2025</div>
            
            <div class="section">
                <h2><span class="icon">📜</span> 1. Acceptance of Terms</h2>
                <p>By using Audio Converter ("the Service"), you agree to be bound by these Terms of Service. If you do not agree to these terms, please do not use the Service.</p>
            </div>
            
            <div class="section">
                <h2><span class="icon">🎵</span> 2. Description of Service</h2>
                <p>Audio Converter provides online audio format conversion tools. Users can upload audio files, convert them to different formats, and download the converted files. The Service is provided "as is" and may be subject to limitations including file size, conversion time, and available formats.</p>
            </div>
            
            <div class="section">
                <h2><span class="icon">👤</span> 3. User Responsibilities</h2>
                <p>You agree to:</p>
                <ul>
                    <li>Only upload audio that you own or have permission to convert</li>
                    <li>Not upload any illegal, copyrighted, or malicious content</li>
                    <li>Not attempt to bypass file size or format limitations</li>
                    <li>Not use the Service for any unlawful purpose</li>
                    <li>Not upload viruses, malware, or harmful code</li>
                </ul>
            </div>
            
            <div class="warning-box">
                <p><strong>⚠️ Copyright Notice:</strong> You must own the rights or have permission to convert any audio you upload. We do not support copyright infringement.</p>
            </div>
            
            <div class="section">
                <h2><span class="icon">💾</span> 4. File Storage and Deletion</h2>
                <p>Uploaded files are temporarily stored for processing and automatically deleted within 1 hour. We are not responsible for any data loss. Do not upload files that you cannot afford to lose.</p>
            </div>
            
            <div class="section">
                <h2><span class="icon">⚡</span> 5. Service Limitations</h2>
                <p>We reserve the right to:</p>
                <ul>
                    <li>Limit file sizes and conversion times</li>
                    <li>Modify or discontinue features</li>
                    <li>Restrict access to the Service</li>
                    <li>Remove content that violates these terms</li>
                </ul>
            </div>
            
            <div class="section">
                <h2><span class="icon">🔧</span> 6. Disclaimer of Warranties</h2>
                <p>The Service is provided "as is" without warranties of any kind. We do not guarantee that conversions will be error-free, that files will not be corrupted, or that the Service will be uninterrupted.</p>
            </div>
            
            <div class="section">
                <h2><span class="icon">⚖️</span> 7. Limitation of Liability</h2>
                <p>To the maximum extent permitted by law, we shall not be liable for any indirect, incidental, special, consequential, or punitive damages arising from your use of the Service.</p>
            </div>
            
            <div class="section">
                <h2><span class="icon">🔄</span> 8. Changes to Terms</h2>
                <p>We may modify these terms at any time. Continued use of the Service after changes constitutes acceptance of the new terms.</p>
            </div>
            
            <div class="section">
                <h2><span class="icon">📧</span> 9. Contact Information</h2>
                <p>For questions about these Terms of Service, please contact us at <a href="mailto:legal@audioconverter.com" style="color: #667eea; text-decoration: none;">legal@audioconverter.com</a></p>
            </div>
            
            <div class="section">
                <h2><span class="icon">🌍</span> 10. Governing Law</h2>
                <p>These terms shall be governed by and construed in accordance with the laws of your jurisdiction, without regard to its conflict of law provisions.</p>
            </div>
        </div>
    </div>
    
    <jsp:include page="footer.jsp" />
</body>
</html>