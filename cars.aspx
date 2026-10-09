<%@ Page Title="Search Cars" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Cars.aspx.cs" Inherits="CarRental.cars" %>

<asp:Content ID="CarsContent" ContentPlaceHolderID="MainContent" runat="server">

    <main class="cars-page">

        <!-- Page Heading -->
        <section class="cars-heading">
            <div>
                <h1>Find Your Perfect Ride</h1>
                <p>Explore our fleet of premium and economy vehicles across Gujarat.</p>
            </div>

            <div class="sort-control">
                <label for="sortCars">Sort by:</label>
                <select id="sortCars">
                    <option value="popularity">Popularity</option>
                    <option value="price-low">Price: Low to High</option>
                    <option value="price-high">Price: High to Low</option>
                    <option value="name">Car Name</option>
                </select>
            </div>
        </section>

        <div class="cars-layout">

            <!-- Filters Sidebar -->
            <aside class="filter-panel">

                <div class="filter-heading">
                    <h2>Filters</h2>
                    <button type="button" id="clearFilters">Clear All</button>
                </div>

                <div class="filter-group">
                    <label for="filterCity">City</label>
                    <select id="filterCity">
                        <option value="Ahmedabad">Ahmedabad</option>
                        <option value="Rajkot">Rajkot</option>
                        <option value="Surat">Surat</option>
                        <option value="Vadodara">Vadodara</option>
                        <option value="Gandhinagar">Gandhinagar</option>
                    </select>
                </div>

                <div class="filter-group">
                    <h3>Category</h3>

                    <label class="check-option">
                        <input type="checkbox" class="category-filter"
                               value="Economy" checked />
                        Hatchback / Economy
                    </label>

                    <label class="check-option">
                        <input type="checkbox" class="category-filter"
                               value="SUV" checked />
                        SUV
                    </label>

                    <label class="check-option">
                        <input type="checkbox" class="category-filter"
                               value="Sedan" />
                        Sedan
                    </label>

                    <label class="check-option">
                        <input type="checkbox" class="category-filter"
                               value="7-Seater" />
                        7-Seater
                    </label>

                    <label class="check-option">
                        <input type="checkbox" class="category-filter"
                               value="Luxury" />
                        Luxury
                    </label>
                </div>

                <div class="filter-group">
                    <h3>Transmission</h3>

                    <div class="choice-row">
                        <label>
                            <input type="checkbox" class="transmission-filter"
                                   value="Auto" />
                            Auto
                        </label>

                        <label>
                            <input type="checkbox" class="transmission-filter"
                                   value="Manual" />
                            Manual
                        </label>
                    </div>
                </div>

                <div class="filter-group">
                    <h3>Fuel Type</h3>

                    <div class="fuel-options">
                        <label>
                            <input type="checkbox" class="fuel-filter"
                                   value="Petrol" />
                            Petrol
                        </label>

                        <label>
                            <input type="checkbox" class="fuel-filter"
                                   value="Diesel" />
                            Diesel
                        </label>

                        <label>
                            <input type="checkbox" class="fuel-filter"
                                   value="CNG" />
                            CNG
                        </label>
                    </div>
                </div>

            </aside>

            <!-- Car Listings -->
            <section class="car-results">

                <div class="results-summary">
                    <span id="resultsCount">4 cars found</span>
                </div>

                <div class="car-grid" id="carGrid">

                    <!-- Car 1 -->
                    <article class="car-card"
                             data-name="Maruti Swift"
                             data-category="Economy"
                             data-transmission="Manual"
                             data-fuel="Petrol"
                             data-price="1200"
                             data-popularity="1">

                        <div class="car-image-wrap">
                            <img src="images/swift.png"
                                 alt="Maruti Swift car" />
                            <span class="car-tag">Economy</span>
                        </div>

                        <div class="car-details">
                            <div class="car-title-row">
                                <h2>Maruti Swift</h2>
                                <span class="car-rating">★ 4.8</span>
                            </div>

                            <p class="car-year">2023 Model</p>

                            <div class="car-specs">
                                <span>♙ 5 Seats</span>
                                <span>⚙ Manual</span>
                                <span>⛽ Petrol</span>
                            </div>

                            <div class="car-card-bottom">
                                <div class="car-price">
                                    ₹1,200 <span>/day</span>
                                </div>
                                <button type="button" class="rent-btn"
                                        onclick="rentCar('Maruti Swift')">
                                    Rent Now
                                </button>
                            </div>
                        </div>
                    </article>

                    <!-- Car 2 -->
                    <article class="car-card"
                             data-name="Hyundai Creta"
                             data-category="SUV"
                             data-transmission="Auto"
                             data-fuel="Diesel"
                             data-price="2500"
                             data-popularity="2">

                        <div class="car-image-wrap">
                            <img src="images/creta.png"
                                 alt="Hyundai Creta car" />
                            <span class="car-tag">SUV</span>
                        </div>

                        <div class="car-details">
                            <div class="car-title-row">
                                <h2>Hyundai Creta</h2>
                                <span class="car-rating">★ 4.9</span>
                            </div>

                            <p class="car-year">2024 Model</p>

                            <div class="car-specs">
                                <span>♙ 5 Seats</span>
                                <span>⚙ Auto</span>
                                <span>⛽ Diesel</span>
                            </div>

                            <div class="car-card-bottom">
                                <div class="car-price">
                                    ₹2,500 <span>/day</span>
                                </div>
                                <button type="button" class="rent-btn"
                                        onclick="rentCar('Hyundai Creta')">
                                    Rent Now
                                </button>
                            </div>
                        </div>
                    </article>

                    <!-- Car 3 -->
                    <article class="car-card"
                             data-name="Toyota Innova"
                             data-category="7-Seater"
                             data-transmission="Manual"
                             data-fuel="Diesel"
                             data-price="3500"
                             data-popularity="3">

                        <div class="car-image-wrap">
                            <img src="images/innova.png"
                                 alt="Toyota Innova car" />
                            <span class="car-tag">7-Seater</span>
                        </div>

                        <div class="car-details">
                            <div class="car-title-row">
                                <h2>Toyota Innova</h2>
                                <span class="car-rating">★ 5.0</span>
                            </div>

                            <p class="car-year">2023 Model</p>

                            <div class="car-specs">
                                <span>♙ 7 Seats</span>
                                <span>⚙ Manual</span>
                                <span>⛽ Diesel</span>
                            </div>

                            <div class="car-card-bottom">
                                <div class="car-price">
                                    ₹3,500 <span>/day</span>
                                </div>
                                <button type="button" class="rent-btn"
                                        onclick="rentCar('Toyota Innova')">
                                    Rent Now
                                </button>
                            </div>
                        </div>
                    </article>

                    <!-- Car 4 -->
                    <article class="car-card"
                             data-name="Toyota Fortuner"
                             data-category="Luxury"
                             data-transmission="Auto"
                             data-fuel="Diesel"
                             data-price="6000"
                             data-popularity="4">

                        <div class="car-image-wrap">
                            <img src="images/fortuner.png"
                                 alt="Toyota Fortuner car" />
                            <span class="car-tag luxury-tag">Luxury</span>
                        </div>

                        <div class="car-details">
                            <div class="car-title-row">
                                <h2>Toyota Fortuner</h2>
                                <span class="car-rating">★ 4.9</span>
                            </div>

                            <p class="car-year">2024 Model</p>

                            <div class="car-specs">
                                <span>♙ 7 Seats</span>
                                <span>⚙ Auto</span>
                                <span>⛽ Diesel</span>
                            </div>

                            <div class="car-card-bottom">
                                <div class="car-price">
                                    ₹6,000 <span>/day</span>
                                </div>
                                <button type="button" class="rent-btn"
                                        onclick="rentCar('Toyota Fortuner')">
                                    Rent Now
                                </button>
                            </div>
                        </div>
                    </article>

                </div>

                <p id="noCarsMessage" class="no-cars-message" hidden>
                    No cars match your selected filters. Try changing your filters.
                </p>

            </section>
        </div>
    </main>

    <script>
        const carGrid = document.getElementById("carGrid");
        const carCards = Array.from(carGrid.querySelectorAll(".car-card"));

        function updateCars() {
            const categories = Array.from(
                document.querySelectorAll(".category-filter:checked")
            ).map(input => input.value);

            const transmissions = Array.from(
                document.querySelectorAll(".transmission-filter:checked")
            ).map(input => input.value);

            const fuels = Array.from(
                document.querySelectorAll(".fuel-filter:checked")
            ).map(input => input.value);

            let visibleCount = 0;

            carCards.forEach(card => {
                const categoryMatch =
                    categories.length === 0 ||
                    categories.includes(card.dataset.category);

                const transmissionMatch =
                    transmissions.length === 0 ||
                    transmissions.includes(card.dataset.transmission);

                const fuelMatch =
                    fuels.length === 0 ||
                    fuels.includes(card.dataset.fuel);

                const matches =
                    categoryMatch && transmissionMatch && fuelMatch;

                card.hidden = !matches;

                if (matches) visibleCount++;
            });

            document.getElementById("resultsCount").textContent =
                visibleCount + (visibleCount === 1 ? " car found" : " cars found");

            document.getElementById("noCarsMessage").hidden =
                visibleCount !== 0;
        }

        document.querySelectorAll(
            ".category-filter, .transmission-filter, .fuel-filter"
        ).forEach(input => {
            input.addEventListener("change", updateCars);
        });

        document.getElementById("sortCars").addEventListener("change", function () {
            const sortValue = this.value;

            const sortedCards = [...carCards].sort((a, b) => {
                if (sortValue === "price-low") {
                    return Number(a.dataset.price) - Number(b.dataset.price);
                }

                if (sortValue === "price-high") {
                    return Number(b.dataset.price) - Number(a.dataset.price);
                }

                if (sortValue === "name") {
                    return a.dataset.name.localeCompare(b.dataset.name);
                }

                return Number(a.dataset.popularity) - Number(b.dataset.popularity);
            });

            sortedCards.forEach(card => carGrid.appendChild(card));
        });

        document.getElementById("clearFilters").addEventListener("click", function () {
            document.querySelectorAll(
                ".category-filter, .transmission-filter, .fuel-filter"
            ).forEach(input => input.checked = false);

            updateCars();
        });

        function rentCar(carName) {
            alert("You selected " + carName + ". We will connect the booking page next.");
        }

        // Read the city and dates passed from the homepage, if present.
        const params = new URLSearchParams(window.location.search);
        const selectedCity = params.get("city");

        if (selectedCity) {
            const citySelect = document.getElementById("filterCity");

            if ([...citySelect.options].some(option => option.value === selectedCity)) {
                citySelect.value = selectedCity;
            }
        }
    </script>

</asp:Content>