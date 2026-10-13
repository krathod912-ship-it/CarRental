
using System;

namespace CarRental
{
    public partial class BranchReturns : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnReturn1_Click(object sender, EventArgs e)
        {
            lblReturnMessage.Text =
                "Demo: Neha Shah's car return has been marked for processing.";
        }

        protected void btnReturn2_Click(object sender, EventArgs e)
        {
            lblReturnMessage.Text =
                "Demo: Inspect Karan Patel's car for damage, fuel and documents.";
        }

        protected void btnReturn3_Click(object sender, EventArgs e)
        {
            lblReturnMessage.Text =
                "Demo: Mehul Desai's car return has been marked for processing.";
        }
    }
}