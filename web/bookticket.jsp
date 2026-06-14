<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.User, dao.BusDAO, model.Bus"%>
<%
    if (session.getAttribute("user") == null) {
        String id2 = request.getParameter("id");
        response.sendRedirect("login.jsp?redirect=bookticket.jsp?id=" + id2);
        return;
    }
    String busId = request.getParameter("id");
    Bus bus = new BusDAO().getBusById(Integer.parseInt(busId));
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Book Ticket — BusGo</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=DM+Serif+Display&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="css/style.css"/>
        <style>
            /* ── Stepper ── */
            .stepper {
                display:flex;
                align-items:center;
                margin-bottom:2.5rem;
            }
            .step {
                display:flex;
                align-items:center;
                gap:0.6rem;
                font-size:0.85rem;
                font-weight:600;
                color:var(--muted);
            }
            .step.active {
                color:var(--navy);
            }
            .step.done {
                color:var(--green);
            }
            .step-num {
                width:30px;
                height:30px;
                border-radius:50%;
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:0.8rem;
                font-weight:700;
                background:var(--border);
                color:var(--muted);
            }
            .step.active .step-num {
                background:var(--navy);
                color:#fff;
            }
            .step.done  .step-num  {
                background:var(--green);
                color:#fff;
            }
            .step-line  {
                flex:1;
                height:2px;
                background:var(--border);
                margin:0 0.5rem;
            }
            .step-line.done {
                background:var(--green);
            }

            /* ── Date Picker Row ── */
            .date-row {
                display:flex;
                align-items:center;
                gap:1rem;
                background:var(--bg);
                border-radius:var(--radius-sm);
                padding:1rem 1.25rem;
                margin-bottom:1.5rem;
            }
            .date-row label {
                font-weight:600;
                font-size:0.9rem;
                white-space:nowrap;
            }
            .date-row input[type=date] {
                flex:1;
                border:1.5px solid var(--border);
                border-radius:8px;
                padding:0.55rem 0.9rem;
                font-family:'DM Sans',sans-serif;
                font-size:0.9rem;
                outline:none;
            }
            .date-row input[type=date]:focus {
                border-color:var(--navy);
            }

            /* ── Bus Outer Shell ── */
            .bus-shell {
                border:2px solid var(--border);
                border-radius:16px;
                padding:1.25rem;
                background:#fafafa;
                margin-bottom:1.25rem;
            }
            .bus-front-bar {
                background:var(--navy);
                color:#fff;
                border-radius:8px;
                padding:0.45rem 0.9rem;
                font-size:0.78rem;
                font-weight:700;
                letter-spacing:1px;
                text-align:center;
                margin-bottom:1.25rem;
                display:flex;
                align-items:center;
                justify-content:center;
                gap:0.5rem;
            }

            /* ── Column Labels ── */
            .col-labels {
                display:flex;
                align-items:center;
                gap:6px;
                padding-left:28px;
                margin-bottom:8px;
            }
            .col-lbl {
                width:46px;
                text-align:center;
                font-size:0.72rem;
                font-weight:700;
                color:var(--muted);
            }
            .aisle-lbl {
                width:20px;
            }

            /* ── Seat Row ── */
            .seat-row {
                display:flex;
                align-items:center;
                gap:6px;
                margin-bottom:8px;
            }
            .row-lbl {
                width:22px;
                font-size:0.72rem;
                color:var(--muted);
                text-align:right;
                flex-shrink:0;
            }
            .seat-aisle {
                width:20px;
            }

            /* ── Individual Seat ── */
            .seat {
                width:46px;
                height:42px;
                border-radius:8px 8px 3px 3px;
                border:2px solid var(--border);
                background:#fff;
                cursor:pointer;
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:0.72rem;
                font-weight:600;
                color:var(--text);
                transition:all 0.15s;
                user-select:none;
                position:relative;
            }
            .seat::after {
                content:'';
                position:absolute;
                bottom:-6px;
                left:18%;
                right:18%;
                height:4px;
                background:var(--border);
                border-radius:0 0 4px 4px;
            }
            .seat-w {
                background:#f0faf0;
            }
            .seat:hover:not(.booked):not(.selected) {
                border-color:var(--navy);
                background:#e8f0fe;
                transform:translateY(-2px);
                box-shadow:0 4px 8px rgba(0,0,0,0.1);
            }
            .seat.selected {
                background:var(--navy)!important;
                border-color:var(--navy)!important;
                color:#fff;
            }
            .seat.selected::after {
                background:var(--navy);
            }
            .seat.booked {
                background:#f0f0f0!important;
                border-color:#ddd!important;
                cursor:not-allowed;
                color:#bbb;
            }
            .seat.booked::after {
                background:#ddd;
            }

            /* ── Legend ── */
            .seat-legend {
                display:flex;
                gap:1.25rem;
                justify-content:center;
                margin-top:1.25rem;
                font-size:0.8rem;
                color:var(--muted);
                flex-wrap:wrap;
            }
            .legend-dot {
                width:14px;
                height:14px;
                border-radius:3px;
                display:inline-block;
                margin-right:4px;
                vertical-align:middle;
                border:2px solid #ddd;
            }

            /* ── Summary ── */
            .summary-row {
                display:flex;
                justify-content:space-between;
                padding:0.6rem 0;
                border-bottom:1px solid var(--border);
                font-size:0.9rem;
            }
            .summary-row:last-child {
                border:none;
            }
            .summary-total {
                font-size:1.3rem;
                font-weight:700;
                color:var(--navy);
            }

            /* ── Payment Tabs ── */
            .pay-tabs {
                display:flex;
                gap:0.5rem;
                margin-bottom:1.5rem;
            }
            .pay-tab {
                flex:1;
                padding:0.75rem;
                border-radius:var(--radius-sm);
                border:2px solid var(--border);
                background:#fff;
                cursor:pointer;
                text-align:center;
                font-weight:600;
                font-size:0.85rem;
                color:var(--muted);
                font-family:'DM Sans',sans-serif;
            }
            .pay-tab.active {
                border-color:var(--navy);
                color:var(--navy);
                background:var(--bg);
            }
            .pay-panel {
                display:none;
            }
            .pay-panel.active {
                display:block;
            }
            .card-input-row {
                display:grid;
                grid-template-columns:1fr 1fr;
                gap:1rem;
            }

            /* ── Sections ── */
            .section {
                display:none;
            }
            .section.active {
                display:block;
            }

            /* ── Placeholder ── */
            .seat-placeholder {
                text-align:center;
                padding:2.5rem 1rem;
                color:var(--muted);
            }
            .seat-placeholder i {
                font-size:2.5rem;
                display:block;
                margin-bottom:0.75rem;
                opacity:0.4;
            }
        </style>
    </head>
    <body>
        <%@ include file="navbar.jsp" %>
        <div class="page">
            <div class="container" style="max-width:700px; margin:0 auto; padding:0 1.5rem;">

                <a href="javascript:history.back()" style="color:var(--muted); text-decoration:none; font-size:0.9rem; display:inline-flex; align-items:center; gap:0.3rem; margin-bottom:1.5rem;">
                    <i class="bi bi-arrow-left"></i> Back
                </a>

                <!-- Stepper -->
                <div class="stepper">
                    <div class="step active" id="step1"><div class="step-num">1</div> Seat &amp; Date</div>
                    <div class="step-line" id="line1"></div>
                    <div class="step" id="step2"><div class="step-num">2</div> Payment</div>
                    <div class="step-line" id="line2"></div>
                    <div class="step" id="step3"><div class="step-num">3</div> Confirmed</div>
                </div>

                <!-- Journey Banner -->
                <% if (bus != null) {%>
                <div class="card-clean" style="background:linear-gradient(135deg,var(--navy),var(--blue)); color:white; margin-bottom:1.5rem; padding:1.5rem 2rem;">
                    <div style="font-size:0.75rem; opacity:0.65; text-transform:uppercase; letter-spacing:0.5px; margin-bottom:0.4rem;">Your Journey</div>
                    <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:1rem;">
                        <div>
                            <div style="font-family:'DM Serif Display',serif; font-size:1.3rem;"><i class="bi bi-bus-front" style="color:var(--accent)"></i> <%= bus.getBusName()%></div>
                            <div style="font-size:0.9rem; opacity:0.8; margin-top:0.3rem;"><%= bus.getSourceCity()%> → <%= bus.getDestinationCity()%></div>
                        </div>
                        <div style="text-align:right;">
                            <div style="font-size:0.75rem; opacity:0.65;">Departure</div>
                            <div style="font-weight:600;"><%= bus.getDepartureTime()%></div>
                        </div>
                        <div style="text-align:right;">
                            <div style="font-size:0.75rem; opacity:0.65;">Fare / Seat</div>
                            <div style="font-family:'DM Serif Display',serif; font-size:1.4rem; color:var(--accent);">₹<%= bus.getFare()%></div>
                        </div>
                    </div>
                </div>
                <% }%>

                <!-- SECTION 1: Date + Seat Selection -->
                <div class="section active" id="sectionSeat">
                    <div class="card-clean">

                        <!-- Date Picker -->
                        <div class="date-row">
                            <label><i class="bi bi-calendar-event" style="color:var(--navy)"></i> Travel Date</label>
                            <input type="date" id="travelDateInput" onchange="onDateChange(this.value)">
                        </div>

                        <h5 style="font-weight:700; margin-bottom:1.25rem;"><i class="bi bi-grid-3x3"></i> Select Your Seats</h5>

                        <!-- Bus Seat Map -->
                        <div class="bus-shell">
                            <div class="bus-front-bar">
                                <i class="bi bi-person-fill"></i> DRIVER &nbsp;|&nbsp; 🚌 FRONT OF BUS
                            </div>

                            <!-- Column Headers -->
                            <div class="col-labels">
                                <div style="width:22px;"></div>
                                <div class="col-lbl">A</div>
                                <div class="col-lbl">B</div>
                                <div class="aisle-lbl"></div>
                                <div class="col-lbl">C</div>
                                <div class="col-lbl">D</div>
                            </div>

                            <!-- Seat Rows -->
                            <div id="seatContainer">
                                <div class="seat-placeholder">
                                    <i class="bi bi-calendar-check"></i>
                                    Please select a travel date to view available seats
                                </div>
                            </div>

                            <!-- Legend -->
                            <div class="seat-legend">
                                <span><span class="legend-dot" style="background:#f0faf0;"></span>Available (Window)</span>
                                <span><span class="legend-dot" style="background:#fff;"></span>Available (Aisle)</span>
                                <span><span class="legend-dot" style="background:var(--navy); border-color:var(--navy);"></span>Selected</span>
                                <span><span class="legend-dot" style="background:#f0f0f0; border-color:#ddd;"></span>Booked</span>
                            </div>
                        </div>

                        <!-- Selection Summary -->
                        <div style="background:var(--accent-light); border-radius:var(--radius-sm); padding:0.85rem 1rem; margin-bottom:1.25rem; font-size:0.9rem;">
                            <strong id="selectedCount">0 seats</strong> selected &nbsp;·&nbsp;
                            Total: <strong id="selectedTotal">₹0</strong>
                        </div>

                        <button onclick="goToPayment()" class="btn-primary-clean" style="width:100%; justify-content:center; font-size:1rem; padding:0.85rem;" id="proceedBtn" disabled>
                            <i class="bi bi-arrow-right"></i> Proceed to Payment
                        </button>
                    </div>
                </div>

                <!-- SECTION 2: Payment -->
                <div class="section" id="sectionPayment">
                    <div class="card-clean" style="margin-bottom:1rem;">
                        <h5 style="font-weight:700; margin-bottom:1.25rem;"><i class="bi bi-receipt"></i> Booking Summary</h5>
                        <div class="summary-row"><span>Bus</span><strong><%= bus != null ? bus.getBusName() : ""%></strong></div>
                        <div class="summary-row"><span>Route</span><strong><%= bus != null ? bus.getSourceCity() + " → " + bus.getDestinationCity() : ""%></strong></div>
                        <div class="summary-row"><span>Travel Date</span><strong id="sumDate">—</strong></div>
                        <div class="summary-row"><span>Seats Selected</span><strong id="sumSeats">—</strong></div>
                        <div class="summary-row"><span>Fare / Seat</span><strong>₹<%= bus != null ? bus.getFare() : 0%></strong></div>
                        <div class="summary-row" style="padding-top:0.75rem;">
                            <span style="font-weight:700;">Total Amount</span>
                            <span class="summary-total" id="sumTotal">₹0</span>
                        </div>
                    </div>

                    <div class="card-clean">
                        <h5 style="font-weight:700; margin-bottom:1.25rem;"><i class="bi bi-credit-card"></i> Payment Method</h5>
                        <div class="pay-tabs">
                            <button class="pay-tab active" onclick="switchTab('card', this)">💳 Card</button>
                            <button class="pay-tab" onclick="switchTab('upi', this)">📱 UPI</button>
                            <button class="pay-tab" onclick="switchTab('net', this)">🏦 Net Banking</button>
                        </div>

                        <!-- Card Panel -->
                        <div class="pay-panel active" id="panel-card">
                            <div class="form-field" style="margin-bottom:1rem;">
                                <label class="form-label-clean">Cardholder Name</label>
                                <div class="input-group-icon"><i class="bi bi-person icon"></i>
                                    <input type="text" class="input-clean" placeholder="<%= user.getName()%>" id="cardName">
                                </div>
                            </div>
                            <div class="form-field" style="margin-bottom:1rem;">
                                <label class="form-label-clean">Card Number</label>
                                <div class="input-group-icon"><i class="bi bi-credit-card icon"></i>
                                    <input type="text" class="input-clean" placeholder="1234  5678  9012  3456" id="cardNum" maxlength="19" oninput="formatCard(this)">
                                </div>
                            </div>
                            <div class="card-input-row" style="margin-bottom:1rem;">
                                <div class="form-field">
                                    <label class="form-label-clean">Expiry</label>
                                    <input type="text" class="input-clean" placeholder="MM / YY" id="cardExp" maxlength="7" oninput="formatExp(this)">
                                </div>
                                <div class="form-field">
                                    <label class="form-label-clean">CVV</label>
                                    <input type="password" class="input-clean" placeholder="•••" maxlength="3" id="cardCvv">
                                </div>
                            </div>
                        </div>

                        <!-- UPI Panel -->
                        <div class="pay-panel" id="panel-upi">
                            <div class="form-field" style="margin-bottom:1rem;">
                                <label class="form-label-clean">UPI ID</label>
                                <div class="input-group-icon"><i class="bi bi-at icon"></i>
                                    <input type="text" class="input-clean" placeholder="yourname@upi" id="upiId">
                                </div>
                            </div>
                            <div style="background:var(--bg); border-radius:var(--radius-sm); padding:1rem; text-align:center; color:var(--muted); font-size:0.85rem;">
                                <i class="bi bi-qr-code" style="font-size:2.5rem; display:block; margin-bottom:0.5rem;"></i>
                                Or scan QR code at your UPI app
                            </div>
                        </div>

                        <!-- Net Banking Panel -->
                        <div class="pay-panel" id="panel-net">
                            <div class="form-field" style="margin-bottom:1rem;">
                                <label class="form-label-clean">Select Bank</label>
                                <select class="input-clean" id="bankSelect">
                                    <option value="" disabled selected>Choose your bank</option>
                                    <option>State Bank of India</option>
                                    <option>HDFC Bank</option>
                                    <option>ICICI Bank</option>
                                    <option>Axis Bank</option>
                                    <option>Kotak Mahindra Bank</option>
                                    <option>Punjab National Bank</option>
                                    <option>Canara Bank</option>
                                </select>
                            </div>
                        </div>

                        <button onclick="processPayment()" class="btn-accent" style="width:100%; justify-content:center; font-size:1rem; padding:0.9rem; margin-top:0.5rem;">
                            <i class="bi bi-lock-fill"></i> Pay <span id="payBtnAmount">₹0</span> Securely
                        </button>
                        <div style="text-align:center; font-size:0.78rem; color:var(--muted); margin-top:0.75rem;">
                            <i class="bi bi-shield-lock"></i> 256-bit SSL encrypted · Your data is safe
                        </div>
                    </div>
                    <button onclick="goBack()" style="background:none; border:none; color:var(--muted); cursor:pointer; font-size:0.9rem; margin-top:0.75rem; display:flex; align-items:center; gap:0.3rem;">
                        <i class="bi bi-arrow-left"></i> Change seats
                    </button>
                </div>

                <!-- SECTION 3: Confirmation -->
                <div class="section" id="sectionConfirm">
                    <div class="card-clean" style="text-align:center; padding:3rem 2rem;">
                        <div style="width:80px; height:80px; background:var(--green-light); border-radius:50%; display:flex; align-items:center; justify-content:center; margin:0 auto 1.5rem; font-size:2.5rem;">✅</div>
                        <h2 style="font-family:'DM Serif Display',serif; color:var(--navy); margin-bottom:0.5rem;">Booking Confirmed!</h2>
                        <p style="color:var(--muted); margin-bottom:2rem;">Your seats have been reserved. Have a great journey!</p>
                        <div style="background:var(--bg); border-radius:var(--radius-sm); padding:1.25rem; text-align:left; margin-bottom:2rem;">
                            <div class="summary-row"><span>Booking ID</span><strong id="confirmId">—</strong></div>
                            <div class="summary-row"><span>Bus</span><strong><%= bus != null ? bus.getBusName() : ""%></strong></div>
                            <div class="summary-row"><span>Route</span><strong><%= bus != null ? bus.getSourceCity() + " → " + bus.getDestinationCity() : ""%></strong></div>
                            <div class="summary-row"><span>Travel Date</span><strong id="confirmDate">—</strong></div>
                            <div class="summary-row"><span>Seats</span><strong id="confirmSeats">—</strong></div>
                            <div class="summary-row"><span>Amount Paid</span><strong id="confirmAmount" style="color:var(--green);">—</strong></div>
                        </div>

                        <!-- Hidden form submits to servlet -->
                        <form id="bookingForm" action="BookTicketServletUrl" method="post" style="display:none;">
                            <input type="hidden" name="busId"       value="<%= busId%>">
                            <input type="hidden" name="seatCount"   id="hSeatCount">
                            <input type="hidden" name="travelDate"  id="hTravelDate">
                            <input type="hidden" name="bookedSeats" id="hBookedSeats">
                        </form>

                        <div style="display:flex; gap:1rem; justify-content:center; flex-wrap:wrap;">
                            <a href="mybookings.jsp" class="btn-primary-clean"><i class="bi bi-journal-bookmark"></i> View My Bookings</a>
                            <a href="searchbus.jsp" class="btn-primary-clean" style="background:var(--bg); color:var(--text); border:1.5px solid var(--border);">
                                <i class="bi bi-search"></i> Book Another
                            </a>
                        </div>
                    </div>
                </div>

            </div>
        </div>

        <script>
    const ctx = '${pageContext.request.contextPath}';
    const busId = '<%= busId%>';
    const totalSeats = <%= bus != null ? bus.getSeats() : 40%>;
    const farePerSeat = <%= bus != null ? bus.getFare() : 0%>;

    let selectedDate = '';
    let bookedSeats = new Set();
    let selectedSeats = new Set();

    // Set minimum date to today
    const today = new Date().toISOString().split('T')[0];
    document.getElementById('travelDateInput').min = today;

    // ── Date Change ──────────────────────────────────────────
    async function onDateChange(val) {
        selectedDate = val;
        selectedSeats.clear();
        updateSummary();

        if (!val) {
            buildSeats();
            return;
        }

        try {
            const res = await fetch(ctx + '/GetBookedSeatsUrl?busId=' + busId + '&date=' + val);
            const data = await res.json();
            bookedSeats = new Set(data.bookedSeats);
        } catch (e) {
            console.error('Failed to fetch booked seats', e);
            bookedSeats = new Set();
        }
        buildSeats();
    }

    // ── Build Seat Grid ──────────────────────────────────────
    function buildSeats() {
        const container = document.getElementById('seatContainer');
        container.innerHTML = '';

        if (!selectedDate) {
            container.innerHTML =
                    '<div class="seat-placeholder"><i class="bi bi-calendar-check"></i>' +
                    'Please select a travel date to view available seats</div>';
            return;
        }

        const rows = Math.ceil(totalSeats / 4);

        for (let r = 0; r < rows; r++) {
            const rowDiv = document.createElement('div');
            rowDiv.className = 'seat-row';

            // Row label
            const lbl = document.createElement('span');
            lbl.className = 'row-lbl';
            lbl.textContent = r + 1;
            rowDiv.appendChild(lbl);

            // Left pair: A (window), B (aisle)
            for (let c = 0; c < 2; c++) {
                const num = r * 4 + c + 1;
                if (num <= totalSeats)
                    rowDiv.appendChild(makeSeat(num, c === 0 ? 'w' : 'a'));
            }

            // Aisle gap
            const aisle = document.createElement('div');
            aisle.className = 'seat-aisle';
            rowDiv.appendChild(aisle);

            // Right pair: C (aisle), D (window)
            for (let c = 2; c < 4; c++) {
                const num = r * 4 + c + 1;
                if (num <= totalSeats)
                    rowDiv.appendChild(makeSeat(num, c === 3 ? 'w' : 'a'));
            }

            container.appendChild(rowDiv);
        }
    }

    function makeSeat(num, type) {
        const div = document.createElement('div');
        const booked = bookedSeats.has(num);
        div.className = 'seat seat-' + type + (booked ? ' booked' : '');
        div.dataset.num = num;
        div.textContent = num;
        if (!booked)
            div.onclick = () => toggleSeat(div, num);
        return div;
    }

    function toggleSeat(el, num) {
        if (selectedSeats.has(num)) {
            selectedSeats.delete(num);
            el.classList.remove('selected');
        } else {
            selectedSeats.add(num);
            el.classList.add('selected');
        }
        updateSummary();
    }

    function updateSummary() {
        const count = selectedSeats.size;
        const total = count * farePerSeat;
        document.getElementById('selectedCount').textContent = count + ' seat' + (count !== 1 ? 's' : '');
        document.getElementById('selectedTotal').textContent = '₹' + total.toLocaleString('en-IN');
        document.getElementById('proceedBtn').disabled = (count === 0 || !selectedDate);
    }

    // ── Navigation ───────────────────────────────────────────
    function goToPayment() {
        if (selectedSeats.size === 0 || !selectedDate)
            return;
        const count = selectedSeats.size;
        const total = count * farePerSeat;
        const seatList = [...selectedSeats].sort((a, b) => a - b).join(', ');
        const dateDisp = new Date(selectedDate + 'T00:00:00').toLocaleDateString('en-IN', {weekday: 'short', year: 'numeric', month: 'short', day: 'numeric'});

        document.getElementById('sumDate').textContent = dateDisp;
        document.getElementById('sumSeats').textContent = 'Seats ' + seatList + ' (' + count + ')';
        document.getElementById('sumTotal').textContent = '₹' + total.toLocaleString('en-IN');
        document.getElementById('payBtnAmount').textContent = '₹' + total.toLocaleString('en-IN');

        showSection('sectionPayment');
        setStep(2);
    }

    function goBack() {
        showSection('sectionSeat');
        setStep(1);
    }

    function showSection(id) {
        document.querySelectorAll('.section').forEach(s => s.classList.remove('active'));
        document.getElementById(id).classList.add('active');
    }

    function setStep(n) {
        for (let i = 1; i <= 3; i++) {
            const s = document.getElementById('step' + i);
            s.classList.remove('active', 'done');
            if (i < n)
                s.classList.add('done');
            if (i === n)
                s.classList.add('active');
        }
        for (let i = 1; i <= 2; i++)
            document.getElementById('line' + i).classList.toggle('done', i < n);
    }

    // ── Payment ──────────────────────────────────────────────
    function switchTab(tab, btn) {
        document.querySelectorAll('.pay-tab').forEach(t => t.classList.remove('active'));
        document.querySelectorAll('.pay-panel').forEach(p => p.classList.remove('active'));
        btn.classList.add('active');
        document.getElementById('panel-' + tab).classList.add('active');
    }

    function formatCard(el) {
        let v = el.value.replace(/\D/g, '').substring(0, 16);
        el.value = v.replace(/(.{4})/g, '$1  ').trim();
    }
    function formatExp(el) {
        let v = el.value.replace(/\D/g, '').substring(0, 4);
        if (v.length >= 2)
            v = v.substring(0, 2) + ' / ' + v.substring(2);
        el.value = v;
    }

    function processPayment() {
        const tab = document.querySelector('.pay-tab.active').textContent.trim();
        if (tab.includes('Card')) {
            const num = document.getElementById('cardNum').value.replace(/\s/g, '');
            if (num.length < 16 || !document.getElementById('cardExp').value.includes('/') || document.getElementById('cardCvv').value.length < 3) {
                alert('Please fill in all card details correctly.');
                return;
            }
        } else if (tab.includes('UPI')) {
            if (!document.getElementById('upiId').value.includes('@')) {
                alert('Please enter a valid UPI ID.');
                return;
            }
        } else {
            if (!document.getElementById('bankSelect').value) {
                alert('Please select a bank.');
                return;
            }
        }

        const btn = event.currentTarget;
        btn.innerHTML = '<i class="bi bi-arrow-repeat"></i> Processing...';
        btn.disabled = true;

        setTimeout(() => {
            const count = selectedSeats.size;
            const total = count * farePerSeat;
            const seatList = [...selectedSeats].sort((a, b) => a - b).join(', ');
            const dateDisp = new Date(selectedDate + 'T00:00:00').toLocaleDateString('en-IN', {weekday: 'short', year: 'numeric', month: 'short', day: 'numeric'});
            const bookingId = 'BG' + Date.now().toString().slice(-6);

            document.getElementById('confirmId').textContent = bookingId;
            document.getElementById('confirmDate').textContent = dateDisp;
            document.getElementById('confirmSeats').textContent = 'Seats ' + seatList;
            document.getElementById('confirmAmount').textContent = '₹' + total.toLocaleString('en-IN');

            // Fill hidden form and submit to save in DB
            document.getElementById('hSeatCount').value = count;
            document.getElementById('hTravelDate').value = selectedDate;
            document.getElementById('hBookedSeats').value = [...selectedSeats].sort((a, b) => a - b).join(',');
            document.getElementById('bookingForm').submit();

        }, 1800);
    }

    buildSeats();
        </script>
    </body>
</html>