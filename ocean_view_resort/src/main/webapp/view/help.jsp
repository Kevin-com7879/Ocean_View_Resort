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
    <title>Help & Guide - Ocean View Resort</title>
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --bg: #f4f6fb;
            --sidebar: #ffffff;
            --sidebar-border: #e2e8f0;
            --accent: #0284c7;
            --accent-soft: #e0f2fe;
            --accent-strong: #0369a1;
            --text-main: #0f172a;
            --text-soft: #64748b;
            --border-subtle: #e5e7eb;
            --shadow-soft: 0 10px 25px rgba(15,23,42,0.08);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg);
            color: var(--text-main);
            min-height: 100vh;
            display: flex;
        }
        
        .main-content {
            flex: 1;
            padding: 40px;
        }
        
        .help-container {
            max-width: 900px;
            margin: 0 auto;
        }
        
        .header {
            margin-bottom: 40px;
        }
        
        .header h1 {
            font-size: 2.2rem;
            font-weight: 800;
            color: var(--text-main);
            margin-bottom: 8px;
        }
        
        .header p {
            color: var(--text-soft);
            font-size: 1.1rem;
        }
        
        .guide-section {
            background: #ffffff;
            border-radius: 20px;
            padding: 32px;
            margin-bottom: 24px;
            box-shadow: var(--shadow-soft);
            border: 1px solid var(--border-subtle);
        }
        
        .guide-section h2 {
            font-size: 1.4rem;
            font-weight: 700;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 12px;
            color: var(--accent-strong);
        }
        
        .guide-step {
            margin-bottom: 24px;
        }
        
        .guide-step:last-child {
            margin-bottom: 0;
        }
        
        .step-number {
            display: inline-flex;
            width: 28px;
            height: 28px;
            background: var(--accent-soft);
            color: var(--accent);
            border-radius: 50%;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 0.9rem;
            margin-right: 12px;
        }
        
        .step-title {
            font-weight: 600;
            font-size: 1.1rem;
            color: var(--text-main);
        }
        
        .step-desc {
            margin-top: 8px;
            margin-left: 40px;
            color: var(--text-soft);
            line-height: 1.6;
        }
        
        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 999px;
            font-size: 0.8rem;
            font-weight: 600;
            background: #f1f5f9;
            color: #475569;
            margin-top: 10px;
        }
        
        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
            color: var(--text-soft);
            font-weight: 500;
            margin-bottom: 24px;
            transition: color 0.2s;
        }
        
        .back-btn:hover {
            color: var(--accent);
        }
    </style>
</head>
<body>

    <div class="main-content">
        <div class="help-container">
            <a href="<%= request.getContextPath() %>/view/dashboard.jsp" class="back-btn">← Back to Dashboard</a>
            
            <div class="header">
                <h1>Help Center & User Guide</h1>
                <p>Welcome to the Ocean View Resort Management System. Follow this guide to manage your resort efficiently.</p>
            </div>

            <div class="guide-section">
                <h2>👤 Guest Management</h2>
                <div class="guide-step">
                    <span class="step-number">1</span>
                    <span class="step-title">Adding a New Guest</span>
                    <p class="step-desc">Go to the 'Add Guest' page. Enter the guest's name, phone number, and address. This information is required before a guest can be assigned to a reservation.</p>
                </div>
                <div class="guide-step">
                    <span class="step-number">2</span>
                    <span class="step-title">Guest Search</span>
                    <p class="step-desc">All registered guests are listed in a searchable table. Use the search bar to find guests quickly by name or ID.</p>
                </div>
            </div>

            <div class="guide-section">
                <h2>📅 Room Reservations</h2>
                <div class="guide-step">
                    <span class="step-number">1</span>
                    <span class="step-title">Creating a Booking</span>
                    <p class="step-desc">Navigate to 'Add Reservation'. Select an existing guest from the dropdown, choose your room type (Standard, Deluxe, Executive), and set the check-in/out dates.</p>
                </div>
                <div class="guide-step">
                    <span class="step-number">2</span>
                    <span class="step-title">Reservation History</span>
                    <p class="step-desc">Once a reservation is completed and archived, it is moved from the active list to the 'Reservation History' section at the bottom of the page for your records.</p>
                </div>
            </div>

            <div class="guide-section">
                <h2>💳 Billing & Professional Invoicing</h2>
                <div class="guide-step">
                    <span class="step-number">1</span>
                    <span class="step-title">Payment Processing</span>
                    <p class="step-desc">In the 'Billing & Invoices' section, click 'Pay Now' on any active reservation. This updates the status to 'Paid' and generates a professional invoice.</p>
                </div>
                <div class="guide-step">
                    <span class="step-number">2</span>
                    <span class="step-title">Professional Bill Display</span>
                    <p class="step-desc">A modern, branded invoice with a unique number (INV-XXXXX) will appear. It includes a detailed breakdown of room charges and guest information.</p>
                </div>
                <div class="guide-step">
                    <span class="step-number">3</span>
                    <span class="step-title">Print & Archive</span>
                    <p class="step-desc">Click 'Print & Archive Invoice' to open the system print dialog. The system will simultaneously archive the bill to 'Billing History' and move the reservation to 'Reservation History', keeping your active lists clean.</p>
                </div>
            </div>

            <div class="guide-section">
                <h2>🏠 Dashboard & Reporting</h2>
                <p class="step-desc">The 'Dashboard' provides a real-time summary of resort operations. Monitor total guest counts, active bookings, and recent billing activity from a single, cohesive interface.</p>
                <span class="badge">Tip: Export data from the dashboard for your external reports.</span>
            </div>
        </div>
    </div>

</body>
</html>
