<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="models.User"%>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/view/login.jsp");
        return;
    }
    String displayName = loggedUser.getUsername();
    String avatarInitial = displayName != null && !displayName.isEmpty() ? displayName.substring(0, 1).toUpperCase() : "M";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Ocean View Resort</title>
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --bg: #f4f6fb;
            --bg-soft: #f9fafb;
            --sidebar: #ffffff;
            --sidebar-border: #e2e8f0;
            --accent: #0284c7;
            --accent-soft: #e0f2fe;
            --accent-strong: #0369a1;
            --text-main: #0f172a;
            --text-soft: #6b7280;
            --muted: #9ca3af;
            --border-subtle: #e5e7eb;
            --shadow-soft: 0 18px 40px rgba(15,23,42,0.12);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background: radial-gradient(circle at top, #e0f2fe 0, #f9fafb 45%, #f4f6fb 100%);
            color: var(--text-main);
            min-height: 100vh;
            display: flex;
        }
        
        .sidebar {
            width: 250px;
            background: var(--sidebar);
            color: var(--text-main);
            padding: 20px 0;
            position: fixed;
            height: 100%;
            overflow-y: auto;
            border-right: 1px solid var(--sidebar-border);
            box-shadow: 12px 0 35px rgba(15,23,42,0.06);
            z-index: 10;
        }
        
        .sidebar-header {
            padding: 0 24px 28px;
            text-align: left;
            border-bottom: 1px solid var(--border-subtle);
        }
        
        .logo {
            font-size: 1.4rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 12px;
            color: var(--text-main);
        }
        
        .logo img {
            width: 40px;
            height: 40px;
            border-radius: 12px;
            object-fit: cover;
            box-shadow: 0 10px 20px rgba(15,23,42,0.18);
        }
        
        .logo-sub {
            font-size: 0.8rem;
            color: var(--muted);
        }
        
        .nav-menu {
            margin-top: 18px;
            padding: 0 8px;
        }
        
        .nav-group-label {
            padding: 12px 16px 4px;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.12em;
            color: var(--muted);
        }
        
        .nav-item {
            padding: 10px 16px;
            display: flex;
            align-items: center;
            gap: 10px;
            color: var(--text-soft);
            text-decoration: none;
            font-weight: 500;
            font-size: 0.9rem;
            border-radius: 999px;
            transition: background 0.18s ease, color 0.18s ease, transform 0.18s ease, box-shadow 0.18s ease;
        }
        
        .nav-icon {
            width: 26px;
            height: 26px;
            border-radius: 999px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: #eff4ff;
            color: var(--accent);
            font-size: 0.9rem;
        }
        
        .nav-item:hover {
            background: var(--accent-soft);
            color: var(--accent-strong);
            transform: translateX(2px);
            box-shadow: 0 8px 18px rgba(37,99,235,0.12);
        }
        
        .nav-item.active {
            background: var(--accent);
            color: #ffffff;
            box-shadow: 0 10px 22px rgba(37,99,235,0.3);
        }
        
        .nav-item.active .nav-icon {
            background: rgba(255,255,255,0.12);
            color: #ffffff;
        }
        
        .nav-item.exit {
            margin-top: 120px;
            color: #dc2626;
        }
        
        .nav-item.exit .nav-icon {
            background: #fee2e2;
            color: #b91c1c;
        }
        
        .nav-item.exit:hover {
            background: #fee2e2;
            color: #b91c1c;
        }
        
        .main-content {
            margin-left: 250px;
            flex: 1;
            padding: 28px 40px 40px;
        }
        
        .top-row {
            display: grid;
            grid-template-columns: minmax(0, 2.1fr) minmax(0, 1.1fr);
            gap: 24px;
            margin-bottom: 28px;
        }
        
        .hero-card {
            background: linear-gradient(135deg, #e0f2fe, #fdfdfd);
            border-radius: 24px;
            overflow: hidden;
            display: grid;
            grid-template-columns: minmax(0, 1.2fr) minmax(0, 1.1fr);
            box-shadow: var(--shadow-soft);
            border: 1px solid #e0f2fe;
        }
        
        .hero-copy {
            padding: 24px 26px;
        }
        
        .hero-kicker {
            font-size: 0.78rem;
            text-transform: uppercase;
            letter-spacing: 0.16em;
            color: var(--muted);
            margin-bottom: 6px;
        }
        
        .hero-title {
            font-size: 1.7rem;
            font-weight: 700;
            margin-bottom: 10px;
            color: var(--text-main);
        }
        
        .hero-subtitle {
            font-size: 0.96rem;
            color: var(--text-soft);
            margin-bottom: 18px;
        }
        
        .hero-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 16px;
        }
        
        .btn {
            padding: 8px 16px;
            border-radius: 999px;
            font-size: 0.86rem;
            font-weight: 500;
            border: none;
            cursor: pointer;
            transition: transform 0.18s ease, box-shadow 0.18s ease, background 0.18s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, var(--accent), var(--accent-strong));
            color: #ffffff;
            box-shadow: 0 12px 24px rgba(37,99,235,0.35);
        }
        
        .btn-primary:hover {
            transform: translateY(-1px);
            box-shadow: 0 18px 32px rgba(37,99,235,0.5);
        }
        
        .btn-ghost {
            background: #ffffff;
            color: var(--text-soft);
            border: 1px solid var(--border-subtle);
        }
        
        .btn-ghost:hover {
            background: #f3f4f6;
        }
        
        .hero-meta {
            display: flex;
            flex-wrap: wrap;
            gap: 18px;
            font-size: 0.78rem;
            color: var(--muted);
        }
        
        .hero-meta span strong {
            color: var(--text-main);
        }
        
        .hero-image-wrapper {
            position: relative;
            overflow: hidden;
        }
        
        .hero-image {
            width: 100%;
            height: 100%;
            min-height: 210px;
            object-fit: cover;
            transform: scale(1.03);
            transition: transform 0.8s ease;
        }
        
        .hero-card:hover .hero-image {
            transform: scale(1.08);
        }
        
        .hero-overlay-badge {
            position: absolute;
            bottom: 14px;
            left: 14px;
            padding: 8px 14px;
            border-radius: 999px;
            background: rgba(15,23,42,0.68);
            color: #f9fafb;
            font-size: 0.78rem;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .hero-overlay-badge span {
            padding: 2px 8px;
            border-radius: 999px;
            background: rgba(34,197,94,0.18);
            color: #bbf7d0;
        }
        
        .host-summary {
            background: var(--bg-soft);
            border-radius: 20px;
            padding: 18px 20px;
            border: 1px solid var(--border-subtle);
            box-shadow: 0 10px 25px rgba(15,23,42,0.06);
            display: flex;
            flex-direction: column;
            gap: 16px;
        }
        
        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 14px;
        }
        
        .welcome {
            font-weight: 600;
            color: var(--text-main);
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 0.96rem;
        }
        
        .welcome .avatar {
            width: 36px;
            height: 36px;
            border-radius: 999px;
            background: linear-gradient(135deg, #bfdbfe, #93c5fd);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            color: #1d4ed8;
            box-shadow: 0 10px 24px rgba(148,163,184,0.55);
        }
        
        .quick-search {
            flex: 1;
            max-width: 100%;
        }
        
        .quick-search input {
            width: 100%;
            padding: 10px 14px;
            border-radius: 999px;
            border: 1px solid var(--border-subtle);
            font-size: 0.86rem;
            background: #ffffff;
            color: var(--text-main);
        }
        
        .quick-search input::placeholder {
            color: var(--muted);
        }
        
        .quick-search input:focus {
            outline: none;
            border-color: var(--accent);
            box-shadow: 0 0 0 2px rgba(37,99,235,0.18);
        }
        
        .host-metrics {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 10px;
            font-size: 0.8rem;
        }
        
        .host-metrics-item span {
            display: block;
            color: var(--muted);
        }
        
        .host-metrics-item strong {
            display: block;
            color: var(--text-main);
            margin-top: 2px;
        }
        
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }
        
        .section-title {
            font-size: 0.92rem;
            font-weight: 600;
            color: var(--text-main);
        }
        
        .section-subtitle {
            font-size: 0.78rem;
            color: var(--muted);
        }
        
        .link-soft {
            font-size: 0.8rem;
            color: var(--accent-strong);
            text-decoration: none;
        }
        
        .link-soft:hover {
            text-decoration: underline;
        }
        
        .stats-row {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
            margin-bottom: 26px;
        }
        
        .metric-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 16px 16px 14px;
            border: 1px solid var(--border-subtle);
            box-shadow: 0 10px 24px rgba(15,23,42,0.04);
            display: flex;
            flex-direction: column;
            gap: 6px;
            transition: transform 0.16s ease, box-shadow 0.16s ease, border-color 0.16s ease;
        }
        
        .metric-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 16px 32px rgba(15,23,42,0.08);
            border-color: var(--accent-soft);
        }
        
        .metric-label {
            font-size: 0.76rem;
            text-transform: uppercase;
            letter-spacing: 0.12em;
            color: var(--muted);
        }
        
        .metric-value {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--text-main);
        }
        
        .metric-trend {
            font-size: 0.8rem;
            color: #16a34a;
        }
        
        .metric-trend.negative {
            color: #b91c1c;
        }
        
        .content-grid {
            display: grid;
            grid-template-columns: minmax(0, 1.6fr) minmax(0, 1.2fr);
            gap: 22px;
        }
        
        .gallery-card,
        .recent-activity {
            background: #ffffff;
            border-radius: 20px;
            padding: 18px 18px 16px;
            border: 1px solid var(--border-subtle);
            box-shadow: 0 14px 35px rgba(15,23,42,0.06);
        }
        
        .room-gallery {
            display: grid;
            grid-template-columns: minmax(0, 1.2fr) minmax(0, 1fr);
            gap: 10px;
        }
        
        .room-main {
            border-radius: 16px;
            overflow: hidden;
        }
        
        .room-main img {
            width: 100%;
            height: 100%;
            min-height: 170px;
            object-fit: cover;
            transition: transform 0.6s ease;
        }
        
        .room-main img:hover {
            transform: scale(1.04);
        }
        
        .room-thumbs {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 8px;
        }
        
        .room-thumb {
            border-radius: 12px;
            overflow: hidden;
        }
        
        .room-thumb img {
            width: 100%;
            height: 100%;
            min-height: 80px;
            object-fit: cover;
            transition: transform 0.4s ease, filter 0.2s ease;
        }
        
        .room-thumb img:hover {
            transform: scale(1.05);
            filter: brightness(1.02);
        }
        
        .gallery-meta {
            margin-top: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 0.8rem;
            color: var(--muted);
        }
        
        .chip-row {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
        }
        
        .chip {
            padding: 4px 10px;
            border-radius: 999px;
            background: #f3f4f6;
            font-size: 0.76rem;
            color: var(--text-soft);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.86rem;
        }
        
        th, td {
            padding: 10px 8px;
            text-align: left;
            border-bottom: 1px solid var(--border-subtle);
        }
        
        th {
            background: #f8fafc;
            font-weight: 600;
            color: var(--muted);
            text-transform: uppercase;
            font-size: 0.76rem;
            letter-spacing: 0.16em;
        }
        
        tr:last-child td {
            border-bottom: none;
        }
        
        tbody tr:hover {
            background: #f9fafb;
        }
        
        .status {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 10px;
            border-radius: 999px;
            font-size: 0.78rem;
            font-weight: 500;
        }
        
        .status.confirmed {
            background: #dcfce7;
            color: #15803d;
        }
        
        .status.pending {
            background: #fef9c3;
            color: #ca8a04;
        }
        
        .status.checkedout {
            background: #e0f2fe;
            color: #1d4ed8;
        }
        
        .destination-strip {
            margin-top: 22px;
        }
        
        .destination-row {
            display: grid;
            grid-auto-flow: column;
            grid-auto-columns: minmax(190px, 1fr);
            gap: 12px;
            overflow-x: auto;
            padding-bottom: 4px;
            scroll-snap-type: x mandatory;
        }
        
        .destination-card {
            position: relative;
            border-radius: 16px;
            overflow: hidden;
            min-height: 120px;
            scroll-snap-align: start;
        }
        
        .destination-card img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        
        .destination-card:hover img {
            transform: scale(1.06);
        }
        
        .destination-label {
            position: absolute;
            bottom: 10px;
            left: 10px;
            padding: 6px 10px;
            border-radius: 999px;
            background: rgba(15,23,42,0.7);
            color: #f9fafb;
            font-size: 0.78rem;
        }

        .dynamic-region {
            position: relative;
            min-height: 260px;
            transition: opacity 0.25s ease, transform 0.25s ease;
        }

        .dynamic-region.is-loading {
            opacity: 0.6;
        }

        .dynamic-region.fade-in {
            opacity: 1;
            transform: translateY(0);
        }

        .dynamic-loading,
        .dynamic-error {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 24px 12px;
            text-align: center;
            color: var(--text-soft);
        }

        .dynamic-loading-spinner {
            width: 32px;
            height: 32px;
            border-radius: 999px;
            border: 3px solid #e5e7eb;
            border-top-color: var(--accent);
            animation: spin 0.8s linear infinite;
        }

        .dynamic-error a {
            margin-top: 4px;
        }

        @keyframes spin {
            from {
                transform: rotate(0deg);
            }
            to {
                transform: rotate(360deg);
            }
        }
        
        @media (max-width: 1100px) {
            .top-row {
                grid-template-columns: minmax(0, 1fr);
            }
            
            .hero-card {
                grid-template-columns: minmax(0, 1fr);
            }
        }
        
        @media (max-width: 992px) {
            .sidebar {
                width: 80px;
            }
            .sidebar-header {
                text-align: center;
            }
            .logo-text {
                display: none;
            }
            .nav-group-label {
                display: none;
            }
            .main-content {
                margin-left: 80px;
                padding: 22px 18px 28px;
            }
        }
        
        @media (max-width: 768px) {
            .stats-row {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
            .content-grid {
                grid-template-columns: minmax(0, 1fr);
            }
            .room-gallery {
                grid-template-columns: minmax(0, 1fr);
            }
            .top-bar {
                flex-direction: column;
                align-items: flex-start;
            }
        }
    </style>
</head>
<body>

    <aside class="sidebar">
        <div class="sidebar-header">
            <div class="logo">
                <img src="https://images.pexels.com/photos/261104/pexels-photo-261104.jpeg?auto=compress&cs=tinysrgb&w=400" alt="Ocean View Resort brand mark">
                <div class="logo-text">
                    <div>Ocean View</div>
                    <div class="logo-sub">Resort Management</div>
                </div>
            </div>
        </div>

        <div class="nav-menu">
            <div class="nav-group-label">Overview</div>
            <a href="<%= request.getContextPath() %>/view/dashboard.jsp" class="nav-item active">
                <span class="nav-icon">🏠</span>
                <span>Dashboard</span>
            </a>
            <a href="<%= request.getContextPath() %>/guest" class="nav-item" id="nav-add-guest">
                <span class="nav-icon">👤</span>
                <span>Add Guest</span>
            </a>
            <a href="<%= request.getContextPath() %>/reservation" class="nav-item">
                <span class="nav-icon">🗓️</span>
                <span>Add Reservation</span>
            </a>
            <div class="nav-group-label">Operations</div>
            <a href="<%= request.getContextPath() %>/view/bill.jsp" class="nav-item">
                <span class="nav-icon">💳</span>
                <span>Billing &amp; Invoices</span>
            </a>
            <a href="<%= request.getContextPath() %>/view/help.jsp" class="nav-item">
                <span class="nav-icon">❓</span>
                <span>Help Center</span>
            </a>
            <a href="<%= request.getContextPath() %>/logout" class="nav-item exit" onclick="return confirmExit();">
                <span class="nav-icon">⏏</span>
                <span>Exit System</span>
            </a>
        </div>
    </aside>

    <main class="main-content">
        <div class="top-row">
            <section class="hero-card">
                <div class="hero-copy">
                    <div class="hero-kicker">Premium hospitality</div>
                    <h1 class="hero-title">Welcome back, <%= displayName %></h1>
                    <p class="hero-subtitle">
                        Manage bookings, rooms and guests in a single elegant workspace designed
                        for luxury properties.
                    </p>
                    <div class="hero-actions">
                        <button type="button" class="btn btn-primary">Create new booking</button>
                        <button type="button" class="btn btn-ghost">View today&apos;s arrivals</button>
                    </div>
                    <div class="hero-meta">
                        <span><strong>145</strong> check-ins today</span>
                        <span><strong>92%</strong> average occupancy</span>
                        <span><strong>8</strong> properties monitored</span>
                    </div>
                </div>
                <div class="hero-image-wrapper">
                    <img class="hero-image" src="https://images.pexels.com/photos/338504/pexels-photo-338504.jpeg?auto=compress&cs=tinysrgb&w=900" alt="Elegant hotel suite with ocean view">
                    <div class="hero-overlay-badge">
                        Oceanfront Suite · Tonight
                        <span>High demand</span>
                    </div>
                </div>
            </section>

            <section class="host-summary">
                <div class="top-bar">
                    <div class="welcome">
                        <div class="avatar"><%= avatarInitial %></div>
                        <div>
                            <div>Good day, <%= displayName %></div>
                            <div class="section-subtitle">Here is your property snapshot</div>
                        </div>
                    </div>
                </div>
                <div class="quick-search">
                    <input type="text" placeholder="Search by guest, room or reservation number">
                </div>
                <div class="host-metrics">
                    <div class="host-metrics-item">
                        <span>Active reservations</span>
                        <strong>327</strong>
                    </div>
                    <div class="host-metrics-item">
                        <span>Guests in-house</span>
                        <strong>211</strong>
                    </div>
                    <div class="host-metrics-item">
                        <span>Upcoming check-ins</span>
                        <strong>38</strong>
                    </div>
                    <div class="host-metrics-item">
                        <span>Pending payments</span>
                        <strong>12</strong>
                    </div>
                </div>
            </section>
        </div>

        <section class="stats-row">
            <div class="metric-card">
                <div class="metric-label">Today&apos;s bookings</div>
                <div class="metric-value">145</div>
                <div class="metric-trend">+12% vs yesterday</div>
            </div>
            <div class="metric-card">
                <div class="metric-label">Occupancy</div>
                <div class="metric-value">92%</div>
                <div class="metric-trend negative">-3% this week</div>
            </div>
            <div class="metric-card">
                <div class="metric-label">Average nightly rate</div>
                <div class="metric-value">$284</div>
                <div class="metric-trend">+5% premium rooms</div>
            </div>
        </section>

        <section class="content-grid">
            <section class="gallery-card" aria-label="Featured room photography">
                <div class="section-header">
                    <div>
                        <div class="section-title">Featured property</div>
                        <div class="section-subtitle">Showcase premium rooms and suites</div>
                    </div>
                    <a href="#" class="link-soft">Manage gallery</a>
                </div>
                <div id="dashboard-dynamic-region" class="dynamic-region">
                    <div class="room-gallery">
                        <div class="room-main">
                            <img src="https://images.pexels.com/photos/271639/pexels-photo-271639.jpeg?auto=compress&cs=tinysrgb&w=900" alt="Spacious hotel room with king bed and balcony">
                        </div>
                        <div class="room-thumbs">
                            <div class="room-thumb">
                                <img src="https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg?auto=compress&cs=tinysrgb&w=400" alt="Infinity pool overlooking the sea">
                            </div>
                            <div class="room-thumb">
                                <img src="https://images.pexels.com/photos/237371/pexels-photo-237371.jpeg?auto=compress&cs=tinysrgb&w=400" alt="Gourmet breakfast served in-room">
                            </div>
                            <div class="room-thumb">
                                <img src="https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg?auto=compress&cs=tinysrgb&w=400" alt="Sun loungers beside an outdoor pool">
                            </div>
                            <div class="room-thumb">
                                <img src="https://images.pexels.com/photos/164595/pexels-photo-164595.jpeg?auto=compress&cs=tinysrgb&w=400" alt="Hotel lobby with modern lounge seating">
                            </div>
                        </div>
                    </div>
                    <div class="gallery-meta">
                        <div class="chip-row">
                            <span class="chip">Oceanfront</span>
                            <span class="chip">Spa access</span>
                            <span class="chip">Executive lounge</span>
                        </div>
                        <span class="section-subtitle">Upload new room photography and destination imagery</span>
                    </div>
                    <div class="destination-strip">
                        <div class="section-header">
                            <div class="section-title">Destination highlights</div>
                        </div>
                        <div class="destination-row">
                            <article class="destination-card">
                                <img src="https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg?auto=compress&cs=tinysrgb&w=600" alt="Beachfront with calm turquoise water">
                                <div class="destination-label">Private beach</div>
                            </article>
                            <article class="destination-card">
                                <img src="https://images.pexels.com/photos/573552/pexels-photo-573552.jpeg?auto=compress&cs=tinysrgb&w=600" alt="City skyline at sunset viewed from rooftop pool">
                                <div class="destination-label">Skyline views</div>
                            </article>
                            <article class="destination-card">
                                <img src="https://images.pexels.com/photos/460537/pexels-photo-460537.jpeg?auto=compress&cs=tinysrgb&w=600" alt="Fine dining restaurant table setting">
                                <div class="destination-label">Fine dining</div>
                            </article>
                            <article class="destination-card">
                                <img src="https://images.pexels.com/photos/338504/pexels-photo-338504.jpeg?auto=compress&cs=tinysrgb&w=600" alt="Luxury bedroom interior with large windows">
                                <div class="destination-label">Signature suites</div>
                            </article>
                        </div>
                    </div>
                </div>
            </section>

            <section class="recent-activity" aria-label="Upcoming guest arrivals">
                <div class="section-header">
                    <div>
                        <div class="section-title">Upcoming arrivals</div>
                        <div class="section-subtitle">Next guests checking in today</div>
                    </div>
                    <a href="#" class="link-soft">View all</a>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>Guest</th>
                            <th>Check-in</th>
                            <th>Room</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>John Doe</td>
                            <td>Today · 14:00</td>
                            <td>Deluxe suite</td>
                            <td><span class="status confirmed">Confirmed</span></td>
                        </tr>
                        <tr>
                            <td>Jane Smith</td>
                            <td>Today · 16:30</td>
                            <td>Executive king</td>
                            <td><span class="status pending">Awaiting payment</span></td>
                        </tr>
                        <tr>
                            <td>Alex Carter</td>
                            <td>Tomorrow · 11:00</td>
                            <td>Oceanfront twin</td>
                            <td><span class="status confirmed">Pre-checked in</span></td>
                        </tr>
                        <tr>
                            <td>Maria Lopez</td>
                            <td>Yesterday</td>
                            <td>Garden villa</td>
                            <td><span class="status checkedout">Checked out</span></td>
                        </tr>
                    </tbody>
                </table>
            </section>
        </section>
    </main>

    <script>
        function confirmExit() {
            var confirmed = window.confirm("Are you sure you want to exit the system?");
            if (confirmed) {
                window.location.href = "<%= request.getContextPath() %>/logout";
            }
            return false;
        }
    </script>

</body>
</html>
