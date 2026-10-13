
using System;
using System.Web.UI;

namespace CarRental
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSignIn_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                Response.Redirect("UserDashboard.aspx");
            }
        }
    }
}