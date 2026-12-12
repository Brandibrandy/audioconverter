<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <meta name="theme-color" content="#667eea">
    <title>FAQ - Audio Converter</title>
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
        
        .faq-card {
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
        
        .faq-search {
            margin-bottom: 32px;
        }
        
        .search-input {
            width: 100%;
            padding: 14px 20px;
            border: 2px solid #e2e8f0;
            border-radius: 50px;
            font-size: 1rem;
            transition: all 0.3s ease;
            font-family: 'Inter', sans-serif;
        }
        
        .search-input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.2);
        }
        
        .category-buttons {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 32px;
        }
        
        .category-btn {
            background: #f1f5f9;
            border: none;
            padding: 8px 20px;
            border-radius: 40px;
            font-size: 0.85rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            color: #475569;
        }
        
        .category-btn.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .category-btn:hover {
            transform: translateY(-2px);
        }
        
        .faq-item {
            margin-bottom: 20px;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            overflow: hidden;
            transition: all 0.3s ease;
        }
        
        .faq-item:hover {
            border-color: #667eea;
        }
        
        .faq-question {
            padding: 20px 24px;
            background: #f8fafc;
            cursor: pointer;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-weight: 600;
            color: #1e293b;
            transition: all 0.3s ease;
        }
        
        .faq-question:hover {
            background: #f1f5f9;
        }
        
        .faq-question .question-text {
            flex: 1;
        }
        
        .faq-question .icon {
            font-size: 1.3rem;
            transition: transform 0.3s ease;
            color: #667eea;
        }
        
        .faq-question.active .icon {
            transform: rotate(180deg);
        }
        
        .faq-answer {
            padding: 0 24px;
            max-height: 0;
            overflow: hidden;
            transition: all 0.3s ease;
            color: #64748b;
            line-height: 1.6;
            font-size: 0.9rem;
        }
        
        .faq-item.active .faq-answer {
            padding: 0 24px 20px 24px;
            max-height: 500px;
        }
        
        .no-results {
            text-align: center;
            padding: 40px;
            color: #64748b;
        }
        
        @media (max-width: 768px) {
            .container { padding: 20px; }
            .faq-card { padding: 24px; }
            .faq-question { padding: 16px 20px; font-size: 0.9rem; }
            .faq-answer { font-size: 0.85rem; }
        }
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="container">
        <div class="faq-card">
            <h1>Frequently Asked Questions</h1>
            <p class="subtitle">Everything you need to know about our audio converter</p>
            
            <div class="faq-search">
                <input type="text" id="searchInput" class="search-input" placeholder="🔍 Search questions...">
            </div>
            
            <div class="category-buttons">
                <button class="category-btn active" data-category="all">All</button>
                <button class="category-btn" data-category="general">General</button>
                <button class="category-btn" data-category="formats">Formats</button>
                <button class="category-btn" data-category="technical">Technical</button>
                <button class="category-btn" data-category="security">Security</button>
            </div>
            
            <div id="faqList">
                <!-- General Questions -->
                <div class="faq-item" data-category="general" data-question="how long are files kept?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">📁 How long are my files kept on your server?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">Files are automatically deleted after 1 hour from upload or after you download them. We do not store any files permanently for privacy and security reasons.</div>
                </div>
                
                <div class="faq-item" data-category="general" data-question="is there a file size limit?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">📏 Is there a file size limit?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">Yes, the maximum file size is 500 MB. Larger files and some output formats may take several minutes to convert, especially when creating uncompressed WAV files.</div>
                </div>
                
                <div class="faq-item" data-category="general" data-question="is it free?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">💸 Is this service really free?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">Yes! Audio Converter is completely free to use. No registration, no credit card, no hidden fees. We believe in providing accessible audio conversion tools for everyone.</div>
                </div>
                
                <div class="faq-item" data-category="general" data-question="do i need to register?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">📝 Do I need to create an account?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">No registration required! Simply upload your audio file, select the format, and convert. No account, no email, no personal information needed.</div>
                </div>
                
                <!-- Format Questions -->
                <div class="faq-item" data-category="formats" data-question="what formats are supported?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">🎵 What audio formats do you support?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">We support all major audio formats including MP3, WAV, OGG, AAC, FLAC, M4A, WMA, and OPUS. Both input and output support these formats.</div>
                </div>
                
                <div class="faq-item" data-category="formats" data-question="what is the best format?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">⭐ What's the best audio format?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">It depends on your needs: MP3 for compatibility and small file size, FLAC for lossless quality, WAV for studio work, or OPUS for modern efficient streaming.</div>
                </div>
                
                <div class="faq-item" data-category="formats" data-question="can i convert to lossless?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">💎 Can I convert to lossless formats like FLAC?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">Yes! We support FLAC (Free Lossless Audio Codec) which preserves original audio quality with no compression loss.</div>
                </div>
                
                <!-- Technical Questions -->
                <div class="faq-item" data-category="technical" data-question="how long does conversion take?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">⏱️ How long does conversion take?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">Most audio files convert in 5-15 seconds. Larger files may take up to 30-45 seconds. This is much faster than video conversion!</div>
                </div>
                
                <div class="faq-item" data-category="technical" data-question="what happens if conversion fails?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">❌ What happens if conversion fails?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">If conversion fails, you'll see an error message. Common issues include corrupted files or unsupported codecs. Try a different format or upload a smaller file.</div>
                </div>
                
                <div class="faq-item" data-category="technical" data-question="do i need ffmpeg?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">🖥️ Do I need FFmpeg installed?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">No! FFmpeg runs on our servers. You only need a web browser to use the service.</div>
                </div>
                
                <!-- Security Questions -->
                <div class="faq-item" data-category="security" data-question="is my audio private?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">🔒 Is my audio private and secure?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">Absolutely! Your audio files are never shared with third parties. Files are stored with random names and automatically deleted after 1 hour.</div>
                </div>
                
                <div class="faq-item" data-category="security" data-question="do you track my data?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">📊 Do you track or sell my data?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">No. We do not track personal information, use analytics cookies, or sell any data. Your privacy is our priority.</div>
                </div>
                
                <div class="faq-item" data-category="security" data-question="can i convert copyrighted audio?">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span class="question-text">⚠️ Can I convert copyrighted audio?</span>
                        <span class="icon">▼</span>
                    </div>
                    <div class="faq-answer">You should only convert audio that you own or have permission to convert. Users are responsible for complying with copyright laws.</div>
                </div>
            </div>
            
            <div id="noResults" class="no-results" style="display: none;">
                No matching questions found. Try a different search term.
            </div>
        </div>
    </div>
    
    <jsp:include page="footer.jsp" />
    
    <script>
        function toggleFAQ(element) {
            const item = element.closest('.faq-item');
            item.classList.toggle('active');
        }
        
        // Search functionality
        const searchInput = document.getElementById('searchInput');
        const faqItems = document.querySelectorAll('.faq-item');
        const noResults = document.getElementById('noResults');
        
        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();
            let visibleCount = 0;
            
            faqItems.forEach(item => {
                const question = item.querySelector('.question-text').textContent.toLowerCase();
                const answer = item.querySelector('.faq-answer').textContent.toLowerCase();
                
                if (question.includes(searchTerm) || answer.includes(searchTerm) || searchTerm === '') {
                    item.style.display = 'block';
                    visibleCount++;
                } else {
                    item.style.display = 'none';
                }
            });
            
            noResults.style.display = visibleCount === 0 ? 'block' : 'none';
        });
        
        // Category filter
        const categoryBtns = document.querySelectorAll('.category-btn');
        
        categoryBtns.forEach(btn => {
            btn.addEventListener('click', function() {
                const category = this.dataset.category;
                
                // Update active button
                categoryBtns.forEach(b => b.classList.remove('active'));
                this.classList.add('active');
                
                // Filter items
                let visibleCount = 0;
                faqItems.forEach(item => {
                    if (category === 'all' || item.dataset.category === category) {
                        item.style.display = 'block';
                        visibleCount++;
                    } else {
                        item.style.display = 'none';
                    }
                });
                
                // Clear search when using category filter
                searchInput.value = '';
                noResults.style.display = visibleCount === 0 ? 'block' : 'none';
            });
        });
    </script>
</body>
</html>