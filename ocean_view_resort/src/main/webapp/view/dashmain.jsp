<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Preview • Ocean View Resort</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        .dashmain-root {
            padding: 24px 16px;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .dashmain-hero {
            max-width: 1024px;
            width: 100%;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 18px 40px rgba(15, 23, 42, 0.18);
            border: 1px solid #e5e7eb;
            background: #ffffff;
        }

        .dashmain-hero-image-wrapper {
            width: 100%;
        }

        .dashmain-hero-image {
            display: block;
            width: 100%;
            height: auto;
        }

        @media (max-width: 768px) {
            .dashmain-root {
                padding: 16px 8px;
            }

            .dashmain-hero {
                border-radius: 14px;
                box-shadow: 0 12px 26px rgba(15, 23, 42, 0.16);
            }
        }
    </style>
</head>
<body>
    <div class="dashmain-root">
        <section class="dashmain-hero"
                 aria-label="Visual preview of the Ocean View Resort bookings dashboard">
            <div class="dashmain-hero-image-wrapper">
                <img class="dashmain-hero-image"
                     src="<%= request.getContextPath() %>/assets/images/dashboard-preview.png"
                     alt="Ocean View Resort dashboard showing bookings, occupancy and arrivals overview">
            </div>
        </section>
    </div>
</body>
</html>
