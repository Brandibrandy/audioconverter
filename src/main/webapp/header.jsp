<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<header class="site-header">
    <nav class="site-nav" aria-label="Main navigation">
        <a class="site-brand" href="${pageContext.request.contextPath}/" aria-label="Audio Converter home">
            <span class="site-brand-icon" aria-hidden="true">♫</span>
            <span>Audio Converter</span>
        </a>

        <button class="nav-menu-toggle" id="navMenuToggle" type="button"
                aria-label="Open navigation menu" aria-expanded="false" aria-controls="primaryNav">
            <span></span><span></span><span></span>
        </button>

        <div class="primary-nav" id="primaryNav">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/about">About</a>
            <a href="${pageContext.request.contextPath}/faq">FAQ</a>
            <a href="${pageContext.request.contextPath}/contact">Contact</a>
        </div>

        <button class="theme-toggle" id="themeToggle" type="button"
                aria-label="Switch to dark theme" title="Switch to dark theme">
            <span id="themeIcon" aria-hidden="true">☾</span>
        </button>
    </nav>
</header>

<style>
    .site-header {
        position: sticky;
        top: 0;
        z-index: 1000;
        background: rgba(255, 255, 255, 0.9);
        border-bottom: 1px solid rgba(226, 232, 240, 0.8);
        backdrop-filter: blur(16px);
        -webkit-backdrop-filter: blur(16px);
    }

    .site-nav {
        position: relative;
        display: flex;
        align-items: center;
        gap: 28px;
        max-width: 1200px;
        min-height: 76px;
        margin: 0 auto;
        padding: 12px 28px;
    }

    .site-brand {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        margin-right: auto;
        color: #172554;
        font-size: 1.15rem;
        font-weight: 800;
        letter-spacing: -0.04em;
        text-decoration: none;
        white-space: nowrap;
    }

    .site-brand-icon {
        display: grid;
        width: 38px;
        height: 38px;
        place-items: center;
        border-radius: 12px;
        background: linear-gradient(135deg, #4f46e5, #0ea5e9);
        color: white;
        font-size: 1.45rem;
        box-shadow: 0 6px 16px rgba(79, 70, 229, 0.2);
    }

    .primary-nav {
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .primary-nav a {
        padding: 10px 13px;
        border-radius: 10px;
        color: #475569;
        font-size: 0.92rem;
        font-weight: 600;
        text-decoration: none;
        transition: background-color 160ms ease, color 160ms ease;
    }

    .primary-nav a:hover,
    .primary-nav a:focus-visible {
        background: #eef2ff;
        color: #4338ca;
        outline: none;
    }

    .theme-toggle,
    .nav-menu-toggle {
        display: inline-grid;
        width: 42px;
        height: 42px;
        flex: 0 0 auto;
        place-items: center;
        border: 1px solid #e2e8f0;
        border-radius: 12px;
        background: #f8fafc;
        color: #334155;
        cursor: pointer;
        font-size: 1.2rem;
        transition: background-color 160ms ease, border-color 160ms ease, transform 160ms ease;
    }

    .theme-toggle:hover,
    .nav-menu-toggle:hover {
        transform: translateY(-1px);
        border-color: #c7d2fe;
        background: #eef2ff;
    }

    .nav-menu-toggle {
        display: none;
        gap: 4px;
        align-content: center;
    }

    .nav-menu-toggle span {
        display: block;
        width: 17px;
        height: 2px;
        border-radius: 2px;
        background: currentColor;
    }

    body.dark-mode .site-header {
        background: rgba(15, 23, 42, 0.92);
        border-color: #263449;
    }

    body.dark-mode .site-brand,
    body.dark-mode .primary-nav a,
    body.dark-mode .theme-toggle {
        color: #e2e8f0;
    }

    body.dark-mode .primary-nav a:hover,
    body.dark-mode .primary-nav a:focus-visible,
    body.dark-mode .theme-toggle,
    body.dark-mode .nav-menu-toggle {
        border-color: #334155;
        background: #1e293b;
        color: #e2e8f0;
    }

    @media (max-width: 700px) {
        .site-nav {
            min-height: 68px;
            gap: 10px;
            padding: 10px 18px;
        }

        .site-brand {
            font-size: 1.02rem;
        }

        .site-brand-icon {
            width: 36px;
            height: 36px;
        }

        .nav-menu-toggle {
            display: inline-grid;
        }

        .primary-nav {
            position: absolute;
            top: calc(100% - 1px);
            right: 12px;
            left: 12px;
            display: none;
            align-items: stretch;
            flex-direction: column;
            gap: 4px;
            padding: 10px;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            background: white;
            box-shadow: 0 16px 36px rgba(15, 23, 42, 0.14);
        }

        .primary-nav.is-open {
            display: flex;
        }

        .primary-nav a {
            padding: 12px;
        }

        body.dark-mode .primary-nav {
            border-color: #334155;
            background: #0f172a;
        }
    }

    @media (max-width: 360px) {
        .site-nav {
            padding-right: 12px;
            padding-left: 12px;
        }

        .site-brand {
            gap: 7px;
            font-size: 0.92rem;
        }

        .theme-toggle,
        .nav-menu-toggle {
            width: 38px;
            height: 38px;
        }
    }
</style>

<script>
    (function () {
        const themeToggle = document.getElementById('themeToggle');
        const themeIcon = document.getElementById('themeIcon');
        const menuToggle = document.getElementById('navMenuToggle');
        const primaryNav = document.getElementById('primaryNav');

        function setTheme(isDark, persist) {
            document.body.classList.toggle('dark-mode', isDark);
            themeIcon.textContent = isDark ? '☀' : '☾';
            const label = isDark ? 'Switch to light theme' : 'Switch to dark theme';
            themeToggle.setAttribute('aria-label', label);
            themeToggle.title = label;
            if (persist) {
                try {
                    localStorage.setItem('theme', isDark ? 'dark' : 'light');
                } catch (error) {
                    console.warn('Theme preference could not be saved.', error);
                }
            }
        }

        let darkTheme = false;
        try {
            darkTheme = localStorage.getItem('theme') === 'dark';
        } catch (error) {
            console.warn('Saved theme preference could not be read.', error);
        }
        setTheme(darkTheme, false);

        themeToggle.addEventListener('click', function () {
            setTheme(!document.body.classList.contains('dark-mode'), true);
        });

        menuToggle.addEventListener('click', function () {
            const isOpen = menuToggle.getAttribute('aria-expanded') === 'true';
            menuToggle.setAttribute('aria-expanded', String(!isOpen));
            menuToggle.setAttribute('aria-label', isOpen ? 'Open navigation menu' : 'Close navigation menu');
            primaryNav.classList.toggle('is-open', !isOpen);
        });
    })();
</script>
