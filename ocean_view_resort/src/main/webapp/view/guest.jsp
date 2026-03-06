<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.List,models.Guest"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Guest • Ocean View Resort</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #0284c7;
            --primary-dark: #0369a1;
            --accent: #38bdf8;
            --text: #0f172a;
            --text-light: #475569;
            --bg: #f8fafc;
            --card: #ffffff;
            --border: #e2e8f0;
            --shadow-sm: 0 4px 6px -1px rgba(0,0,0,0.1), 0 2px 4px -1px rgba(0,0,0,0.06);
            --shadow-md: 0 10px 25px -5px rgba(0,0,0,0.1), 0 10px 10px -5px rgba(0,0,0,0.04);
            --radius-lg: 16px;
            --radius-xl: 24px;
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

        .breadcrumb {
            font-size: 0.85rem;
            color: var(--text-light);
        }

        .breadcrumb span {
            color: var(--text);
            font-weight: 500;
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
            font-size: 1.2rem;
            font-weight: 600;
        }

        .card-subtitle {
            font-size: 0.9rem;
            color: var(--text-light);
            margin-top: 4px;
        }

        .add-form {
            display: grid;
            grid-template-columns: minmax(0, 2fr) minmax(0, 1.6fr) minmax(0, 2.2fr) auto;
            gap: 12px;
            align-items: center;
        }

        .add-form .field-label {
            font-size: 0.8rem;
            font-weight: 500;
            color: var(--text-light);
            margin-bottom: 4px;
        }

        .add-form input {
            width: 100%;
            padding: 10px 12px;
            border-radius: 10px;
            border: 1px solid var(--border);
            font-size: 0.95rem;
            transition: border-color 0.2s, box-shadow 0.2s, background-color 0.2s;
            background: #f9fafb;
        }

        .add-form input:focus {
            outline: none;
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.18);
            background: white;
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

        th, td {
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

        .guest-name {
            font-weight: 600;
        }

        .guest-meta {
            font-size: 0.8rem;
            color: var(--text-light);
        }

        .action-link {
            font-size: 0.8rem;
            color: var(--accent);
            text-decoration: none;
            font-weight: 500;
        }

        .action-link:hover {
            text-decoration: underline;
        }

        .delete-form {
            display: inline;
        }

        .delete-button {
            background: none;
            border: none;
            padding: 0;
            cursor: pointer;
            font-size: 1.1rem;
            color: #dc2626;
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

        .modal-backdrop {
            position: fixed;
            inset: 0;
            background: rgba(15, 23, 42, 0.45);
            display: none;
            align-items: center;
            justify-content: center;
            z-index: 40;
        }

        .modal-backdrop.active {
            display: flex;
        }

        .modal-dialog {
            background: #ffffff;
            border-radius: 16px;
            padding: 20px 24px;
            max-width: 420px;
            width: 100%;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border);
        }

        .modal-title {
            font-size: 1rem;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .modal-body {
            font-size: 0.9rem;
            color: var(--text-light);
            margin-bottom: 18px;
        }

        .modal-actions {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }

        .btn-danger {
            background: #dc2626;
            color: white;
        }

        .btn-danger:hover {
            background: #b91c1c;
        }

        .btn-ghost {
            background: transparent;
            border: 1px solid var(--border);
            color: var(--text-light);
        }

        .btn-ghost:hover {
            background: #f1f5f9;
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

        @media (max-width: 768px) {
            .top-bar {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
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

        .alert {
            padding: 10px 14px;
            border-radius: 10px;
            margin-bottom: 16px;
            font-size: 0.86rem;
        }

        .alert-success {
            background: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        .alert-error {
            background: #fee2e2;
            color: #b91c1c;
            border: 1px solid #fecaca;
        }
    </style>
</head>
<body>

<%
    String errorMessage = (String) request.getAttribute("errorMessage");
    String nameValue = request.getAttribute("name") != null ? (String) request.getAttribute("name") : "";
    String contactValue = request.getAttribute("contact") != null ? (String) request.getAttribute("contact") : "";
    String addressValue = request.getAttribute("address") != null ? (String) request.getAttribute("address") : "";
    String successParam = request.getParameter("success");
    boolean showSuccess = "1".equals(successParam) && errorMessage == null;
    String deletedParam = request.getParameter("deleted");
    String deleteErrorParam = request.getParameter("deleteError");
    boolean showDeleteSuccess = "1".equals(deletedParam);
    String deleteErrorMessage = null;
    if ("constraint".equals(deleteErrorParam)) {
        deleteErrorMessage = "Cannot delete guest because there are related reservations.";
    } else if ("notfound".equals(deleteErrorParam)) {
        deleteErrorMessage = "Guest not found.";
    } else if ("1".equals(deleteErrorParam)) {
        deleteErrorMessage = "Unable to delete guest. Please try again.";
    }
    List<Guest> guests = (List<Guest>) request.getAttribute("guests");
    int totalGuests = guests != null ? guests.size() : 0;
%>

    <div id="guest-interface-root">
        <div class="container">
        <% if (showSuccess) { %>
            <div class="alert alert-success">
                Guest details have been saved successfully.
            </div>
        <% } %>
        <% if (showDeleteSuccess) { %>
            <div class="alert alert-success">
                Guest has been deleted successfully.
            </div>
        <% } %>
        <% if (errorMessage != null) { %>
            <div class="alert alert-error">
                <%= errorMessage %>
            </div>
        <% } %>
        <% if (deleteErrorMessage != null) { %>
            <div class="alert alert-error">
                <%= deleteErrorMessage %>
            </div>
        <% } %>
        <div class="top-bar">
            <div class="breadcrumb">
                Management › <span>Guest Directory</span>
            </div>
            <button type="button" class="btn btn-outline">Export Data</button>
        </div>

        <section class="card">
            <div class="card-header">
                <div>
                    <div class="card-title">Add New Guest</div>
                    <div class="card-subtitle">Easily register new arrivals and manage guest profiles.</div>
                </div>
            </div>
            <form class="add-form" action="<%= request.getContextPath() %>/guest" method="post">
                <div>
                    <div class="field-label">Guest Name</div>
                    <input type="text" name="name" placeholder="Full name" required value="<%= nameValue %>">
                </div>
                <div>
                    <div class="field-label">Contact Number</div>
                    <input type="tel" name="contact" placeholder="+1 (555) 000-0000" required pattern="[0-9+() -]{7,20}" title="Enter a valid contact number" value="<%= contactValue %>">
                </div>
                <div>
                    <div class="field-label">Residential Address</div>
                    <input type="text" name="address" placeholder="Street, City, Country" required value="<%= addressValue %>">
                </div>
                <div>
                    <button type="submit" class="btn btn-primary">+ Add Guest</button>
                </div>
            </form>
        </section>

        <section class="card">
            <div class="table-header">
                <div class="table-header-title">All Guests</div>
                <div class="search-wrapper">
                    <span class="search-icon">🔍</span>
                    <input type="text" class="search-input" placeholder="Search guests...">
                </div>
            </div>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Guest ID</th>
                            <th>Name</th>
                            <th>Contact</th>
                            <th>Address</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        if (guests != null && !guests.isEmpty()) {
                            for (Guest guest : guests) {
                                String formattedId = String.format("G%03d", guest.getId());
                    %>
                        <tr>
                            <td>#<%= formattedId %></td>
                            <td>
                                <div class="guest-name"><%= guest.getName() %></div>
                            </td>
                            <td class="guest-meta"><%= guest.getNumber() %></td>
                            <td class="guest-meta"><%= guest.getAddress() %></td>
                            <td>
                                <form class="delete-form" action="<%= request.getContextPath() %>/guest" method="post">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="<%= guest.getId() %>">
                                    <button type="submit" class="action-link delete-button" title="Delete guest">🗑</button>
                                </form>
                            </td>
                        </tr>
                    <%
                            }
                        } else {
                    %>
                        <tr>
                            <td colspan="5" class="guest-meta">No guests found.</td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
                <div class="table-footer">
                    <div>
                        <%
                            if (totalGuests > 0) {
                        %>
                            Showing 1 to <%= totalGuests %> of <%= totalGuests %> guests
                        <%
                            } else {
                        %>
                            Showing 0 of 0 guests
                        <%
                            }
                        %>
                    </div>
                    <div class="pagination">
                        <button type="button" class="page-btn">‹</button>
                        <button type="button" class="page-btn active">1</button>
                        <button type="button" class="page-btn">2</button>
                        <button type="button" class="page-btn">3</button>
                        <button type="button" class="page-btn">›</button>
                    </div>
                </div>
                    </div>
        </section>
    </div>

    <div class="modal-backdrop" id="delete-modal">
        <div class="modal-dialog">
            <div class="modal-title">Delete guest</div>
            <div class="modal-body" id="delete-modal-message">
                Are you sure you want to delete this guest? This action cannot be undone.
            </div>
            <div class="modal-actions">
                <button type="button" class="btn btn-ghost" id="delete-modal-cancel">Cancel</button>
                <button type="button" class="btn btn-danger" id="delete-modal-ok">OK</button>
            </div>
        </div>
    </div>

    <script>
        (function () {
            var modal = document.getElementById("delete-modal");
            var modalMessage = document.getElementById("delete-modal-message");
            var cancelBtn = document.getElementById("delete-modal-cancel");
            var okBtn = document.getElementById("delete-modal-ok");
            var activeForm = null;
            var activeGuestLabel = "";
            var isSubmitting = false;

            function showModal(label) {
                activeGuestLabel = label;
                modalMessage.textContent = "Are you sure you want to delete this guest (" + label + ")? This action cannot be undone.";
                modal.classList.add("active");
            }

            function hideModal() {
                modal.classList.remove("active");
                activeForm = null;
                activeGuestLabel = "";
                isSubmitting = false;
                okBtn.disabled = false;
                cancelBtn.disabled = false;
                okBtn.textContent = "OK";
            }

            function showInlineError(message) {
                var container = document.querySelector("#guest-interface-root .container");
                if (!container) {
                    return;
                }
                var existing = document.getElementById("delete-error-inline");
                if (!existing) {
                    existing = document.createElement("div");
                    existing.id = "delete-error-inline";
                    existing.className = "alert alert-error";
                    container.insertBefore(existing, container.firstChild);
                }
                existing.textContent = message;
            }

            document.addEventListener("click", function (event) {
                var target = event.target;
                if (target && target.classList.contains("delete-button")) {
                    event.preventDefault();
                    var form = target.closest("form");
                    if (!form) {
                        return;
                    }
                    var row = target.closest("tr");
                    var label = "";
                    if (row) {
                        var idCell = row.querySelector("td:first-child");
                        if (idCell) {
                            label = idCell.textContent.trim();
                        }
                    }
                    activeForm = form;
                    showModal(label || "this guest");
                }
            });

            cancelBtn.addEventListener("click", function () {
                if (isSubmitting) {
                    return;
                }
                hideModal();
            });

            okBtn.addEventListener("click", function () {
                if (!activeForm || isSubmitting) {
                    return;
                }
                isSubmitting = true;
                okBtn.disabled = true;
                cancelBtn.disabled = true;
                okBtn.textContent = "Deleting...";

                var formData = new FormData(activeForm);
                fetch(activeForm.action, {
                    method: activeForm.method || "post",
                    body: formData
                }).then(function (response) {
                    if (!response.ok) {
                        throw new Error("Request failed");
                    }
                    window.location.reload();
                }).catch(function () {
                    hideModal();
                    showInlineError("Unable to delete guest. Please try again.");
                });
            });
        })();
    </script>

</body>
</html>
