<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <meta name="theme-color" content="#667eea">
    <title>About Us - Audio Converter</title>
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
            max-width: 1000px;
            margin: 0 auto;
            padding: 40px 20px;
        }
        
        .about-card {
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
            margin-bottom: 16px;
        }
        
        .section {
            margin: 40px 0;
        }
        
        .section h2 {
            font-size: clamp(1.3rem, 4vw, 1.8rem);
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .section h2 .icon {
            font-size: 1.8rem;
        }
        
        .section p {
            color: #475569;
            line-height: 1.7;
            margin-bottom: 16px;
            font-size: 1rem;
        }
        
        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 24px;
            margin: 40px 0;
        }
        
        .feature-card {
            background: #f8fafc;
            border-radius: 20px;
            padding: 28px 20px;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid #e2e8f0;
        }
        
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px -5px rgba(0,0,0,0.1);
            border-color: #667eea;
        }
        
        .feature-icon {
            font-size: 3rem;
            margin-bottom: 16px;
            display: inline-block;
        }
        
        .feature-card h3 {
            font-size: 1.2rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 12px;
        }
        
        .feature-card p {
            font-size: 0.85rem;
            color: #64748b;
            margin: 0;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 24px;
            margin: 40px 0;
            text-align: center;
        }
        
        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 20px;
            padding: 24px;
            color: white;
        }
        
        .stat-number {
            font-size: 2.5rem;
            font-weight: 800;
            margin-bottom: 8px;
        }
        
        .stat-label {
            font-size: 0.85rem;
            opacity: 0.9;
        }
        
        .tech-stack {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 20px;
        }
        
        .tech-badge {
            background: #f1f5f9;
            padding: 8px 20px;
            border-radius: 40px;
            font-size: 0.85rem;
            font-weight: 500;
            color: #475569;
            transition: all 0.3s ease;
        }
        
        .tech-badge:hover {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            transform: translateY(-2px);
        }
        
        @media (max-width: 768px) {
            .container { padding: 20px; }
            .about-card { padding: 24px; }
            .features-grid { grid-template-columns: 1fr; }
            .stats-grid { grid-template-columns: 1fr 1fr; }
        }
        
        @media (max-width: 480px) {
            .stats-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container">
        <div class="about-card">
            <h1>About Audio Converter</h1>
            
            <div class="section">
                <p>Welcome to Audio Converter - your trusted online tool for converting audio files between different formats. We provide a fast, secure, and completely free service that works right in your browser.</p>
            </div>
            
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">⚡</div>
                    <h3>Lightning Fast</h3>
                    <p>Powered by FFmpeg for high-speed audio processing</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🔒</div>
                    <h3>Secure & Private</h3>
                    <p>Files auto-deleted after 1 hour, no storage</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🎵</div>
                    <h3>8+ Formats</h3>
                    <p>Support for all major audio formats</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">💯</div>
                    <h3>100% Free</h3>
                    <p>No registration, no hidden fees</p>
                </div>
            </div>
            
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-number">8+</div>
                    <div class="stat-label">Audio Formats</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">500MB</div>
                    <div class="stat-label">Max File Size</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">100%</div>
                    <div class="stat-label">Free</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">24/7</div>
                    <div class="stat-label">Availability</div>
                </div>
            </div>
            
            <div class="section">
                <h2><span class="icon">🎯</span> How It Works</h2>
                <p>1. Upload your audio file (max 500MB)</p>
                <p>2. Select the output format you want</p>
                <p>3. Click Convert and follow the progress until it completes</p>
                <p>4. Download your converted audio</p>
            </div>
            
            <div class="section">
                <h2><span class="icon">🛠️</span> Technology</h2>
                <p>Our service uses FFmpeg, the industry-standard multimedia framework, to handle audio conversions. All processing happens on our secure servers, and your files are never shared with third parties.</p>
                <div class="tech-stack">
                    <span class="tech-badge">FFmpeg</span>
                    <span class="tech-badge">Java 11</span>
                    <span class="tech-badge">Servlet API</span>
                    <span class="tech-badge">JSP</span>
                    <span class="tech-badge">Tomcat 9</span>
                    <span class="tech-badge">Docker</span>
                </div>
            </div>
        </div>
    </div>
    
    <jsp:include page="footer.jsp" />
</body>
</html>