<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CarRental._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Main Hero Section -->
    <section class="hero-section">

        <div class="hero-overlay">
            <div class="hero-content">

                <h1>Explore Gujarat with Confidence</h1>

                <p>
                    Premium car rentals with seamless booking, zero hidden fees,
                    and unmatched reliability across the state.
                </p>

            </div>
        </div>

        <!-- Car Search Form -->
        <div class="search-container">

            <div class="search-field">
                <label for="city">City</label>
                <select id="city" name="city">
                    <option value="Ahmedabad">Ahmedabad</option>
                    <option value="Rajkot">Rajkot</option>
                    <option value="Surat">Surat</option>
                    <option value="Vadodara">Vadodara</option>
                    <option value="Gandhinagar">Gandhinagar</option>
                </select>
            </div>

            <div class="search-field">
                <label for="pickupDate">Pickup Date &amp; Time</label>
                <input type="datetime-local" id="pickupDate" name="pickupDate" />
            </div>

            <div class="search-field">
                <label for="returnDate">Return Date &amp; Time</label>
                <input type="datetime-local" id="returnDate" name="returnDate" />
            </div>

            <div class="search-button-field">
                <button type="button" class="search-cars-btn"
                    onclick="searchCars()">
                    Search Cars
                </button>
            </div>

        </div>

    </section>

    <!-- Space for future homepage sections -->
    <section class="home-extra">
    </section>

    <script>
        function searchCars() {
            var city = document.getElementById("city").value;
            var pickup = document.getElementById("pickupDate").value;
            var returnDate = document.getElementById("returnDate").value;

            if (!pickup || !returnDate) {
                alert("Please select your pickup and return date and time.");
                return;
            }

            if (new Date(returnDate) <= new Date(pickup)) {
                alert("Return date and time must be after pickup.");
                return;
            }

            var url = "Cars.aspx?city=" + encodeURIComponent(city)
                + "&pickup=" + encodeURIComponent(pickup)
                + "&return=" + encodeURIComponent(returnDate);

            window.location.href = url;
        }
    </script>

</asp:Content>