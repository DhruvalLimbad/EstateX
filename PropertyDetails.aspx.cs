using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace EstateX
{
    public partial class PropertyDetails : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["EstateXDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            int propId;
            if (!int.TryParse(Request.QueryString["id"], out propId))
            {
                Response.Redirect("~/PropertyList.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadPropertyDetails(propId);
            }
            else
            {
                ConfigureBookingVisibility(ViewState["PropStatus"] as string);
            }
        }

        private void LoadPropertyDetails(int propId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string sql = @"SELECT p.Title, c.CategoryName, p.Price, p.Location, p.ImageUrl, p.ListingType, p.Status
                               FROM Properties p
                               INNER JOIN Categories c ON p.CategoryId = c.CategoryId
                               WHERE p.PropertyId = @Id";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@Id", propId);
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    string status = dr["Status"].ToString();
                    ViewState["PropStatus"] = status;

                    litTitle.Text = Server.HtmlEncode(dr["Title"].ToString());
                    litCategory.Text = Server.HtmlEncode(dr["CategoryName"].ToString());
                    litListingType.Text = Server.HtmlEncode(dr["ListingType"].ToString());
                    litLocation.Text = Server.HtmlEncode(dr["Location"].ToString());
                    litPrice.Text = Convert.ToDecimal(dr["Price"]).ToString("N0");

                    string img = dr["ImageUrl"] as string;
                    imgProperty.ImageUrl = string.IsNullOrEmpty(img) ? "https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800" : img;

                    ConfigureBookingVisibility(status);
                }
                else
                {
                    Response.Redirect("~/PropertyList.aspx");
                }
            }
        }

        private void ConfigureBookingVisibility(string status)
        {
            if (status != "Published")
            {
                phUnavailableNotice.Visible = true;
                phLoginPrompt.Visible = false;
                phBookingForm.Visible = false;
            }
            else if (Session["UserId"] == null)
            {
                phUnavailableNotice.Visible = false;
                phLoginPrompt.Visible = true;
                phBookingForm.Visible = false;
            }
            else
            {
                phUnavailableNotice.Visible = false;
                phLoginPrompt.Visible = false;
                phBookingForm.Visible = true;
            }
        }

        protected void btnBookVisit_Click(object sender, EventArgs e)
        {
            Page.Validate("vgBookVisit");
            if (!Page.IsValid || Session["UserId"] == null) return;

            int propId;
            if (!int.TryParse(Request.QueryString["id"], out propId)) return;

            DateTime visitDt;
            if (!DateTime.TryParse(txtVisitDateTime.Text.Trim(), out visitDt))
            {
                litBookingMsg.Text = "<div style='background:#fef2f2; border:1px solid #fecaca; color:#991b1b; padding:10px; border-radius:6px; font-size:13px; margin-bottom:14px;'>Please enter a valid date and time.</div>";
                return;
            }

            if (visitDt <= DateTime.Now)
            {
                litBookingMsg.Text = "<div style='background:#fef2f2; border:1px solid #fecaca; color:#991b1b; padding:10px; border-radius:6px; font-size:13px; margin-bottom:14px;'>Please select a future date and time for your visit.</div>";
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string sql = @"INSERT INTO VisitRequests (UserId, PropertyId, VisitDateTime, Status, Notes)
                               VALUES (@UserId, @PropId, @VisitDt, 'Pending', @Notes)";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@UserId", userId);
                cmd.Parameters.AddWithValue("@PropId", propId);
                cmd.Parameters.AddWithValue("@VisitDt", visitDt);
                cmd.Parameters.AddWithValue("@Notes", txtNotes.Text.Trim());
                con.Open();
                cmd.ExecuteNonQuery();
            }

            txtVisitDateTime.Text = "";
            txtNotes.Text = "";
            litBookingMsg.Text = "<div style='background:#ecfdf5; border:1px solid #a7f3d0; color:#065f46; padding:10px; border-radius:6px; font-size:13px; font-weight:600; margin-bottom:14px;'>Visit request submitted! Track it anytime in <a href='MyBookings.aspx' style='color:#0052cc;'>My Visits</a>.</div>";
        }
    }
}
