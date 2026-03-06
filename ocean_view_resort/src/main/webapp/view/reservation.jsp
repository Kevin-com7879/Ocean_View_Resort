<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
    import="java.util.List,java.sql.Date,models.Guest,models.Reservation,daos.GuestDao,daos.ReservationDao" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Create New Reservation • Ocean View Resort</title>

        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

        <style>
            :root {
                --primary: #0284c7;
                --primary-dark: #0369a1;
                --accent: #38bdf8;
                --text: #0f172a;
                --text-light: #475569;
                --bg: #f5f7fa;
                --card: #ffffff;
                --border: #e2e8f0;
                --shadow-sm: 0 4px 6px -1px rgba(15, 23, 42, 0.12), 0 2px 4px -1px rgba(15, 23, 42, 0.06);
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Inter', system-ui, sans-serif;
                background: var(--bg);
                color: var(--text);
                min-height: 100vh;
                padding: 32px 24px;
                line-height: 1.5;
            }

            .container {
                max-width: 1200px;
                margin: 0 auto;
            }

            .top-bar {
                display: flex;
                align-items: center;
                justify-content: space-between;
                margin-bottom: 24px;
            }

            .page-title {
                font-size: 1.6rem;
                font-weight: 700;
                margin-bottom: 2px;
            }

            .page-subtitle {
                font-size: 0.9rem;
                color: var(--text-light);
            }

            .btn {
                padding: 10px 18px;
                border-radius: 9999px;
                font-weight: 500;
                font-size: 0.9rem;
                cursor: pointer;
                border: none;
                transition: all 0.2s ease;
            }

            .btn-primary {
                background: linear-gradient(135deg, var(--accent), var(--primary));
                color: white;
                box-shadow: 0 8px 18px rgba(37, 99, 235, 0.25);
            }

            .btn-primary:hover {
                transform: translateY(-1px);
                box-shadow: 0 12px 26px rgba(37, 99, 235, 0.35);
            }

            .btn-outline {
                background: white;
                color: var(--text-light);
                border: 1px solid var(--border);
            }

            .btn-outline:hover {
                background: #eff3fb;
                color: var(--primary);
                border-color: var(--primary);
            }

            .card {
                background: var(--card);
                border-radius: 16px;
                box-shadow: var(--shadow-sm);
                border: 1px solid var(--border);
                padding: 20px 24px;
                margin-bottom: 24px;
            }

            .card-header {
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 12px;
                margin-bottom: 16px;
            }

            .card-title {
                font-size: 1.1rem;
                font-weight: 600;
            }

            .card-subtitle {
                font-size: 0.9rem;
                color: var(--text-light);
                margin-top: 4px;
            }

            .add-form {
                display: grid;
                grid-template-columns: minmax(0, 2fr) minmax(0, 1.4fr) minmax(0, 1.2fr) minmax(0, 1.2fr) minmax(0, 1.2fr) minmax(0, 1.6fr) auto;
                gap: 12px;
                align-items: center;
            }

            .field-label {
                font-size: 0.8rem;
                font-weight: 500;
                color: var(--text-light);
                margin-bottom: 4px;
            }

            .add-form input,
            .add-form select {
                width: 100%;
                padding: 9px 11px;
                border-radius: 10px;
                border: 1px solid var(--border);
                font-size: 0.9rem;
                background: #f9fafb;
                transition: border-color 0.2s, box-shadow 0.2s, background-color 0.2s;
            }

            .add-form input:focus,
            .add-form select:focus {
                outline: none;
                border-color: var(--accent);
                box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.18);
                background: white;
            }

            .ac-toggle {
                display: inline-flex;
                border-radius: 999px;
                border: 1px solid var(--border);
                background: #f9fafb;
                padding: 2px;
                gap: 2px;
            }

            .ac-option {
                border: none;
                background: transparent;
                padding: 6px 10px;
                border-radius: 999px;
                font-size: 0.8rem;
                cursor: pointer;
                color: var(--text-light);
            }

            .ac-option.active {
                background: var(--primary);
                color: #ffffff;
            }

            .form-error {
                margin-bottom: 12px;
                font-size: 0.86rem;
                color: #b91c1c;
            }

            .table-header {
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 12px;
                margin-bottom: 12px;
            }

            .table-header-title {
                font-size: 1rem;
                font-weight: 600;
            }

            .search-wrapper {
                position: relative;
                width: 260px;
                max-width: 100%;
            }

            .search-input {
                width: 100%;
                padding: 9px 12px 9px 34px;
                border-radius: 999px;
                border: 1px solid var(--border);
                font-size: 0.9rem;
                background: white;
            }

            .search-icon {
                position: absolute;
                left: 10px;
                top: 50%;
                transform: translateY(-50%);
                font-size: 0.8rem;
                color: var(--text-light);
            }

            table {
                width: 100%;
                border-collapse: collapse;
                font-size: 0.9rem;
            }

            thead {
                background: #f9fafb;
            }

            th,
            td {
                padding: 10px 12px;
                text-align: left;
                border-bottom: 1px solid #edf1f7;
            }

            th {
                font-size: 0.78rem;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 0.04em;
                color: var(--text-light);
            }

            tbody tr:hover {
                background: #f8fafc;
            }

            .reservation-link {
                color: var(--accent);
                text-decoration: none;
                font-weight: 500;
                font-size: 0.9rem;
            }

            .reservation-link:hover {
                text-decoration: underline;
            }

            .guest-name {
                font-weight: 600;
            }

            .room-type-badge {
                display: inline-flex;
                align-items: center;
                padding: 4px 10px;
                border-radius: 999px;
                font-size: 0.78rem;
                background: #eff6ff;
                color: var(--primary);
                font-weight: 500;
            }

            .status-badge {
                display: inline-flex;
                align-items: center;
                padding: 3px 10px;
                border-radius: 999px;
                font-size: 0.78rem;
                font-weight: 600;
            }

            .status-confirmed {
                background: #dcfce7;
                color: #166534;
            }

            .status-pending {
                background: #fef9c3;
                color: #854d0e;
            }

            .status-paid {
                background: #e0f2fe;
                color: #0369a1;
            }

            .status-complete {
                background: #f0fdf4;
                color: #15803d;
            }

            .status-cancelled {
                background: #fee2e2;
                color: #b91c1c;
            }

            .table-footer {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-top: 12px;
                font-size: 0.8rem;
                color: var(--text-light);
            }

            .pagination {
                display: flex;
                align-items: center;
                gap: 6px;
            }

            .page-btn {
                width: 26px;
                height: 26px;
                border-radius: 6px;
                border: 1px solid var(--border);
                background: white;
                font-size: 0.8rem;
                cursor: pointer;
                color: var(--text-light);
            }

            .page-btn.active {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

            .page-btn:hover:not(.active) {
                background: #eff3fb;
            }

            @media (max-width: 992px) {
                .add-form {
                    grid-template-columns: repeat(2, minmax(0, 1fr));
                }
            }

            @media (max-width: 768px) {
                .top-bar {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 8px;
                }

                .add-form {
                    grid-template-columns: 1fr;
                }

                .table-header {
                    flex-direction: column;
                    align-items: flex-start;
                }

                .search-wrapper {
                    width: 100%;
                }

                .table-footer {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 8px;
                }
            }
        </style>
    </head>

    <body>

        <% List<Guest> guests = null;
            List<Reservation> reservationHistory = null;
                try {
                GuestDao guestDao = new GuestDao();
                guests = guestDao.findAll();

                ReservationDao reservationDao = new ReservationDao();
                reservationHistory = reservationDao.findAllHistory();
                } catch (Exception e) {
                }
                String serverError = (String) request.getAttribute("serverError");
                String successParam = request.getParameter("success");
                boolean showSuccess = "1".equals(successParam) && serverError == null;
                %>

                <div class="container">

                    <div class="top-bar">
                        <div>
                            <div class="page-title">Reservations</div>
                            <div class="page-subtitle">Manage and create guest bookings</div>
                        </div>
                        <button type="button" class="btn btn-outline">Export Data</button>
                    </div>

                    <section class="card">
                        <div class="card-header">
                            <div>
                                <div class="card-title">Add New Reservation</div>
                                <div class="card-subtitle">Quickly create a reservation for an existing or new guest.
                                </div>
                            </div>
                        </div>
                        <% if (showSuccess) { %>
                            <div class="alert alert-success">Reservation has been created successfully.</div>
                            <% } %>
                                <% if (serverError !=null) { %>
                                    <div id="reservation-error" class="form-error">
                                        <%= serverError %>
                                    </div>
                                    <% } else { %>
                                        <div id="reservation-error" class="form-error" style="display:none;"></div>
                                        <% } %>
                                            <form class="add-form" action="reservation" method="post"
                                                id="reservation-form">
                                                <div>
                                                    <div class="field-label">Guest Selection</div>
                                                    <select name="guestId" id="guestSelect" required>
                                                        <option value="">Select guest</option>
                                                        <% if (guests !=null) { for (Guest g : guests) { String
                                                            label=g.getName(); String phone=g.getNumber(); %>
                                                            <option value="<%= g.getId() %>">
                                                                <%= label %>
                                                                    <% if (phone !=null && !phone.isEmpty()) { %> - <%=
                                                                            phone %>
                                                                            <% } %>
                                                            </option>
                                                            <% } } %>
                                                    </select>
                                                </div>
                                                <div>
                                                    <div class="field-label">Room Type</div>
                                                    <select name="roomType" id="roomType" required>
                                                        <option value="">Choose type</option>
                                                        <option value="executive">Executive Suite</option>
                                                        <option value="deluxe">Deluxe Room</option>
                                                        <option value="standard">Standard Room</option>
                                                    </select>
                                                </div>
                                                <div>
                                                    <div class="field-label">Air Conditioning</div>
                                                    <div class="ac-toggle" id="ac-toggle">
                                                        <button type="button" class="ac-option active"
                                                            data-value="AC">AC</button>
                                                        <button type="button" class="ac-option"
                                                            data-value="Non-AC">Non-AC</button>
                                                    </div>
                                                    <input type="hidden" name="acType" id="acType" value="AC">
                                                </div>
                                                <div>
                                                    <div class="field-label">Check-in Date</div>
                                                    <input type="date" name="checkIn" id="checkIn" required>
                                                </div>
                                                <div>
                                                    <div class="field-label">Check-out Date</div>
                                                    <input type="date" name="checkOut" id="checkOut" required>
                                                </div>
                                                <div>
                                                    <div class="field-label">Price (per night)</div>
                                                    <input type="text" id="priceDisplay" name="priceDisplay"
                                                        placeholder="Enter one night price" required>
                                                </div>
                                                <div>
                                                    <button type="submit" class="btn btn-primary">Create
                                                        Reservation</button>
                                                </div>
                                            </form>
                    </section>

                    <section class="card">
                        <div class="table-header">
                            <div class="table-header-title">All Reservations</div>
                            <div class="search-wrapper">
                                <span class="search-icon">🔍</span>
                                <input type="text" class="search-input" placeholder="Search reservations...">
                            </div>
                        </div>
                        <table>
                            <thead>
                                <tr>
                                    <th>Reservation ID</th>
                                    <th>Name</th>
                                    <th>Room Type</th>
                                    <th>Check In</th>
                                    <th>Check Out</th>
                                    <th>One Night Price</th>
                                    <th>Total Price</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% java.util.List reservations=(java.util.List) request.getAttribute("reservations"); if
                                    (reservations !=null && !reservations.isEmpty()) { for (int i=0; i <
                                    reservations.size(); i++) { models.Reservation r=(models.Reservation)
                                    reservations.get(i); java.sql.Date checkInDate=r.getCheckIn(); java.sql.Date
                                    checkOutDate=r.getCheckOut(); long nights=0; if (checkInDate !=null && checkOutDate
                                    !=null) { long diffMs=checkOutDate.getTime() - checkInDate.getTime(); if (diffMs> 0)
                                    {
                                    nights = diffMs / (24L * 60L * 60L * 1000L);
                                    if (nights == 0) {
                                    nights = 1;
                                    }
                                    }
                                    }
                                    double totalPrice = nights * r.getNightPrice();
                                    String resCode = String.format("RES%03d", r.getId());
                                    String status = r.getStatus();
                                    String statusClass = "status-pending";
                                    String statusLabel = "Pending";
                                    if ("Paid".equalsIgnoreCase(status)) {
                                    statusClass = "status-confirmed";
                                    statusLabel = "complete";
                                    }
                                    %>
                                    <tr>
                                        <td><a href="#" class="reservation-link">
                                                <%= resCode %>
                                            </a></td>
                                        <td class="guest-name">
                                            <%= r.getName() %>
                                        </td>
                                        <td><span class="room-type-badge">
                                                <%= r.getRoomType() %>
                                            </span></td>
                                        <td>
                                            <%= checkInDate %>
                                        </td>
                                        <td>
                                            <%= checkOutDate %>
                                        </td>
                                        <td>$<%= String.format("%.2f", r.getNightPrice()) %>
                                        </td>
                                        <td>$<%= String.format("%.2f", totalPrice) %>
                                        </td>
                                        <td><span class="status-badge <%= statusClass %>">
                                                <%= statusLabel %>
                                            </span></td>
                                    </tr>
                                    <% } } else { %>
                                        <tr>
                                            <td colspan="8" style="text-align:center; color:#6b7280;">No reservations
                                                found.</td>
                                        </tr>
                                        <% } %>
                            </tbody>
                        </table>
                        <div class="table-footer">
                            <div>Showing 1 to 3 of 42 reservations</div>
                            <div class="pagination">
                                <button type="button" class="page-btn">‹</button>
                                <button type="button" class="page-btn active">1</button>
                                <button type="button" class="page-btn">2</button>
                                <button type="button" class="page-btn">3</button>
                                <button type="button" class="page-btn">›</button>
                            </div>
                        </div>
                    </section>

                    <section class="card">
                        <div class="table-header">
                            <div class="table-header-title">Reservation History</div>
                        </div>
                        <table>
                            <thead>
                                <tr>
                                    <th>History ID</th>
                                    <th>Guest Name</th>
                                    <th>Room Type</th>
                                    <th>Check In</th>
                                    <th>Check Out</th>
                                    <th>Total</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% if (reservationHistory !=null && !reservationHistory.isEmpty()) {
                                    java.text.DecimalFormat dfHistory=new java.text.DecimalFormat("$#,##0.00"); for
                                    (Reservation r : reservationHistory) { // Calculate total for display 
                                    java.sql.Date checkInDate=r.getCheckIn(); java.sql.Date checkOutDate=r.getCheckOut(); long
                                    nights=1; if (checkInDate !=null && checkOutDate !=null) { long
                                    diffMs=checkOutDate.getTime() - checkInDate.getTime(); if (diffMs> 0) {
                                    nights = diffMs / (24L * 60L * 60L * 1000L);
                                    if (nights == 0) nights = 1;
                                    }
                                    }
                                    double totalAmount = nights * r.getNightPrice();
                                    %>
                                    <tr>
                                        <td>#HIS-<%= r.getId() %>
                                        </td>
                                        <td class="guest-name">
                                            <%= r.getName() %>
                                        </td>
                                        <td>
                                            <span class="room-type-badge">
                                                <%= r.getRoomType() %>
                                            </span>
                                        </td>
                                        <td>
                                            <%= r.getCheckIn() %>
                                        </td>
                                        <td>
                                            <%= r.getCheckOut() %>
                                        </td>
                                        <td class="guest-name">
                                            <%= dfHistory.format(totalAmount) %>
                                        </td>
                                        <td>
                                            <span class="status-badge status-complete">
                                                <%= r.getStatus() %>
                                            </span>
                                        </td>
                                    </tr>
                                    <% } } else { %>
                                        <tr>
                                            <td colspan="7" style="text-align:center; color:#6b7280;">No reservation
                                                history found.</td>
                                        </tr>
                                        <% } %>
                            </tbody>
                        </table>
                    </section>
                </div>

    </body>
    <script>
        (function () {
            var form = document.getElementById("reservation-form");
            var guestSelect = document.getElementById("guestSelect");
            var roomTypeSelect = document.getElementById("roomType");
            var checkInInput = document.getElementById("checkIn");
            var checkOutInput = document.getElementById("checkOut");
            var acToggle = document.getElementById("ac-toggle");
            var acHidden = document.getElementById("acType");
            var priceDisplay = document.getElementById("priceDisplay");
            var errorBox = document.getElementById("reservation-error");

            function parseDate(value) {
                if (!value) {
                    return null;
                }
                var parts = value.split("-");
                if (parts.length !== 3) {
                    return null;
                }
                return new Date(parseInt(parts[0], 10), parseInt(parts[1], 10) - 1, parseInt(parts[2], 10));
            }

            function clearError() {
                if (errorBox) {
                    errorBox.style.display = "none";
                    errorBox.textContent = "";
                }
            }

            function showError(message) {
                if (!errorBox) {
                    return;
                }
                errorBox.textContent = message;
                errorBox.style.display = "block";
            }

            function validateDatesInline() {
                clearError();
                var checkInDate = parseDate(checkInInput.value);
                var checkOutDate = parseDate(checkOutInput.value);
                if (!checkInDate || !checkOutDate) {
                    return;
                }
                var msPerDay = 24 * 60 * 60 * 1000;
                var diff = (checkOutDate.getTime() - checkInDate.getTime()) / msPerDay;
                if (diff <= 0) {
                    showError("Check-out date must be after check-in date.");
                }
            }

            if (acToggle) {
                acToggle.addEventListener("click", function (event) {
                    var target = event.target;
                    if (!target.classList.contains("ac-option")) {
                        return;
                    }
                    var options = acToggle.querySelectorAll(".ac-option");
                    for (var i = 0; i < options.length; i++) {
                        options[i].classList.remove("active");
                    }
                    target.classList.add("active");
                    var value = target.getAttribute("data-value");
                    acHidden.value = value;
                });
            }

            checkInInput.addEventListener("change", validateDatesInline);
            checkOutInput.addEventListener("change", validateDatesInline);

            form.addEventListener("submit", function (event) {
                clearError();
                if (!guestSelect.value) {
                    showError("Please select a guest.");
                    event.preventDefault();
                    return;
                }
                if (!roomTypeSelect.value) {
                    showError("Please select a room type.");
                    event.preventDefault();
                    return;
                }
                if (!checkInInput.value || !checkOutInput.value) {
                    showError("Please select both check-in and check-out dates.");
                    event.preventDefault();
                    return;
                }
                var checkInDate = parseDate(checkInInput.value);
                var checkOutDate = parseDate(checkOutInput.value);
                if (!checkInDate || !checkOutDate || checkOutDate.getTime() <= checkInDate.getTime()) {
                    showError("Check-out date must be after check-in date.");
                    event.preventDefault();
                    return;
                }
            });
        })();
    </script>

    </html>