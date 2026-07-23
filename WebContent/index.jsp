<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Welcome | Business News Aggregator</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    
    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <!-- CSS Dependencies -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link rel="stylesheet" href="css/animate.css" />

    <style>
        :root {
            --primary-navy: #0a192f;
            --business-blue: #0052cc;
            --market-green: #00a389;
            --market-red: #ff5630;
            --text-main: #172b4d;
            --bg-light: #f4f5f7;
        }

        body {
            font-family: 'Inter', sans-serif;
            color: var(--text-main);
            background-color: #fff;
        }

        /* --- 1. MARKET TICKER BAR --- */
        .market-ticker {
            background: var(--primary-navy);
            color: white;
            padding: 5px 0;
            font-size: 12px;
            font-weight: 600;
        }
        .ticker-item { margin-right: 25px; display: inline-block; }
        .up { color: var(--market-green); }
        .down { color: var(--market-red); }

        /* --- 2. PROFESSIONAL HEADER --- */
        .navbar {
            background: white !important;
            padding: 15px 0;
            border-bottom: 2px solid var(--bg-light);
        }
        .navbar-brand img { height: 40px; }
        .nav-link {
            font-weight: 600;
            color: var(--primary-navy) !important;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .nav-link:hover { color: var(--business-blue) !important; }
        .btn-subscribe {
            background: var(--business-blue);
            color: white;
            border-radius: 4px;
            font-weight: 700;
            padding: 8px 20px;
        }

        /* --- 3. HERO SECTION --- */
        .hero-v2 {
            background: linear-gradient(rgba(10, 25, 47, 0.8), rgba(10, 25, 47, 0.8)), 
                        url('https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?q=80&w=2070&auto=format&fit=crop');
            background-size: cover;
            padding: 120px 0;
            text-align: center;
            color: white;
        }
        .hero-v2 h1 {
            font-family: 'Playfair Display', serif;
            font-size: 3.5rem;
            margin-bottom: 20px;
        }
        .search-box-v2 {
            max-width: 700px;
            margin: 30px auto;
            background: white;
            padding: 8px;
            border-radius: 50px;
            display: flex;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }
        .search-box-v2 input {
            border: none;
            padding-left: 25px;
            flex-grow: 1;
            outline: none;
            border-radius: 50px;
        }
        .search-box-v2 button {
            background: var(--business-blue);
            border: none;
            color: white;
            padding: 12px 30px;
            border-radius: 50px;
            font-weight: 700;
        }

        /* --- 4. NEWS CATEGORY CARDS --- */
        .category-section { padding: 80px 0; background: var(--bg-light); }
        .news-card {
            background: white;
            border: none;
            border-radius: 0;
            border-top: 4px solid var(--business-blue);
            transition: 0.3s;
            height: 100%;
        }
        .news-card:hover {
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            transform: translateY(-5px);
        }
        .icon-box-v2 {
            font-size: 30px;
            color: var(--business-blue);
            margin-bottom: 20px;
        }

        /* --- 5. PROFESSIONAL FOOTER --- */
        .footer-dark {
            background: var(--primary-navy);
            color: #a0aec0;
            padding: 80px 0 20px;
        }
        .footer-dark h5 { color: white; font-weight: 700; margin-bottom: 25px; }
        .footer-dark a { color: #a0aec0; text-decoration: none; transition: 0.3s; }
        .footer-dark a:hover { color: white; }
        .footer-bottom-v2 {
            border-top: 1px solid rgba(255,255,255,0.1);
            margin-top: 50px;
            padding-top: 20px;
        }
    </style>
</head>

<body>

    <!-- 1. Market Ticker -->
    <div class="market-ticker d-none d-md-block">
        <div class="container">
            <marquee behavior="scroll" direction="left" scrollamount="5">
                <span class="ticker-item">S&P 500 <span class="up">▲ 4,783.45 (+0.45%)</span></span>
                <span class="ticker-item">DOW JONES <span class="down">▼ 37,468.61 (-0.21%)</span></span>
                <span class="ticker-item">NASDAQ <span class="up">▲ 15,055.65 (+0.82%)</span></span>
                <span class="ticker-item">GOLD <span class="up">▲ $2,034.10 (+0.15%)</span></span>
                <span class="ticker-item">CRUDE OIL <span class="down">▼ $72.56 (-1.10%)</span></span>
                <span class="ticker-item">EUR/USD <span class="up">▲ 1.094 (+0.04%)</span></span>
            </marquee>
        </div>
    </div>

    <!-- 2. Header Section -->
    <nav class="navbar navbar-expand-lg sticky-top shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <img src="images/BLogo.png" height="60" width="100%" alt="Logo">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <i class="fa fa-bars"></i>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav mx-auto">
                    <!-- <li class="nav-item"><a class="nav-link" href="#">Markets</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Technology</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Economy</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Opinion</a></li> -->
                </ul>
                <div class="d-flex align-items-center">
                    <a href="CustomerLogin.jsp" class="nav-link me-3">Sign In</a>
                    <a href="CustomerRegistration.jsp" class="btn btn-subscribe">Subscribe</a>
                    <a href="AdminLogin.jsp" class="btn btn-admin">Admin</a>
                </div>
            </div>
        </div>
    </nav>

    <!-- 3. Hero Section -->
    <section class="hero-v2">
        <div class="container">
            <div class="animate__animated animate__fadeIn">
                <h1 class="font-playfair">Intelligence for the Modern Investor.</h1>
                <h2><span>Business News Aggregator Platform.</span></h2>
                <p class="lead opacity-75">Global news, real-time data, and expert financial analysis.</p>
                <div class="search-box-v2">
                    <input type="text" placeholder="Search Markets, Companies, or News..." onclick="window.location='CustomerLogin.jsp'">
                    <button onclick="window.location='CustomerLogin.jsp'"><i class="fa fa-search me-2"></i>Search</button>
                </div>
            </div>
        </div>
    </section>

    <!-- 4. Categories/Features Section -->
    <section class="category-section">
        <div class="container">
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card news-card p-4">
                        <div class="icon-box-v2"><i class="fa fa-chart-line"></i></div>
                        <h4>Market Analysis</h4>
                        <p class="text-muted">Deep dives into market movements and stock performance across global exchanges.</p>
                        <a href="./CustomerLogin.jsp" class="text-primary fw-bold text-decoration-none">Explore Reports &rarr;</a>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card news-card p-4">
                        <div class="icon-box-v2"><i class="fa fa-globe"></i></div>
                        <h4>Global Economy</h4>
                        <p class="text-muted">Coverage of central bank policies, inflation data, and international trade relations.</p>
                        <a href="./CustomerLogin.jsp" class="text-primary fw-bold text-decoration-none">View Trends &rarr;</a>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card news-card p-4">
                        <div class="icon-box-v2"><i class="fa fa-microchip"></i></div>
                        <h4>Tech Insights</h4>
                        <p class="text-muted">Tracking the intersection of finance and technology, from AI to Fintech innovation.</p>
                        <a href="./CustomerLogin.jsp" class="text-primary fw-bold text-decoration-none">Read Tech News &rarr;</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 5. Trusted Quote Section -->
    <section class="py-5 bg-white text-center">
        <div class="container py-4">
            <i class="fa fa-quote-left fa-3x text-light mb-4"></i>
            <h2 class="display-6 fw-bold mb-3">"Information is the currency of the 21st century."</h2>
            <p class="text-muted">— EduMap Financial Editorial Team</p>
        </div>
    </section>

    <!-- 6. Footer Section -->
    <footer class="footer-bottom">
        <div class="container text-center">
            <p class="mb-0 text-muted">&copy; 2025-26 EduMap. All Rights Reserved.</p>
        </div>
    </footer>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>