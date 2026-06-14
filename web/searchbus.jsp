<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>BusGo — Book Your Journey</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="css/style.css"/>
        <style>
            select.input-clean {
                appearance: none;
                -webkit-appearance: none;
                background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='%236b7280' stroke-width='2'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
                background-repeat: no-repeat;
                background-position: right 0.9rem center;
                cursor: pointer;
            }
            .loading-option {
                color: var(--muted);
                font-style: italic;
            }
        </style>
    </head>
    <body>

        <nav class="navbar">
            <div class="container">
                <a class="navbar-brand" href="searchbus.jsp">🚌 Bus<span>Go</span></a>
                <div class="nav-links">
                    <% if (session.getAttribute("user") != null) { %>
                    <a href="home.jsp"><i class="bi bi-house"></i> Home</a>
                    <a href="mybookings.jsp"><i class="bi bi-journal-bookmark"></i> My Bookings</a>
                    <a href="LogoutServletUrl" class="btn-logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
                    <% } else { %>
                    <a href="login.jsp"><i class="bi bi-box-arrow-in-right"></i> Login</a>
                    <a href="register.jsp" class="btn-logout"><i class="bi bi-person-plus"></i> Register</a>
                    <% }%>
                </div>
            </div>
        </nav>

        <div class="page">
            <div class="container" style="max-width:900px; margin:0 auto; padding:0 1.5rem;">

                <div class="hero-section" style="margin-bottom:2rem;">
                    <div class="hero-badge">Fast & Easy Booking</div>
                    <h1>Where are you<br>headed today?</h1>
                    <p>Search buses, compare fares, and book your seat in seconds.</p>
                </div>

                <div class="search-box">
                    <form action="SearchBusServletUrl" method="post">
                        <div class="search-row">

                            <div class="search-field">
                                <label class="form-label-clean">
                                    <i class="bi bi-geo-alt-fill" style="color:var(--red)"></i> From City
                                </label>
                                <div class="input-group-icon">
                                    <i class="bi bi-building icon"></i>
                                    <select id="sourceSelect" name="source" class="input-clean" required>
                                        <option class="loading-option" value="" disabled selected>Loading cities...</option>
                                    </select>
                                </div>
                            </div>

                            <div style="display:flex; align-items:flex-end; padding-bottom:2px; color:var(--muted); font-size:1.3rem;">
                                <i class="bi bi-arrow-right"></i>
                            </div>

                            <div class="search-field">
                                <label class="form-label-clean">
                                    <i class="bi bi-geo-alt-fill" style="color:var(--green)"></i> To City
                                </label>
                                <div class="input-group-icon">
                                    <i class="bi bi-building icon"></i>
                                    <select id="destSelect" name="destination" class="input-clean" required>
                                        <option class="loading-option" value="" disabled selected>Loading cities...</option>
                                    </select>
                                </div>
                            </div>

                            <div>
                                <label class="form-label-clean" style="opacity:0">Search</label>
                                <button type="submit" class="btn-primary-clean" style="height:46px; white-space:nowrap;">
                                    <i class="bi bi-search"></i> Find Buses
                                </button>
                            </div>

                        </div>
                    </form>
                </div>

                <div style="display:grid; grid-template-columns:repeat(3,1fr); gap:1rem; margin-top:1.5rem;">
                    <div class="card-clean" style="text-align:center; padding:1.5rem;">
                        <div style="font-size:1.8rem; font-weight:700; color:var(--navy);">120+</div>
                        <div style="font-size:0.85rem; color:var(--muted); margin-top:0.2rem;">Buses Available</div>
                    </div>
                    <div class="card-clean" style="text-align:center; padding:1.5rem;">
                        <div style="font-size:1.8rem; font-weight:700; color:var(--navy);">5,000+</div>
                        <div style="font-size:0.85rem; color:var(--muted); margin-top:0.2rem;">Happy Travelers</div>
                    </div>
                    <div class="card-clean" style="text-align:center; padding:1.5rem;">
                        <div style="font-size:1.8rem; font-weight:700; color:var(--navy);">24/7</div>
                        <div style="font-size:0.85rem; color:var(--muted); margin-top:0.2rem;">Customer Support</div>
                    </div>
                </div>

            </div>
        </div>

        <script>
            const ctx = '${pageContext.request.contextPath}';

            async function loadCities() {
                try {
                    const res = await fetch(ctx + '/api/cities');

                    if (!res.ok) {
                        throw new Error('Server returned ' + res.status);
                    }

                    const data = await res.json();
                    const cities = data.cities;

                    const sourceSelect = document.getElementById('sourceSelect');
                    const destSelect = document.getElementById('destSelect');

                    sourceSelect.innerHTML = '<option value="" disabled selected>Select departure city</option>';
                    destSelect.innerHTML = '<option value="" disabled selected>Select destination city</option>';

                    cities.forEach(city => {
                        const opt1 = document.createElement('option');
                        opt1.value = city;
                        opt1.textContent = city;
                        sourceSelect.appendChild(opt1);

                        const opt2 = document.createElement('option');
                        opt2.value = city;
                        opt2.textContent = city;
                        destSelect.appendChild(opt2);
                    });

                } catch (err) {
                    console.error('Failed to load cities:', err);
                    document.getElementById('sourceSelect').innerHTML =
                            '<option value="" disabled selected>Failed to load cities</option>';
                    document.getElementById('destSelect').innerHTML =
                            '<option value="" disabled selected>Failed to load cities</option>';
                }
            }

            loadCities();
        </script>

    </body>
</html>