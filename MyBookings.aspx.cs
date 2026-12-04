using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EstateX
{
    public partial class MyBookings : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["EstateXDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }
            if (!IsPostBack)
            {
                BindMyVisits();
            }
        }

        private void BindMyVisits()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string sql = @"SELECT v.VisitId, v.PropertyId, p.Title, p.Location, v.VisitDateTime, v.Status, v.AssignedAgent
                               FROM VisitRequests v
                               INNER JOIN Properties p ON v.PropertyId = p.PropertyId
                               WHERE v.UserId = @UserId
                               ORDER BY v.VisitDateTime DESC";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@UserId", Convert.ToInt32(Session["UserId"]));
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                phEmptyMyVisits.Visible = (dt.Rows.Count == 0);
                rptMyVisits.DataSource = dt;
                rptMyVisits.DataBind();
            }
        }

        protected void rptMyVisits_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "CancelBooking")
            {
                int visitId = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM VisitRequests WHERE VisitId = @Id AND UserId = @UserId AND Status = 'Pending'", con);
                    cmd.Parameters.AddWithValue("@Id", visitId);
                    cmd.Parameters.AddWithValue("@UserId", Convert.ToInt32(Session["UserId"]));
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                litAlert.Text = "<div style='background:#ecfdf5; border:1px solid #a7f3d0; color:#065f46; padding:12px 16px; border-radius:8px; font-size:13px; font-weight:600; margin-bottom:16px;'>Visit booking #" + visitId + " cancelled.</div>";
                BindMyVisits();
            }
        }
    }
}
