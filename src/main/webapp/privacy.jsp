<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <meta name="theme-color" content="#667eea">
    <title>Privacy Policy - Audio Converter</title>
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
        
        .privacy-card {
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
        
        .last-updated {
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
        
        .highlight {
            background: #f1f5f9;
            padding: 20px;
            border-radius: 16px;
            border-left: 4px solid #667eea;
            margin: 24px 0;
        }
        
        .highlight p {
            margin: 0;
        }
        
        @media (max-width: 768px) {
            .container { padding: 20px; }
            .privacy-card { padding: 24px; }
            .section h2 { font-size: 1.2rem; }
        }
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container">
        <div class="privacy-card">
            <h1>Privacy Policy</h1>
            <div class="last-updated">Last Updated: April 24, 2025</div>
            
            <div class="section">
                <h2><span class="icon">📋</span> 1. Information We Collect</h2>
                <p>We do not collect or store any personal information. The only data processed is the audio file you upload, which is:</p>
                <ul>
                    <li>Temporarily stored for conversion processing</li>
                    <li>Automatically deleted after 1 hour or after download</li>
                    <li>Never shared with third parties</li>
                </ul>
            </div>
            
            <div class="section">
                <h2><span class="icon">⚙️</span> 2. How We Use Your Data</h2>
                <p>Your uploaded audio is used solely for converting it to your requested format. We do not:</p>
                <ul>
                    <li>Analyze or inspect audio content</li>
                    <li>Store audios permanently</li>
                    <li>Share audios with any third party</li>
                    <li>Use audios for any other purpose</li>
                </ul>
            </div>
            
            <div class="section">
                <h2><span class="icon">🔒</span> 3. Data Security</h2>
                <p>We implement reasonable security measures to protect your files during the conversion process:</p>
                <ul>
                    <li>Files are stored with random, unguessable names</li>
                    <li>Automatic deletion after 1 hour</li>
                    <li>No permanent storage or backups</li>
                    <li>Secure server environment with encryption</li>
                </ul>
            </div>
            
            <div class="section">
                <h2><span class="icon">🍪</span> 4. Cookies</h2>
                <p>Our website uses session cookies only for functionality (to track your upload and conversion). These are temporary and deleted when you close your browser. We do not use tracking or analytics cookies.</p>
            </div>
            
            <div class="section">
                <h2><span class="icon">📊</span> 5. Third-Party Services</h2>
                <p>We do not use any third-party analytics, advertising, or tracking services. Your interaction with our site remains completely private.</p>
            </div>
            
            <div class="highlight">
                <p><strong>🔒 Your Privacy Matters</strong> — We believe you should have complete control over your data. We don't track, sell, or misuse your information. Your files are yours alone.</p>
            </div>
            
            <div class="section">
                <h2><span class="icon">👶</span> 6. Children's Privacy</h2>
                <p>Our service is available to all users, but we do not knowingly collect any information from children under 13. Parents should supervise children's internet usage.</p>
            </div>
            
            <div class="section">
                <h2><span class="icon">📧</span> 7. Contact Us</h2>
                <p>If you have any questions about this privacy policy, please contact us at <a href="mailto:privacy@audioconverter.com" style="color: #667eea; text-decoration: none;">privacy@audioconverter.com</a></p>
            </div>
            
            <div class="section">
                <h2><span class="icon">⚖️</span> 8. GDPR Compliance</h2>
                <p>As we collect no personal data, there is no personal data to request, modify, or delete. Your audio files are ephemeral and automatically removed from our servers.</p>
            </div>
        </div>
    </div>
    
    <jsp:include page="footer.jsp" />
</body>
</html>