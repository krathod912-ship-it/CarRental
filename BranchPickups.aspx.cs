
using System;

namespace CarRental
{
    public partial class BranchPickups : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnPickup1_Click(object sender, EventArgs e)
        {
            lblPickupMessage.Text =
                "Demo: Rahul Sharma's pickup is being processed.";
        }

        protected void btnPickup2_Click(object sender, EventArgs e)
        {
            lblPickupMessage.Text =
                "Demo: Please prepare Priya Patel's car.";
        }

        protected void btnPickup3_Click(object sender, EventArgs e)
        {
            lblPickupMessage.Text =
                "Demo: Please prepare Amit Desai's car.";
        }
    }
}