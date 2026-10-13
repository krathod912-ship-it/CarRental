
<%@ Page Language="C#" AutoEventWireup="true" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Booking Confirmation - GujaratDrive</title>
    <link href="Content/CarRental.css" rel="stylesheet" />
</head>
<body>
<form id="confirmationForm" runat="server">

    <main class="confirmation-page">

        <header class="confirmation-topbar">
            <a href="Cars.aspx" class="confirmation-brand">GujaratDrive</a>
            <a href="Cars.aspx" class="confirmation-home-link">Back to Cars</a>
        </header>

        <section class="confirmation-card">

            <div class="confirmation-success-icon">✓</div>

            <h1>Booking Confirmation</h1>

            <p class="confirmation-subtitle" id="confirmationMessage">
                Your demo booking details are ready.
            </p>

            <div class="confirmation-reference">
                <span>BOOKING REFERENCE</span>
                <strong id="bookingReference">GD-DEMO</strong>
                <small>Keep this reference for your project demonstration.</small>
            </div>

            <div class="confirmation-status">
                <span class="status-dot"></span>
                <span id="bookingStatus">Demo confirmation</span>
            </div>

            <div class="confirmation-car">
                <img id="confirmationCarImage"
                     src="images/creta.png"
                     alt="Selected rental car" />

                <div class="confirmation-car-info">
                    <h2 id="confirmationCarName">Hyundai Creta</h2>
                    <div class="confirmation-tags">
                        <span id="confirmationTransmission">Automatic</span>
                        <span id="confirmationFuel">Diesel</span>
                        <span id="confirmationSeats">5 Seats</span>
                    </div>
                    <p>GujaratDrive rental vehicle</p>
                </div>
            </div>

            <h2 class="confirmation-section-title">Trip Details</h2>

            <div class="confirmation-details-grid">

                <div class="confirmation-detail">
                    <span>Trip Type</span>
                    <strong id="confirmationTripType">Round Trip</strong>
                </div>

                <div class="confirmation-detail">
                    <span>Rental Duration</span>
                    <strong id="confirmationDays">3 days</strong>
                </div>

                <div class="confirmation-detail">
                    <span>Pick-up Date & Time</span>
                    <strong id="confirmationPickupDate">—</strong>
                </div>

                <div class="confirmation-detail">
                    <span>Drop-off Date & Time</span>
                    <strong id="confirmationDropoffDate">—</strong>
                </div>

                <div class="confirmation-detail">
                    <span>Pick-up Location</span>
                    <strong id="confirmationPickupLocation">—</strong>
                </div>

                <div class="confirmation-detail">
                    <span>Drop-off Location</span>
                    <strong id="confirmationDropoffLocation">—</strong>
                </div>

                <div class="confirmation-detail">
                    <span>Payment Method</span>
                    <strong id="confirmationPaymentMethod">—</strong>
                </div>

            </div>

            <div class="confirmation-total">
                <div>
                    <span>Rental Total</span>
                    <small id="confirmationPriceBreakdown">3 days × ₹2,500/day</small>
                </div>

                <strong id="confirmationTotal">₹7,500</strong>
            </div>

            <div class="confirmation-notice">
                <strong>Important</strong>
                <p>
                    This is a college-project demonstration. No payment was
                    processed, and this booking has not been saved to a database.
                    Contact details and branch address can be added when the
                    booking system is connected to the database.
                </p>
            </div>

            <div class="confirmation-actions">
                <button type="button" class="confirmation-primary"
                        onclick="window.location.href='Cars.aspx'">
                    Browse More Cars
                </button>

                <button type="button" class="confirmation-secondary"
                        onclick="window.print()">
                    Print Confirmation
                </button>
            </div>

        </section>

        <p class="confirmation-footer">
            Thank you for choosing GujaratDrive.
        </p>

    </main>

</form>

<script>
    (function () {
        var params = new URLSearchParams(window.location.search);

        function getValue(key, fallback) {
            return params.get(key) || fallback;
        }

        function setText(id, value) {
            document.getElementById(id).textContent = value;
        }

        function formatRupees(amount) {
            return '₹' + amount.toLocaleString('en-IN');
        }

        function formatDate(value) {
            var date = new Date(value);

            if (isNaN(date.getTime())) {
                return value || 'Not provided';
            }

            return date.toLocaleString('en-IN', {
                day: '2-digit',
                month: 'short',
                year: 'numeric',
                hour: '2-digit',
                minute: '2-digit',
                hour12: true
            });
        }

        var car = getValue('car', 'Hyundai Creta');
        var rate = Math.max(0, Number(getValue('rate', '2500')) || 0);
        var pickupDate = getValue('pickupDate', '');
        var dropoffDate = getValue('dropoffDate', '');
        var tripType = getValue('tripType', 'Round Trip');
        var paymentMethod = getValue('paymentMethod', 'Pay at Branch');

        var days = Math.max(1, Number(getValue('days', '1')) || 1);
        var total = Math.max(0, Number(getValue('total', String(rate * days))) || 0);

        setText('confirmationCarName', car);
        setText('confirmationTripType', tripType);
        setText('confirmationDays', days + (days === 1 ? ' day' : ' days'));

        setText('confirmationPickupDate',
            pickupDate ? formatDate(pickupDate) : 'Not provided');

        setText('confirmationDropoffDate',
            dropoffDate ? formatDate(dropoffDate) : 'Not provided');

        setText('confirmationPickupLocation',
            getValue('pickup', 'Not selected'));

        setText('confirmationDropoffLocation',
            getValue('dropoff', 'Not selected'));

        setText('confirmationPaymentMethod', paymentMethod);
        setText('confirmationTotal', formatRupees(total));

        setText(
            'confirmationPriceBreakdown',
            days + (days === 1 ? ' day' : ' days') +
            ' × ' + formatRupees(rate) + '/day'
        );

        setText('confirmationTransmission',
            getValue('transmission', 'Automatic'));

        setText('confirmationFuel', getValue('fuel', 'Diesel'));
        setText('confirmationSeats', getValue('seats', '5 Seats'));

        var image = getValue('image', 'images/creta.png');
        document.getElementById('confirmationCarImage').src = image;

        var reference = getValue('reference', 'GD-DEMO');
        setText('bookingReference', reference);

        if (paymentMethod === 'Pay at Branch') {
            setText('bookingStatus', 'Payment due at branch');
            setText(
                'confirmationMessage',
                'Your demo booking details are ready. Payment is due at the branch.'
            );
        } else {
            setText('bookingStatus', 'Demo payment selection recorded');
            setText(
                'confirmationMessage',
                'Your demo booking details are ready. No payment has been processed.'
            );
        }
    })();
</script>

</body>
</html>