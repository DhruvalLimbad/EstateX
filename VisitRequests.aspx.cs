using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EstateX
{
    public partial class VisitRequests : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["EstateXDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindVisits();
            }
        }

        private void BindVisits()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string sql = @"SELECT 
                                v.VisitId AS Id,
                                u.FullName AS Customer,
                                p.Title AS Property,
                                v.VisitDateTime AS VisitDate,
                                v.Status,
                                v.AssignedAgent,
                                v.Notes
                               FROM VisitRequests v
                               INNER JOIN Users u ON v.UserId = u.UserId
                               INNER JOIN Properties p ON v.PropertyId = p.PropertyId
                               ORDER BY v.VisitDateTime DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                phEmptyVisits.Visible = (dt.Rows.Count == 0);
                rptVisits.DataSource = dt;
                rptVisits.DataBind();
            }
        }

        protected void rptVisits_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int visitId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "OpenConfirmModal")
            {
                hfApproveVisitId.Value = visitId.ToString();
                litApproveVisitId.Text = visitId.ToString();
                txtAssignedAgent.Text = "";
                pnlApproveModal.Visible = true;
                pnlViewDetails.Visible = false;
            }
            else if (e.CommandName == "RejectVisit")
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("UPDATE VisitRequests SET Status = 'Rejected' WHERE VisitId = @Id", con);
                    cmd.Parameters.AddWithValue("@Id", visitId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                litAlert.Text = "<div class='alert-success'>Visit request #" + visitId + " marked as Rejected.</div>";
                BindVisits();
            }
            else if (e.CommandName == "DeleteVisit")
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM VisitRequests WHERE VisitId = @Id", con);
                    cmd.Parameters.AddWithValue("@Id", visitId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                pnlApproveModal.Visible = false;
                pnlViewDetails.Visible = false;
                litAlert.Text = "<div class='alert-success'>Visit request #" + visitId + " deleted.</div>";
                BindVisits();
            }
            else if (e.CommandName == "ViewVisit")
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string sql = @"SELECT v.VisitId, u.FullName, u.Email, u.Phone, p.Title, p.Location, v.VisitDateTime, v.Status, v.AssignedAgent, v.Notes
                                   FROM VisitRequests v
                                   INNER JOIN Users u ON v.UserId = u.UserId
                                   INNER JOIN Properties p ON v.PropertyId = p.PropertyId
                                   WHERE v.VisitId = @Id";
                    SqlCommand cmd = new SqlCommand(sql, con);
                    cmd.Parameters.AddWithValue("@Id", visitId);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        litVisitDetailBody.Text = string.Format(
                            "<strong>Booking ID:</strong> #{0} &nbsp;|&nbsp; <strong>Status:</strong> {1}<br/>" +
                            "<strong>Client:</strong> {2} ({3}, {4})<br/>" +
                            "<strong>Property:</strong> {5} ({6})<br/>" +
                            "<strong>Scheduled Slot:</strong> {7:dd MMM yyyy, hh:mm tt}<br/>" +
                            "<strong>Assigned Agent:</strong> {8}<br/>" +
                            "<strong>Notes:</strong> {9}",
                            dr["VisitId"], Server.HtmlEncode(dr["Status"].ToString()),
                            Server.HtmlEncode(dr["FullName"].ToString()),
                            Server.HtmlEncode(dr["Email"].ToString()),
                            Server.HtmlEncode(dr["Phone"].ToString()),
                            Server.HtmlEncode(dr["Title"].ToString()),
                            Server.HtmlEncode(dr["Location"].ToString()),
                            Convert.ToDateTime(dr["VisitDateTime"]),
                            string.IsNullOrEmpty(dr["AssignedAgent"] as string) ? "Unassigned" : Server.HtmlEncode(dr["AssignedAgent"].ToString()),
                            string.IsNullOrEmpty(dr["Notes"] as string) ? "None" : Server.HtmlEncode(dr["Notes"].ToString())
                        );
                        pnlViewDetails.Visible = true;
                        pnlApproveModal.Visible = false;
                    }
                }
            }
        }

        protected void btnConfirmApprove_Click(object sender, EventArgs e)
        {
            Page.Validate("vgApproveVisit");
            if (!Page.IsValid) return;

            int visitId = Convert.ToInt32(hfApproveVisitId.Value);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string sql = "UPDATE VisitRequests SET Status = 'Approved', AssignedAgent = @Agent WHERE VisitId = @Id";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@Agent", txtAssignedAgent.Text.Trim());
                cmd.Parameters.AddWithValue("@Id", visitId);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            pnlApproveModal.Visible = false;
            litAlert.Text = "<div class='alert-success'>Visit request #" + visitId + " approved and assigned to " + Server.HtmlEncode(txtAssignedAgent.Text.Trim()) + ".</div>";
            BindVisits();
        }

        protected void btnCancelApprove_Click(object sender, EventArgs e)
        {
            pnlApproveModal.Visible = false;
        }

        protected void btnCloseDetails_Click(object sender, EventArgs e)
        {
            pnlViewDetails.Visible = false;
        }
    }
}
