
using System;
using System.Web;

namespace CarRental
{
    public partial class CarDetails : System.Web.UI.Page
    {
        private const int DailyPrice = 2500;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Never allow a pickup date in the past.
            txtPickupDate.Attributes["min"] =
                DateTime.Today.ToString("yyyy-MM-dd");

            // Enable return validators only for round trips.
            rfvReturnDate.Enabled = rdoRoundTrip.Checked;
            rfvReturnTime.Enabled = rdoRoundTrip.Checked;

            SetReturnDateMinimum();
        }

        private void SetReturnDateMinimum()
        {
            DateTime pickupDate;

            DateTime minimumReturnDate = DateTime.Today.AddDays(1);

            if (DateTime.TryParse(txtPickupDate.Text, out pickupDate))
            {
                if (pickupDate.Date > DateTime.Today)
                {
                    minimumReturnDate = pickupDate.Date;
                }
            }

            txtReturnDate.Attributes["min"] =
                minimumReturnDate.ToString("yyyy-MM-dd");
        }

        protected void btnBookNow_Click(object sender, EventArgs e)
        {
            lblBookingMessage.Text = "";

            // ASP.NET RequiredFieldValidators run before this handler.
            if (!Page.IsValid)
            {
                return;
            }

            DateTime pickupDate;
            DateTime pickupDateTime;

            if (!DateTime.TryParse(txtPickupDate.Text, out pickupDate) ||
                !DateTime.TryParse(
                    txtPickupDate.Text + " " + txtPickupTime.Text,
                    out pickupDateTime))
            {
                ShowError("Please select a valid pickup date and time.");
                return;
            }

            if (pickupDate.Date < DateTime.Today)
            {
                ShowError("Pickup date cannot be in the past.");
                return;
            }

            if (pickupDateTime < DateTime.Now)
            {
                ShowError("Pickup date and time cannot be in the past.");
                return;
            }

            if (rdoOneWay.Checked &&
                ddlPickup.SelectedValue == ddlDropoff.SelectedValue)
            {
                ShowError(
                    "For a one-way trip, choose a different drop-off location.");
                return;
            }

            DateTime endDateTime;

            if (rdoRoundTrip.Checked)
            {
                DateTime returnDate;

                if (!DateTime.TryParse(txtReturnDate.Text, out returnDate) ||
                    !DateTime.TryParse(
                        txtReturnDate.Text + " " + txtReturnTime.Text,
                        out endDateTime))
                {
                    ShowError("Please select a valid return date and time.");
                    return;
                }

                // If pickup is today, return must be tomorrow or later.
                if (pickupDate.Date == DateTime.Today &&
                    returnDate.Date <= DateTime.Today)
                {
                    ShowError(
                        "When pickup is today, return must be tomorrow or later.");
                    return;
                }

                // For future pickups, same-day return is allowed only
                // when the return time is later than the pickup time.
                if (returnDate.Date < pickupDate.Date ||
                    endDateTime <= pickupDateTime)
                {
                    ShowError(
                        "Return date and time must be after pickup.");
                    return;
                }
            }
            else
            {
                // Temporary one-day estimate for one-way bookings.
                endDateTime = pickupDateTime.AddDays(1);
            }

            int days = Math.Max(
                1,
                (int)Math.Ceiling(
                    (endDateTime - pickupDateTime).TotalDays));

            int total = days * DailyPrice;

            string pickupValue =
                pickupDateTime.ToString("yyyy-MM-dd'T'HH:mm");

            string dropoffValue =
                endDateTime.ToString("yyyy-MM-dd'T'HH:mm");

            string tripType =
                rdoOneWay.Checked ? "One Way" : "Round Trip";

            string url = "Payment.aspx" +
                "?car=" + HttpUtility.UrlEncode("Hyundai Creta") +
                "&rate=" + DailyPrice +
                "&pickup=" + HttpUtility.UrlEncode(ddlPickup.SelectedValue) +
                "&dropoff=" + HttpUtility.UrlEncode(ddlDropoff.SelectedValue) +
                "&pickupDate=" + HttpUtility.UrlEncode(pickupValue) +
                "&dropoffDate=" + HttpUtility.UrlEncode(dropoffValue) +
                "&transmission=Automatic" +
                "&fuel=Diesel" +
                "&seats=" + HttpUtility.UrlEncode("5 Seats") +
                "&image=" + HttpUtility.UrlEncode("images/creta.png") +
                "&tripType=" + HttpUtility.UrlEncode(tripType) +
                "&days=" + days +
                "&total=" + total;

            Response.Redirect(url, false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private void ShowError(string message)
        {
            lblBookingMessage.Text = message;
            lblBookingMessage.ForeColor =
                System.Drawing.Color.Firebrick;
        }
    }
}