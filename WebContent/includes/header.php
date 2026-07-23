<?php
// --- SET DEFAULT SEO VALUES (For Home Page or Pages without specific SEO) ---
if (!isset($page_title)) { 
    $page_title = "Global Auto Insight | Automotive News & Market Analysis"; 
}
if (!isset($page_desc)) { 
    $page_desc = "Your trusted source for global automotive news, EV trends, policy tracking, and market insights."; 
}
if (!isset($page_keywords)) { 
    $page_keywords = "Automotive News, EV Sales, Car Market, Auto Policy"; 
}
if (!isset($page_image)) { 
    $page_image = "https://www.globalautoinsight.com/images/V1Logo.png"; 
}
if (!isset($page_url)) { 
    $page_url = "https://" . $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI']; 
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Google tag (gtag.js) -->
    <script async src="https://www.googletagmanager.com/gtag/js?id=G-3CHST9WG6D"></script>
    <script>
      window.dataLayer = window.dataLayer || [];
      function gtag(){dataLayer.push(arguments);}
      gtag('js', new Date());
    
      gtag('config', 'G-3CHST9WG6D');
    </script>
    
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!--title>Global Auto Insight | Car News, Reviews & Auto Updates</title-->
    <!--title><?php echo isset($page_title) ? $page_title : 'Global Auto Insight'; ?></title-->
    
    <title><?php echo htmlspecialchars($page_title); ?></title>
    <meta name="description" content="<?php echo htmlspecialchars($page_desc); ?>">
    <meta name="keywords" content="<?php echo htmlspecialchars($page_keywords); ?>">
    <link rel="canonical" href="<?php echo $page_url; ?>">
    <meta name="robots" content="index, follow">
    
    <title><?= $article['meta_title'] ?></title>
    <meta name="description" content="<?= $article['meta_description'] ?>">
    <img src="<?= $article['image_url'] ?>" alt="<?= $article['image_alt'] ?>">

    <meta name="description" content="Global Auto Insight provides latest car news, Latest automotive news, car reviews, auto reviews, electric vehicles updates, auto industry insights at Global Auto Insight and automobile industry insights.">
    <meta name="keywords" content="Global Auto Insight, automotive news, EV trends, car industry analysis, car reviews, auto industry">
    <meta name="robots" content="index, follow">
    
    <!-- 1. SOCIAL MEDIA META TAGS (Open Graph) --- -->
    <!-- This makes links look good when shared on LinkedIn/Facebook/WhatsApp -->
    <meta property="og:title" content="<?php echo htmlspecialchars($page_title); ?>">
    <meta property="og:description" content="<?php echo htmlspecialchars($page_desc); ?>">
    <meta property="og:image" content="<?php echo $page_image; ?>">
    <meta property="og:url" content="<?php echo $page_url; ?>">
    <meta property="og:type" content="article">
    <meta property="og:site_name" content="Global Auto Insight">
    
    <!-- 2. OPEN GRAPH (Facebook / LinkedIn) -->
    <meta property="og:type" content="article">
    <meta property="og:title" content="<?php echo htmlspecialchars($page_title); ?>">
    <meta property="og:description" content="<?php echo htmlspecialchars($page_desc); ?>">
    <meta property="og:image" content="<?php echo $page_image; ?>">
    <meta property="og:url" content="<?php echo $page_url; ?>">
    <meta property="og:site_name" content="Global Auto Insight">

    <!-- --- TWITTER CARDS --- -->
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" content="<?php echo htmlspecialchars($page_title); ?>">
    <meta name="twitter:description" content="<?php echo htmlspecialchars($page_desc); ?>">
    <meta name="twitter:image" content="<?php echo $page_image; ?>">
    
    <meta name="google-site-verification" content="ABC123..." />
    <script type="application/ld+json">
    {
      "@context": "https://schema.org",
      "@type": "Website",
      "name": "Global Auto Insight",
      "url": "https://www.globalautoinsight.com"
    }
    </script>
    
    <script type="application/ld+json">
    {
      "@context": "https://schema.org",
      "@type": "Organization",
      "name": "Global Auto Insight",
      "url": "https://www.globalautoinsight.com",
      "logo": "https://www.globalautoinsight.com/images/V1Logo.png",
      "sameAs": [
        "https://www.facebook.com/",
        "https://www.twitter.com/",
        "https://www.linkedin.com/"
      ]
    }
    </script>
    
    <link rel="apple-touch-icon" href="/favicon.png">
    <link rel="icon" href="https://www.globalautoinsight.com/favicon.png" sizes="48x48" type="image/png">
    <link rel="icon" href="https://www.globalautoinsight.com/favicon.svg" type="image/svg+xml">

    <link rel="canonical" href="https://www.globalautoinsight.com/" />
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link href="css/style.css" rel="stylesheet">

    <!-- 2. PAGE SPECIFIC CSS (Injected dynamically) -->
    <?php 
    if(isset($page_css)){
        echo "<style>
            $page_css
        </style>";
    }
    ?>
</head>
<body>

<!-- Top Bar -->
<div class="top-bar">
    <div class="container d-flex justify-content-between">
        <span><i class="fas fa-clock"></i> <?php echo date("l, F j, Y"); ?></span>
        <div>
            <a href="https://twitter.com/login" target="_blank" class="text-light me-3"><i class="fab fa-twitter"></i></a>
            <a href="https://www.linkedin.com/company/global-auto-insight/" target="_blank" class="text-light me-3"><i class="fab fa-linkedin"></i></a>
            <a href="admin_login.php" class="text-warning"><i class="fas fa-lock"></i></a>
        </div>
    </div>
</div>

<!-- Main Navbar -->
<nav class="navbar navbar-expand-lg sticky-top bg-white">
    <div class="container">
        <a class="navbar-brand" href="index.php">
            <img src="images/V1Logo.png" alt="Global Auto Insight" style="height: 40px; width: auto; object-fit: contain;">
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="index.php">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="NewsWorldwide.php">News Worldwide</a></li>
                <li class="nav-item"><a class="nav-link" href="MarketInsights.php">Market Insights</a></li>
                <li class="nav-item"><a class="nav-link" href="PolicyTracker.php">Policy Tracker</a></li>
                <li class="nav-item"><a class="nav-link" href="CompetitiveLandscape.php">Competitive Landscape</a></li>
                <li class="nav-item"><a class="nav-link" href="EventCoverage.php">Event Coverage</a></li>
                <li class="nav-item"><a class="nav-link" href="RecentLaunches.php">Recent Launches</a></li>
                <li class="nav-item"><a class="nav-link" href="EditorsView.php">Editor’s View</a></li>
                <li class="nav-item"><a class="nav-link active fw-bold text-danger" href="contact.php">Contact Us</a></li>
            </ul>
        </div>
    </div>
</nav>