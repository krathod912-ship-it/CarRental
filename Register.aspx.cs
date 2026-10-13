
using System;

namespace CarRental
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCreateAccount_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "Registration form is ready. Account creation is not connected yet.";
        }
    }
}