<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer class="site-footer">
    <div class="footer-inner">
        <div class="footer-grid">
            <section class="footer-brand">
                <a class="footer-logo" href="${pageContext.request.contextPath}/">
                    <span aria-hidden="true">♫</span> Audio Converter
                </a>
                <p>Convert audio between popular formats with a simple, secure workflow.</p>
                <a class="footer-contact" href="${pageContext.request.contextPath}/contact">Contact support <span aria-hidden="true">↗</span></a>
            </section>

            <nav class="footer-links" aria-label="Explore">
                <h2>Explore</h2>
                <a href="${pageContext.request.contextPath}/">Home</a>
                <a href="${pageContext.request.contextPath}/about">About</a>
                <a href="${pageContext.request.contextPath}/faq">Help &amp; FAQ</a>
                <a href="${pageContext.request.contextPath}/contact">Contact</a>
            </nav>

            <nav class="footer-links" aria-label="Legal">
                <h2>Legal</h2>
                <a href="${pageContext.request.contextPath}/privacy">Privacy policy</a>
                <a href="${pageContext.request.contextPath}/terms">Terms of service</a>
            </nav>

            <section class="footer-formats">
                <h2>Supported formats</h2>
                <div class="footer-format-list" aria-label="MP3, WAV, OGG, AAC, FLAC, M4A, WMA and OPUS">
                    <span>MP3</span><span>WAV</span><span>OGG</span><span>AAC</span>
                    <span>FLAC</span><span>M4A</span><span>WMA</span><span>OPUS</span>
                </div>
                <p>Files up to 500 MB</p>
            </section>
        </div>

        <div class="footer-bottom">
            <p>&copy; <%= java.time.Year.now().getValue() %> Audio Converter. Powered by FFmpeg.</p>
            <p>Simple, reliable audio conversion.</p>
        </div>
    </div>
</footer>

<style>
    .site-footer {
        margin-top: 64px;
        padding: 48px 24px 20px;
        background: #101a31;
        color: #a9b5ca;
    }

    .footer-inner {
        max-width: 1160px;
        margin: 0 auto;
    }

    .footer-grid {
        display: grid;
        grid-template-columns: minmax(220px, 1.6fr) repeat(3, minmax(130px, 1fr));
        gap: 36px;
        padding-bottom: 36px;
    }

    .footer-logo {
        display: inline-flex;
        align-items: center;
        gap: 9px;
        margin-bottom: 14px;
        color: white;
        font-size: 1.1rem;
        font-weight: 750;
        text-decoration: none;
    }

    .footer-logo span {
        color: #93c5fd;
        font-size: 1.5rem;
    }

    .footer-brand p,
    .footer-formats p {
        max-width: 300px;
        margin: 0 0 14px;
        color: #a9b5ca;
        font-size: 0.87rem;
        line-height: 1.7;
    }

    .footer-contact,
    .footer-links a {
        color: #cbd5e1;
        font-size: 0.87rem;
        text-decoration: none;
        transition: color 160ms ease;
    }

    .footer-contact:hover,
    .footer-links a:hover {
        color: #93c5fd;
    }

    .footer-contact span {
        margin-left: 4px;
    }

    .footer-links {
        display: flex;
        align-items: flex-start;
        flex-direction: column;
        gap: 12px;
    }

    .footer-links h2,
    .footer-formats h2 {
        margin: 3px 0 6px;
        color: white;
        font-size: 0.88rem;
        font-weight: 700;
    }

    .footer-format-list {
        display: flex;
        flex-wrap: wrap;
        gap: 7px;
        margin-bottom: 12px;
    }

    .footer-format-list span {
        padding: 5px 9px;
        border: 1px solid #2a3851;
        border-radius: 7px;
        color: #d4deed;
        font-size: 0.68rem;
        font-weight: 650;
    }

    .footer-formats p {
        margin: 0;
        color: #8290a8;
        font-size: 0.75rem;
    }

    .footer-bottom {
        display: flex;
        justify-content: space-between;
        gap: 12px;
        padding-top: 18px;
        border-top: 1px solid #28364d;
        color: #8290a8;
        font-size: 0.75rem;
    }

    .footer-bottom p {
        margin: 0;
    }

    @media (max-width: 760px) {
        .footer-grid {
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 30px 24px;
        }
    }

    @media (max-width: 480px) {
        .site-footer {
            margin-top: 42px;
            padding: 36px 20px 18px;
        }

        .footer-grid {
            grid-template-columns: 1fr 1fr;
            gap: 26px 18px;
        }

        .footer-brand {
            grid-column: 1 / -1;
        }

        .footer-bottom {
            flex-direction: column;
            text-align: center;
        }
    }
</style>
