using System;
using System.Web.UI;

namespace EstateX
{
    public partial class AdminMaster : MasterPage
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["AdminId"] == null)
            {
                Response.Redirect("~/Login.aspx");
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            SetActiveSidebarLink();
            if (Session["AdminName"] != null)
            {
                litAdminName.Text = Server.HtmlEncode(Session["AdminName"].ToString());
            }
        }

        private void SetActiveSidebarLink()
        {
            string path = Request.Url.AbsolutePath.ToLower();
            if (path.EndsWith("admindashboard.aspx")) lnkAdminDash.Attributes["class"] = "sidebar-link active";
            else if (path.EndsWith("manageproperties.aspx")) lnkAdminProps.Attributes["class"] = "sidebar-link active";
            else if (path.EndsWith("categories.aspx")) lnkAdminCats.Attributes["class"] = "sidebar-link active";
            else if (path.EndsWith("visitrequests.aspx")) lnkAdminVisits.Attributes["class"] = "sidebar-link active";
            else if (path.EndsWith("manageusers.aspx")) lnkAdminUsers.Attributes["class"] = "sidebar-link active";
            else if (path.EndsWith("adminprofile.aspx")) lnkAdminProfile.Attributes["class"] = "sidebar-link active";
            else if (path.EndsWith("settings.aspx")) lnkAdminSettings.Attributes["class"] = "sidebar-link active";
        }

        protected void btnAdminLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }
    }
}
