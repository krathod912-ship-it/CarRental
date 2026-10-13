
using System;

namespace CarRental
{
    public partial class AdminCars : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnAddCar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            decimal price;

            if (!decimal.TryParse(txtPrice.Text, out price) || price <= 0)
            {
                lblCarMessage.Text = "Enter a valid price greater than zero.";
                lblCarMessage.ForeColor = System.Drawing.Color.Firebrick;
                return;
            }

            lblCarMessage.Text =
                "Demo validation successful for " + Server.HtmlEncode(txtCarName.Text.Trim()) +
                ". Database saving will be connected later.";
            lblCarMessage.ForeColor = System.Drawing.Color.DarkGreen;
        }
    }
}