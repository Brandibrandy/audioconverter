<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <meta name="theme-color" content="#667eea">
    <title>Contact Us - Audio Converter</title>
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
        
        .contact-card {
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
        
        .subtitle {
            color: #64748b;
            margin-bottom: 40px;
            font-size: 1rem;
        }
        
        .contact-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 24px;
            margin-bottom: 40px;
        }
        
        .contact-item {
            background: #f8fafc;
            border-radius: 20px;
            padding: 28px 24px;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid #e2e8f0;
        }
        
        .contact-item:hover {
            transform: translateY(-5px);
            border-color: #667eea;
            box-shadow: 0 10px 25px -5px rgba(0,0,0,0.1);
        }
        
        .contact-icon {
            font-size: 2.5rem;
            margin-bottom: 16px;
            display: inline-block;
        }
        
        .contact-item h3 {
            font-size: 1.2rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 12px;
        }
        
        .contact-item p {
            color: #64748b;
            font-size: 0.9rem;
            margin-bottom: 12px;
        }
        
        .contact-link {
            display: inline-block;
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            transition: all 0.3s ease;
        }
        
        .contact-link:hover {
            color: #764ba2;
            transform: translateX(3px);
        }
        
        .faq-section {
            background: #f8fafc;
            border-radius: 20px;
            padding: 28px;
            margin-top: 24px;
            border: 1px solid #e2e8f0;
        }
        
        .faq-section h3 {
            font-size: 1.2rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .faq-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }
        
        .faq-item {
            border-bottom: 1px solid #e2e8f0;
            padding-bottom: 12px;
        }
        
        .faq-question {
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 6px;
            cursor: pointer;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .faq-question:hover {
            color: #667eea;
        }
        
        .faq-answer {
            color: #64748b;
            font-size: 0.85rem;
            line-height: 1.5;
            display: none;
        }
        
        .faq-answer.show {
            display: block;
            animation: slideDown 0.3s ease;
        }
        
        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .toggle-icon {
            font-size: 1.2rem;
            transition: transform 0.3s;
        }
        
        .toggle-icon.rotated {
            transform: rotate(45deg);
        }
        
        @media (max-width: 768px) {
            .container { padding: 20px; }
            .contact-card { padding: 24px; }
            .contact-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container">
        <div class="contact-card">
            <h1>Contact Us</h1>
            <p class="subtitle">Have questions or feedback? We'd love to hear from you!</p>
            
            <div class="contact-grid">
                <div class="contact-item">
                    <div class="contact-icon">📧</div>
                    <h3>Email Support</h3>
                    <p>For general inquiries and support</p>
                    <a href="mailto:support@audioconverter.com" class="contact-link">support@audioconverter.com →</a>
                </div>
                
                <div class="contact-item">
                    <div class="contact-icon">🐛</div>
                    <h3>Report an Issue</h3>
                    <p>Found a bug? Let us know</p>
                    <a href="mailto:bugs@audioconverter.com" class="contact-link">bugs@audioconverter.com →</a>
                </div>
                
                <div class="contact-item">
                    <div class="contact-icon">💡</div>
                    <h3>Feature Requests</h3>
                    <p>Have ideas for new features?</p>
                    <a href="mailto:feedback@audioconverter.com" class="contact-link">feedback@audioconverter.com →</a>
                </div>
                
                <div class="contact-item">
                    <div class="contact-icon">🔒</div>
                    <h3>Security Issues</h3>
                    <p>For security concerns</p>
                    <a href="mailto:security@audioconverter.com" class="contact-link">security@audioconverter.com →</a>
                </div>
            </div>
            
            <div class="faq-section">
                <h3>💬 Frequently Asked Questions</h3>
                <div class="faq-list">
                    <div class="faq-item">
                        <div class="faq-question" onclick="toggleFAQ(this)">
                            How long are my files kept?
                            <span class="toggle-icon">+</span>
                        </div>
                        <div class="faq-answer">Files are automatically deleted after 1 hour from upload. We do not store any files permanently.</div>
                    </div>
                    
                    <div class="faq-item">
                        <div class="faq-question" onclick="toggleFAQ(this)">
                            What's the maximum file size?
                            <span class="toggle-icon">+</span>
                        </div>
                        <div class="faq-answer">The maximum file size is 500 MB per file. Larger files may take longer to upload and convert.</div>
                    </div>
                    
                    <div class="faq-item">
                        <div class="faq-question" onclick="toggleFAQ(this)">
                            Is my audio private?
                            <span class="toggle-icon">+</span>
                        </div>
                        <div class="faq-answer">Yes! Your files are processed securely and never shared with third parties.</div>
                    </div>
                    
                    <div class="faq-item">
                        <div class="faq-question" onclick="toggleFAQ(this)">
                            How long does conversion take?
                            <span class="toggle-icon">+</span>
                        </div>
                        <div class="faq-answer">Most conversions complete in 5-15 seconds depending on file size.</div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <jsp:include page="footer.jsp" />
    
    <script>
        function toggleFAQ(element) {
            const answer = element.nextElementSibling;
            const icon = element.querySelector('.toggle-icon');
            
            answer.classList.toggle('show');
            icon.classList.toggle('rotated');
            
            if (answer.classList.contains('show')) {
                icon.textContent = '×';
            } else {
                icon.textContent = '+';
            }
        }
    </script>
</body>
</html>