<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
    import="java.util.List,daos.ReservationDao,daos.BillDao,models.Reservation,models.Bill" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Billing &amp; Invoicing • Ocean View Resort</title>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary: #0284c7;
                --primary-dark: #0369a1;
                --accent: #38bdf8;
                --text: #0f172a;
                --text-light: #64748b;
                --bg: #f5f7fb;
                --card: #ffffff;
                --border: #e2e8f0;
                --danger: #f97373;
                --shadow-sm: 0 4px 6px -1px rgba(15, 23, 42, 0.08), 0 2px 4px -1px rgba(15, 23, 42, 0.04);
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Inter', system-ui, -apple-system, BlinkMacSystemFont, sans-serif;
                background: var(--bg);
                color: var(--text);
                min-height: 100vh;
                padding: 32px 24px;
            }

            .container {
                max-width: 1100px;
                margin: 0 auto;
            }

            .breadcrumb {
                font-size: 0.85rem;
                color: var(--text-light);
                margin-bottom: 8px;
            }

            .breadcrumb span {
                color: var(--text);
            }

            .page-header {
                display: flex;
                align-items: center;
                justify-content: space-between;
                margin-bottom: 20px;
            }

            .page-title {
                font-size: 1.7rem;
                font-weight: 700;
                margin-bottom: 4px;
            }

            .page-subtitle {
                font-size: 0.9rem;
                color: var(--text-light);
            }

            .btn {
                padding: 9px 16px;
                border-radius: 9999px;
                font-size: 0.9rem;
                font-weight: 500;
                border: none;
                cursor: pointer;
                display: inline-flex;
                align-items: center;
                gap: 6px;
                transition: all 0.16s ease;
            }

            .btn-outline {
                background: #fff;
                color: var(--text);
                border: 1px solid var(--border);
            }

            .btn-outline:hover {
                background: #f4f4ff;
                border-color: var(--primary);
                color: var(--primary);
            }

            .btn-primary {
                background: linear-gradient(135deg, var(--accent), var(--primary));
                color: #fff;
                box-shadow: 0 6px 18px rgba(37, 99, 235, 0.25);
            }

            .btn-primary:hover {
                transform: translateY(-1px);
                box-shadow: 0 10px 24px rgba(37, 99, 235, 0.35);
            }

            .btn-primary-ghost {
                background: transparent;
                color: var(--primary);
                border: 1px solid #c7d2fe;
            }

            .btn-primary-ghost:hover {
                background: #eef2ff;
            }

            .icon-download {
                font-size: 1rem;
            }

            .card {
                background: var(--card);
                border-radius: 18px;
                border: 1px solid var(--border);
                box-shadow: var(--shadow-sm);
                padding: 18px 20px;
                margin-bottom: 22px;
            }

            .card-header {
                display: flex;
                align-items: center;
                justify-content: space-between;
                margin-bottom: 12px;
            }

            .card-title-row {
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .card-title {
                font-size: 1rem;
                font-weight: 600;
            }

            .badge-counter {
                display: inline-flex;
                align-items: center;
                border-radius: 9999px;
                padding: 2px 10px;
                font-size: 0.75rem;
                font-weight: 500;
                background: #fef2f2;
                color: #b91c1c;
                border: 1px solid #fecaca;
            }

            .badge-counter span {
                display: inline-block;
                width: 18px;
                height: 18px;
                border-radius: 999px;
                background: #b91c1c;
                color: #fff;
                font-size: 0.7rem;
                line-height: 18px;
                text-align: center;
                margin-right: 6px;
            }

            .card-subtitle {
                font-size: 0.85rem;
                color: var(--text-light);
            }

            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 10px;
                font-size: 0.9rem;
            }

            thead {
                background: #f9fafb;
            }

            th,
            td {
                padding: 10px 12px;
            }

            th {
                text-align: left;
                font-size: 0.75rem;
                letter-spacing: 0.05em;
                text-transform: uppercase;
                color: #9ca3af;
                border-bottom: 1px solid var(--border);
            }

            tbody tr {
                border-bottom: 1px solid #edf2f7;
            }

            tbody tr:last-child {
                border-bottom: none;
            }

            tbody tr:hover {
                background: #f9fafb;
            }

            .col-reservation {
                font-weight: 600;
                color: #4b5563;
            }

            .col-guest {
                font-weight: 500;
                color: #111827;
            }

            .amount {
                font-weight: 600;
                color: #111827;
            }

            .btn-pay {
                padding: 8px 16px;
                border-radius: 9999px;
                background: #2563eb;
                color: #fff;
                border: none;
                font-size: 0.85rem;
                font-weight: 500;
                cursor: pointer;
                box-shadow: 0 4px 14px rgba(37, 99, 235, 0.25);
                transition: all 0.16s ease;
            }

            .btn-pay:hover {
                background: #1d4ed8;
                transform: translateY(-1px);
            }

            .billing-footer {
                margin-top: 18px;
                display: flex;
                flex-direction: column;
                align-items: center;
                gap: 14px;
            }

            .history-btn {
                min-width: 260px;
                justify-content: center;
            }

            .security-note {
                font-size: 0.8rem;
                color: var(--text-light);
                display: flex;
                align-items: center;
                gap: 6px;
            }

            .security-icon {
                color: #16a34a;
                font-size: 1rem;
            }

            .invoice-card {
                margin-top: 26px;
                border-top: 4px solid var(--primary);
                position: relative;
            }

            .pro-bill-header {
                display: flex;
                justify-content: space-between;
                margin-bottom: 30px;
                padding-bottom: 20px;
                border-bottom: 1px solid var(--border);
            }

            .resort-info h2 {
                color: var(--primary);
                margin-bottom: 5px;
            }

            .resort-info p {
                font-size: 0.85rem;
                color: var(--text-light);
                line-height: 1.4;
            }

            .bill-details {
                text-align: right;
            }

            .bill-details h3 {
                font-size: 1.5rem;
                margin-bottom: 10px;
                color: var(--text);
            }

            .bill-info-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 30px;
                margin-bottom: 30px;
            }

            .info-section h4 {
                font-size: 0.8rem;
                text-transform: uppercase;
                color: var(--text-light);
                margin-bottom: 10px;
                letter-spacing: 0.05em;
            }

            .info-section p {
                font-weight: 600;
                color: var(--text);
            }

            .bill-table {
                width: 100%;
                border-collapse: collapse;
                margin-bottom: 30px;
            }

            .bill-table th {
                background: #f8fafc;
                padding: 12px;
                text-align: left;
                font-size: 0.85rem;
                border-bottom: 2px solid var(--border);
            }

            .bill-table td {
                padding: 12px;
                border-bottom: 1px solid var(--border);
            }

            .bill-summary {
                margin-left: auto;
                width: 300px;
            }

            .summary-row {
                display: flex;
                justify-content: space-between;
                padding: 8px 0;
            }

            .summary-row.total {
                border-top: 2px solid var(--primary);
                margin-top: 10px;
                padding-top: 15px;
                font-weight: 700;
                font-size: 1.2rem;
                color: var(--primary);
            }

            .pro-bill-footer {
                margin-top: 40px;
                text-align: center;
                font-size: 0.85rem;
                color: var(--text-light);
                padding-top: 20px;
                border-top: 1px solid var(--border);
            }

            @media print {
                body * {
                    visibility: hidden;
                }

                #invoice-card,
                #invoice-card * {
                    visibility: visible;
                }

                #invoice-card {
                    position: absolute;
                    left: 0;
                    top: 0;
                    width: 100%;
                    border: none;
                    box-shadow: none;
                    margin: 0;
                    padding: 0;
                }

                #invoice-print-btn,
                .history-btn,
                .breadcrumb,
                .page-header {
                    display: none !important;
                }
            }

            @media (max-width: 768px) {
                .invoice-grid {
                    grid-template-columns: 1fr;
                }
            }

            @media (max-width: 768px) {
                body {
                    padding: 20px 14px;
                }

                .page-header {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 10px;
                }

                .card {
                    padding: 16px 14px;
                }

                table {
                    font-size: 0.85rem;
                }
            }
        </style>
    </head>

    <body>
        <div class="container">
            <% List<Reservation> pendingReservations = null;
                List<Bill> billHistory = null;
                    try {
                    ReservationDao reservationDao = new ReservationDao();
                    List<Reservation> all = reservationDao.findAll();
                        pendingReservations = new java.util.ArrayList<Reservation>();
                            if (all != null) {
                            for (int i = 0; i < all.size(); i++) { Reservation r=all.get(i); String st=r.getStatus(); 
                                // Only exclude completed (archived) reservations 
                                if (!"complete".equalsIgnoreCase(st)) {
                                pendingReservations.add(r); } } } BillDao billDao=new BillDao();
                                billHistory=billDao.getBillHistory(); } catch (Exception e) { } %>
                                <div class="breadcrumb">
                                    Home / <span>Billing &amp; Invoicing</span>
                                </div>

                                <div class="page-header">
                                    <div>
                                        <div class="page-title">Billing &amp; Invoicing</div>
                                        <div class="page-subtitle">Manage your unpaid invoices and view detailed
                                            transaction history.</div>
                                    </div>
                                    <button type="button" class="btn btn-outline">
                                        <span class="icon-download">⬇</span>
                                        <span>Export Report</span>
                                    </button>
                                </div>

                                <section class="card">
                                    <div class="card-header">
                                        <div class="card-title-row">
                                            <div class="card-title">Unpaid Invoices</div>
                                            <div class="badge-counter">
                                                <span>
                                                    <%= pendingReservations !=null ? pendingReservations.size() : 0 %>
                                                </span>
                                                Pending
                                            </div>
                                        </div>
                                        <div class="card-subtitle">Invoices awaiting payment from recent reservations.
                                        </div>
                                    </div>

                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Reservation #</th>
                                                <th>Guest Name</th>
                                                <th>Total Amount</th>
                                                <th style="text-align:right;">Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% if (pendingReservations !=null && !pendingReservations.isEmpty()) {
                                                java.text.DecimalFormat df=new java.text.DecimalFormat("$#,##0.00"); for
                                                (Reservation r : pendingReservations) { java.sql.Date
                                                checkInDate=r.getCheckIn(); java.sql.Date checkOutDate=r.getCheckOut();
                                                long nights=1; if (checkInDate !=null && checkOutDate !=null) { long
                                                diffMs=checkOutDate.getTime() - checkInDate.getTime(); if (diffMs> 0) {
                                                nights = diffMs / (24L * 60L * 60L * 1000L);
                                                if (nights == 0) nights = 1;
                                                }
                                                }
                                                double totalAmount = nights * r.getNightPrice();
                                                String resCode = String.format("#RES-%04d", r.getId());
                                                String formattedAmount = df.format(totalAmount);
                                                %>
                                                <tr data-nights="<%= nights %>" data-room-type="<%= r.getRoomType() %>"
                                                    data-night-price="<%= df.format(r.getNightPrice()) %>"
                                                    data-subtotal="<%= formattedAmount %>">
                                                    <td class="col-reservation">
                                                        <%= resCode %>
                                                    </td>
                                                    <td class="col-guest">
                                                        <%= r.getName() %>
                                                    </td>
                                                    <td class="amount">
                                                        <%= formattedAmount %>
                                                    </td>
                                                    <td style="text-align:right;">
                                                        <% if ("Paid".equalsIgnoreCase(r.getStatus())) { %>
                                                            <button type="button" class="btn-pay"
                                                                data-res-id="<%= r.getId() %>"
                                                                style="background:#16a34a;">Print Invoice</button>
                                                            <% } else { %>
                                                                <button type="button" class="btn-pay"
                                                                    data-res-id="<%= r.getId() %>">Pay Now</button>
                                                                <% } %>
                                                    </td>
                                                </tr>
                                                <% } } else { %>
                                                    <tr>
                                                        <td colspan="4" style="text-align:center; color:#6b7280;">No
                                                            unpaid invoices found.</td>
                                                    </tr>
                                                    <% } %>
                                        </tbody>
                                    </table>

                                    <div class="billing-footer">
                                        <button type="button" class="btn btn-primary-ghost history-btn"
                                            id="history-btn">
                                            View All Billing History →
                                        </button>
                                        <div class="security-note">
                                            <span class="security-icon">🛡️</span>
                                            <span>Secure payments processed. All data is encrypted.</span>
                                        </div>
                                    </div>
                                </section>

                                <section class="card invoice-card" id="invoice-card" style="display:none;">
                                    <div class="pro-bill-header">
                                        <div class="resort-info">
                                            <h2>Ocean View Resort</h2>
                                            <p>123 Coastal Road, Seaside Paradise</p>
                                            <p>Phone: +1 234 567 890</p>
                                            <p>Email: contact@oceanviewresort.com</p>
                                        </div>
                                        <div class="bill-details">
                                            <h3>INVOICE</h3>
                                            <p><strong>Invoice #:</strong> <span id="invoice-id"></span></p>
                                            <p><strong>Date:</strong> <span id="invoice-date"></span></p>
                                        </div>
                                    </div>

                                    <div class="bill-info-grid">
                                        <div class="info-section">
                                            <h4>Billed To:</h4>
                                            <p id="invoice-guest"></p>
                                            <p>Guest ID: <span id="invoice-reservation"></span></p>
                                        </div>
                                        <div class="info-section" style="text-align: right;">
                                            <h4>Payment Details:</h4>
                                            <p>Method: On-site Payment</p>
                                            <p>Status: <span id="invoice-status" style="color: #16a34a;">Paid</span></p>
                                        </div>
                                    </div>

                                    <table class="bill-table">
                                        <thead>
                                            <tr>
                                                <th>Description</th>
                                                <th style="text-align: center;">Nights</th>
                                                <th style="text-align: right;">Price per Night</th>
                                                <th style="text-align: right;">Total</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td>Room Accommodation (<span id="invoice-room-type"></span>)</td>
                                                <td style="text-align: center;" id="invoice-nights"></td>
                                                <td style="text-align: right;" id="invoice-night-price"></td>
                                                <td style="text-align: right;" id="invoice-subtotal"></td>
                                            </tr>
                                        </tbody>
                                    </table>

                                    <div class="bill-summary">
                                        <div class="summary-row">
                                            <span>Subtotal:</span>
                                            <span id="invoice-summary-subtotal"></span>
                                        </div>
                                        <div class="summary-row">
                                            <span>Tax (0%):</span>
                                            <span>$0.00</span>
                                        </div>
                                        <div class="summary-row total">
                                            <span>Total Amount:</span>
                                            <span id="invoice-amount"></span>
                                        </div>
                                    </div>

                                    <div class="pro-bill-footer">
                                        <p>Thank you for choosing Ocean View Resort. We hope you enjoyed your stay!</p>
                                        <p style="margin-top: 10px; font-weight: 600;">Authorized Signature</p>
                                    </div>

                                    <div class="invoice-actions" style="margin-top: 20px;">
                                        <button type="button" class="btn btn-primary" id="invoice-print-btn"
                                            style="width: 100%; justify-content: center;">
                                            Print & Archive Invoice
                                        </button>
                                    </div>
                                </section>

                                <section class="card invoice-card" id="history-card"
                                    style="display:none; margin-top:18px;">
                                    <div class="invoice-header">
                                        <div>
                                            <div class="invoice-title">Billing History</div>
                                            <div class="invoice-meta">Completed invoices from previous payments.</div>
                                        </div>
                                    </div>
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Reservation #</th>
                                                <th>Guest Name</th>
                                                <th>Total Amount</th>
                                                <th>Status</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% if (billHistory !=null && !billHistory.isEmpty()) {
                                                java.text.DecimalFormat df2=new java.text.DecimalFormat("$#,##0.00");
                                                for (Bill b : billHistory) { String resCode=String.format("#RES-%04d",
                                                b.getReservationId()); String
                                                formattedAmount=df2.format(b.getTotalAmount()); %>
                                                <tr>
                                                    <td class="col-reservation">
                                                        <%= resCode %>
                                                    </td>
                                                    <td class="col-guest">
                                                        <%= b.getGuestName() %>
                                                    </td>
                                                    <td class="amount">
                                                        <%= formattedAmount %>
                                                    </td>
                                                    <td style="color:#16a34a; font-weight:600;">
                                                        <%= b.getStatus() %>
                                                    </td>
                                                </tr>
                                                <% } } else { %>
                                                    <tr>
                                                        <td colspan="4" style="text-align:center; color:#6b7280;">No
                                                            billing history yet.</td>
                                                    </tr>
                                                    <% } %>
                                        </tbody>
                                    </table>
                                </section>
        </div>
        <script>
            (function () {
                var buttons = document.querySelectorAll(".btn-pay");
                var invoiceCard = document.getElementById("invoice-card");
                var resEl = document.getElementById("invoice-reservation");
                var guestEl = document.getElementById("invoice-guest");
                var amountEl = document.getElementById("invoice-amount");
                var dateEl = document.getElementById("invoice-date");
                var statusEl = document.getElementById("invoice-status");
                var printBtn = document.getElementById("invoice-print-btn");
                var historyBtn = document.getElementById("history-btn");
                var historyCard = document.getElementById("history-card");
                var contextPath = "<%= request.getContextPath() %>";
                var activeRow = null;

                function formatToday() {
                    var d = new Date();
                    var day = String(d.getDate()).padStart(2, "0");
                    var month = String(d.getMonth() + 1).padStart(2, "0");
                    var year = d.getFullYear();
                    return day + "/" + month + "/" + year;
                }

                buttons.forEach(function (btn) {
                    btn.addEventListener("click", function () {
                        var row = btn.closest("tr");
                        if (!row) return;
                        activeRow = row;
                        var resId = btn.getAttribute("data-res-id");

                        btn.setAttribute("data-original-text", btn.textContent);
                        btn.disabled = true;
                        btn.textContent = "Processing...";

                        fetch(contextPath + "/payReservation", {
                            method: "POST",
                            headers: { "Content-Type": "application/x-www-form-urlencoded" },
                            body: "id=" + encodeURIComponent(resId)
                        })
                            .then(response => response.json())
                            .then(data => {
                                if (!data.success) throw new Error(data.error || "Payment failed");

                                var formatter = new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' });

                                // Populate Professional Bill
                                document.getElementById("invoice-id").textContent = "INV-" + Math.floor(Math.random() * 90000 + 10000);
                                document.getElementById("invoice-date").textContent = formatToday();
                                document.getElementById("invoice-guest").textContent = data.guestName;
                                document.getElementById("invoice-reservation").textContent = "#RES-" + String(data.reservationId).padStart(4, '0');

                                // Get data from attributes
                                var nights = activeRow.getAttribute("data-nights");
                                var roomType = activeRow.getAttribute("data-room-type");
                                var nightPrice = activeRow.getAttribute("data-night-price");
                                var subtotal = activeRow.getAttribute("data-subtotal");

                                document.getElementById("invoice-room-type").textContent = roomType.charAt(0).toUpperCase() + roomType.slice(1);
                                document.getElementById("invoice-nights").textContent = nights;
                                document.getElementById("invoice-night-price").textContent = nightPrice;
                                document.getElementById("invoice-subtotal").textContent = subtotal;
                                document.getElementById("invoice-summary-subtotal").textContent = subtotal;
                                document.getElementById("invoice-amount").textContent = subtotal;

                                if (statusEl) statusEl.textContent = "Paid";

                                invoiceCard.setAttribute("data-res-id", resId);
                                invoiceCard.style.display = "block";
                                invoiceCard.scrollIntoView({ behavior: "smooth", block: "start" });

                                // Change button to Print Invoice instead of removing it
                                btn.disabled = false;
                                btn.textContent = "Print Invoice";
                                btn.style.background = "#16a34a";
                            })
                            .catch(err => {
                                alert(err.message);
                                btn.disabled = false;
                                btn.textContent = btn.getAttribute("data-original-text") || "Pay Now";
                            });
                    });
                });

                if (printBtn) {
                    printBtn.addEventListener("click", function () {
                        var resId = invoiceCard.getAttribute("data-res-id");
                        var invoiceNo = document.getElementById("invoice-id").textContent;
                        if (!resId) return;

                        if (!confirm("Confirm printing and archiving of invoice " + invoiceNo + "?")) return;

                        printBtn.disabled = true;
                        printBtn.textContent = "Archiving...";

                        fetch(contextPath + "/payReservation", {
                            method: "POST",
                            headers: { "Content-Type": "application/x-www-form-urlencoded" },
                            body: "id=" + encodeURIComponent(resId) + "&action=archive&invoiceNo=" + encodeURIComponent(invoiceNo)
                        })
                            .then(response => {
                                if (!response.ok) {
                                    return response.text().then(text => {
                                        let errorMsg = "Server error: " + response.status;
                                        try {
                                            const json = JSON.parse(text);
                                            errorMsg = json.error || errorMsg;
                                        } catch (e) {
                                            // Not JSON, use the raw text if it's short
                                            if (text && text.length < 200) {
                                                errorMsg += " - " + text;
                                            }
                                        }
                                        throw new Error(errorMsg);
                                    });
                                }
                                return response.json();
                            })
                            .then(data => {
                                if (!data.success) throw new Error(data.error || "Archive failed");

                                window.print();

                                // Remove from active list
                                if (activeRow) activeRow.remove();

                                // Add to history list
                                if (historyCard) {
                                    historyCard.style.display = "block";
                                    var historyBody = historyCard.querySelector("tbody");
                                    if (historyBody) {
                                        var row = document.createElement("tr");
                                        row.innerHTML = `
                                    <td class="col-reservation">${document.getElementById("invoice-reservation").textContent}</td>
                                    <td class="col-guest">${document.getElementById("invoice-guest").textContent}</td>
                                    <td class="amount">${document.getElementById("invoice-amount").textContent}</td>
                                    <td style="color:#16a34a; font-weight:600;">Paid</td>
                                `;
                                        historyBody.prepend(row);
                                    }
                                }

                                // Update pending count
                                var pendingBadge = document.querySelector(".badge-counter span");
                                if (pendingBadge) {
                                    pendingBadge.textContent = document.querySelectorAll("tbody .btn-pay").length;
                                }

                                invoiceCard.style.display = "none";
                            })
                            .catch(err => alert(err.message))
                            .finally(() => {
                                printBtn.disabled = false;
                                printBtn.textContent = "Print";
                            });
                    });
                }

                if (historyBtn && historyCard) {
                    historyBtn.addEventListener("click", function () {
                        var isHidden = historyCard.style.display === "none" || historyCard.style.display === "";
                        historyCard.style.display = isHidden ? "block" : "none";
                        if (isHidden) {
                            historyCard.scrollIntoView({ behavior: "smooth", block: "start" });
                        }
                    });
                }
            })();
        </script>
    </body>

    </html>