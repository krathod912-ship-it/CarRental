
<%@ Page Title="Locations - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Locations.aspx.cs" Inherits="CarRental.Locations" %>

<asp:Content ID="LocationsContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Leaflet map styles -->
    <link rel="stylesheet"
          href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />

    <section class="locations-page">

        <div class="locations-heading">
            <div>
                <h1>Find a Pickup Location</h1>
                <p>Explore our pickup points across Gujarat.</p>
            </div>
        </div>

        <div class="locations-layout">

            <div class="locations-sidebar">
                <h2>Pickup Locations</h2>
                <p>Select a marker on the map to view a location.</p>

                <div class="location-item">
                    <h3>Ahmedabad Airport</h3>
                    <p>Sardar Vallabhbhai Patel International Airport</p>
                    <button type="button"
                            onclick="showLocation(23.077, 72.634, 'Ahmedabad Airport')">
                        View on Map
                    </button>
                </div>

                <div class="location-item">
                    <h3>Vadodara</h3>
                    <p>Vadodara City</p>
                    <button type="button"
                            onclick="showLocation(22.307, 73.181, 'Vadodara')">
                        View on Map
                    </button>
                </div>

                <div class="location-item">
                    <h3>Surat</h3>
                    <p>Surat City</p>
                    <button type="button"
                            onclick="showLocation(21.170, 72.831, 'Surat')">
                        View on Map
                    </button>
                </div>

                <div class="location-item">
                    <h3>Rajkot</h3>
                    <p>Rajkot City</p>
                    <button type="button"
                            onclick="showLocation(22.303, 70.802, 'Rajkot')">
                        View on Map
                    </button>
                </div>

                
<div class="location-item">
    <h3>Gandhinagar</h3>
    <p>Gandhinagar City</p>
    <button type="button"
            onclick="showLocation(23.215, 72.636, 'Gandhinagar')">
        View on Map
    </button>
</div>

<div class="location-item">
    <h3>Bhavnagar</h3>
    <p>Bhavnagar City</p>
    <button type="button"
            onclick="showLocation(21.764, 72.151, 'Bhavnagar')">
        View on Map
    </button>
</div>

<div class="location-item">
    <h3>Jamnagar</h3>
    <p>Jamnagar City</p>
    <button type="button"
            onclick="showLocation(22.470, 70.057, 'Jamnagar')">
        View on Map
    </button>
</div>

<div class="location-item">
    <h3>Bhuj</h3>
    <p>Bhuj City</p>
    <button type="button"
            onclick="showLocation(23.242, 69.666, 'Bhuj')">
        View on Map
    </button>
</div>
            </div>

            <div id="gujaratMap"></div>

        </div>

    </section>

    <!-- Leaflet JavaScript -->
    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

    <script>
        var map = L.map('gujaratMap').setView([22.5, 72.2], 7);

        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            attribution: '&copy; OpenStreetMap contributors',
            maxZoom: 19
        }).addTo(map);

        var locations = [
            {
                name: 'Ahmedabad Airport',
                lat: 23.077,
                lng: 72.634
            },
            {
                name: 'Vadodara',
                lat: 22.307,
                lng: 73.181
            },
            {
                name: 'Surat',
                lat: 21.170,
                lng: 72.831
            },
            {
                name: 'Rajkot',
                lat: 22.303,
                lng: 70.802
            },

            {
                name: 'Gandhinagar',
                lat: 23.215,
                lng: 72.636
            },
            {
                name: 'Bhavnagar',
                lat: 21.764,
                lng: 72.151
            },
            {
                name: 'Jamnagar',
                lat: 22.470,
                lng: 70.057
            },
            {
                name: 'Bhuj',
                lat: 23.242,
                lng: 69.666
            }
        ];

        locations.forEach(function (location) {
            L.marker([location.lat, location.lng])
                .addTo(map)
                .bindPopup('<strong>' + location.name + '</strong>');
        });

        function showLocation(lat, lng, name) {
            map.setView([lat, lng], 13);

            L.popup()
                .setLatLng([lat, lng])
                .setContent('<strong>' + name + '</strong>')
                .openOn(map);
        }
    </script>

</asp:Content>