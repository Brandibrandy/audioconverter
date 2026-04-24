<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer style="background: #0f172a; color: #94a3b8; padding: 48px 24px 24px; margin-top: 60px;">
    <div style="max-width: 1200px; margin: 0 auto;">
        <!-- Footer Grid -->
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 40px; margin-bottom: 40px;">
            <!-- Brand Section -->
            <div>
                <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 16px;">
                    <span style="font-size: 2rem;">🎵</span>
                    <span style="font-size: 1.3rem; font-weight: 700; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;">
                        Audio Converter
                    </span>
                </div>
                <p style="font-size: 0.85rem; line-height: 1.6; margin-bottom: 16px;">
                    Free online audio converter supporting all major formats. Fast, secure, and no registration required.
                </p>
                <div style="display: flex; gap: 16px;">
                    <a href="#" style="color: #94a3b8; text-decoration: none; font-size: 1.2rem; transition: all 0.3s ease;">🐦</a>
                    <a href="#" style="color: #94a3b8; text-decoration: none; font-size: 1.2rem; transition: all 0.3s ease;">💬</a>
                    <a href="#" style="color: #94a3b8; text-decoration: none; font-size: 1.2rem; transition: all 0.3s ease;">📧</a>
                    <a href="#" style="color: #94a3b8; text-decoration: none; font-size: 1.2rem; transition: all 0.3s ease;">🐙</a>
                </div>
            </div>
            
            <!-- Quick Links -->
            <div>
                <h4 style="color: white; margin-bottom: 16px; font-size: 1rem; font-weight: 600;">Quick Links</h4>
                <ul style="list-style: none;">
                    <li style="margin-bottom: 10px;"><a href="${pageContext.request.contextPath}/" style="color: #94a3b8; text-decoration: none; font-size: 0.85rem; transition: all 0.3s ease;">Home</a></li>
                    <li style="margin-bottom: 10px;"><a href="${pageContext.request.contextPath}/about" style="color: #94a3b8; text-decoration: none; font-size: 0.85rem; transition: all 0.3s ease;">About Us</a></li>
                    <li style="margin-bottom: 10px;"><a href="${pageContext.request.contextPath}/faq" style="color: #94a3b8; text-decoration: none; font-size: 0.85rem; transition: all 0.3s ease;">FAQ</a></li>
                    <li style="margin-bottom: 10px;"><a href="${pageContext.request.contextPath}/contact" style="color: #94a3b8; text-decoration: none; font-size: 0.85rem; transition: all 0.3s ease;">Contact</a></li>
                </ul>
            </div>
            
            <!-- Legal -->
            <div>
                <h4 style="color: white; margin-bottom: 16px; font-size: 1rem; font-weight: 600;">Legal</h4>
                <ul style="list-style: none;">
                    <li style="margin-bottom: 10px;"><a href="${pageContext.request.contextPath}/privacy" style="color: #94a3b8; text-decoration: none; font-size: 0.85rem; transition: all 0.3s ease;">Privacy Policy</a></li>
                    <li style="margin-bottom: 10px;"><a href="${pageContext.request.contextPath}/terms" style="color: #94a3b8; text-decoration: none; font-size: 0.85rem; transition: all 0.3s ease;">Terms of Service</a></li>
                </ul>
            </div>
            
            <!-- Supported Formats -->
            <div>
                <h4 style="color: white; margin-bottom: 16px; font-size: 1rem; font-weight: 600;">Supported Formats</h4>
                <div style="display: flex; flex-wrap: wrap; gap: 8px;">
                    <span style="background: #1e293b; padding: 4px 12px; border-radius: 20px; font-size: 0.7rem;">MP3</span>
                    <span style="background: #1e293b; padding: 4px 12px; border-radius: 20px; font-size: 0.7rem;">WAV</span>
                    <span style="background: #1e293b; padding: 4px 12px; border-radius: 20px; font-size: 0.7rem;">OGG</span>
                    <span style="background: #1e293b; padding: 4px 12px; border-radius: 20px; font-size: 0.7rem;">AAC</span>
                    <span style="background: #1e293b; padding: 4px 12px; border-radius: 20px; font-size: 0.7rem;">FLAC</span>
                    <span style="background: #1e293b; padding: 4px 12px; border-radius: 20px; font-size: 0.7rem;">M4A</span>
                    <span style="background: #1e293b; padding: 4px 12px; border-radius: 20px; font-size: 0.7rem;">WMA</span>
                    <span style="background: #1e293b; padding: 4px 12px; border-radius: 20px; font-size: 0.7rem;">OPUS</span>
                </div>
                <p style="font-size: 0.7rem; margin-top: 16px; color: #64748b;">
                    Max file size: 50MB
                </p>
            </div>
        </div>
        
        <!-- Bottom Bar -->
        <div style="border-top: 1px solid #1e293b; padding-top: 24px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 16px;">
            <p style="font-size: 0.75rem;">&copy; 2025 Audio Converter. All rights reserved. Powered by FFmpeg.</p>
            <div style="display: flex; gap: 16px;">
                <a href="#" style="color: #64748b; text-decoration: none; font-size: 0.7rem;">Privacy</a>
                <a href="#" style="color: #64748b; text-decoration: none; font-size: 0.7rem;">Terms</a>
                <a href="#" style="color: #64748b; text-decoration: none; font-size: 0.7rem;">Cookies</a>
            </div>
        </div>
    </div>
</footer>

<style>
    footer a:hover {
        color: #667eea !important;
        transform: translateY(-2px);
        display: inline-block;
    }
    
    @media (max-width: 768px) {
        footer {
            padding: 40px 20px 20px;
        }
        .footer-bottom {
            flex-direction: column;
            text-align: center;
        }
    }
</style>