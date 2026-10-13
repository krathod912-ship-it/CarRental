
using System;

namespace CarRental
{
    public partial class AdminLocations : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnAddBranch_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            lblBranchMessage.Text =
                "Demo validation successful for " +
                Server.HtmlEncode(txtBranchName.Text.Trim()) +
                " in " + Server.HtmlEncode(ddlCity.SelectedValue) +
                ". Database saving will be connected later.";

            lblBranchMessage.ForeColor = System.Drawing.Color.DarkGreen;
        }
    }
}