<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String errorMessage = (String) session.getAttribute("conversionError");
    if (errorMessage == null) {
        errorMessage = (String) request.getAttribute("javax.servlet.error.message");
    }
    if (errorMessage == null) {
        errorMessage = "An unexpected error occurred";
    }
%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Error - Audio Converter</title>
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
        }
        
        .container {
            max-width: 600px;
            margin: 0 auto;
            padding: 40px 20px;
        }
        
        .error-card {
            background: rgba(255,255,255,0.98);
            backdrop-filter: blur(10px);
            border-radius: 32px;
            padding: 50px;
            text-align: center;
            box-shadow: 0 25px 50px -12px rgba(0,0,0,0.25);
            animation: shake 0.5s ease;
        }
        
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-10px); }
            75% { transform: translateX(10px); }
        }
        
        .error-icon {
            font-size: 5rem;
            margin-bottom: 20px;
        }
        
        h2 {
            color: #dc2626;
            margin-bottom: 20px;
            font-size: 1.8rem;
        }
        
        .error-message {
            background: #fef2f2;
            padding: 20px;
            border-radius: 16px;
            margin: 30px 0;
            color: #991b1b;
            font-family: monospace;
            word-break: break-word;
            font-size: 0.9rem;
        }
        
        .suggestions {
            text-align: left;
            background: #f8fafc;
            padding: 24px;
            border-radius: 20px;
            margin: 24px 0;
        }
        
        .suggestions h4 {
            color: #1e293b;
            margin-bottom: 16px;
            font-size: 1.1rem;
        }
        
        .suggestions ul {
            margin-left: 20px;
            color: #475569;
        }
        
        .suggestions li {
            margin: 8px 0;
            line-height: 1.5;
        }
        
        .button-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 20px;
            flex-wrap: wrap;
        }
        
        .btn {
            padding: 12px 32px;
            border: none;
            border-radius: 40px;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px -5px rgba(102,126,234,0.4);
        }
        
        .btn-secondary {
            background: #f1f5f9;
            color: #1e293b;
        }
        
        .btn-secondary:hover {
            background: #e2e8f0;
            transform: translateY(-2px);
        }
        
        @media (max-width: 768px) {
            .error-card { padding: 30px 20px; }
            .button-group { flex-direction: column; }
            .btn { width: 100%; text-align: center; }
        }
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container">
        <div class="error-card">
            <div class="error-icon">❌</div>
            <h2>Something Went Wrong</h2>
            
            <div class="error-message">
                <%= errorMessage %>
            </div>
            
            <div class="suggestions">
                <h4>📌 Possible Solutions:</h4>
                <ul>
                    <li>Make sure the audio file is not corrupted</li>
                    <li>Try a different output format</li>
                    <li>Reduce the file size (max 500MB)</li>
                    <li>Try a shorter audio file</li>
                    
                </ul>
            </div>
            
            <div class="button-group">
                <a href="${pageContext.request.contextPath}/" class="btn btn-primary">🔄 Try Again</a>
                <a href="${pageContext.request.contextPath}/contact" class="btn btn-secondary">📧 Contact Support</a>
            </div>
        </div>
    </div>
    
    <jsp:include page="footer.jsp" />
</body>
</html>