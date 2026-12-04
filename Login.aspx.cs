using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace EstateX
{
    public partial class Login : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["EstateXDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Page.Validate("vgLogin");
            if (!Page.IsValid) return;

            string email = txtEmail.Text.Trim();
            string pass = txtPassword.Text.Trim();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                if (ddlRole.SelectedValue == "Admin")
                {
                    string sql = "SELECT AdminId, FullName FROM Admins WHERE Email = @Email AND PasswordHash = @Pass";
                    SqlCommand cmd = new SqlCommand(sql, con);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Pass", pass);
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        Session.Remove("UserId");
                        Session.Remove("UserName");
                        Session["AdminId"] = dr["AdminId"].ToString();
                        Session["AdminName"] = dr["FullName"].ToString();
                        Response.Redirect("~/AdminDashboard.aspx");
                    }
                    else
                    {
                        litLoginError.Text = "<div style='background:#fef2f2; border:1px solid #fecaca; color:#991b1b; padding:10px; border-radius:6px; font-size:12.5px; margin-bottom:14px;'>Invalid Admin email or password.</div>";
                    }
                }
                else
                {
                    string sql = "SELECT UserId, FullName, Status FROM Users WHERE Email = @Email AND PasswordHash = @Pass";
                    SqlCommand cmd = new SqlCommand(sql, con);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Pass", pass);
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        if (dr["Status"].ToString() == "Blocked")
                        {
                            litLoginError.Text = "<div style='background:#fef2f2; border:1px solid #fecaca; color:#991b1b; padding:10px; border-radius:6px; font-size:12.5px; margin-bottom:14px;'>Your account is blocked. Contact support.</div>";
                            return;
                        }
                        Session.Remove("AdminId");
                        Session.Remove("AdminName");
                        Session["UserId"] = dr["UserId"].ToString();
                        Session["UserName"] = dr["FullName"].ToString();
                        Response.Redirect("~/Default.aspx");
                    }
                    else
                    {
                        litLoginError.Text = "<div style='background:#fef2f2; border:1px solid #fecaca; color:#991b1b; padding:10px; border-radius:6px; font-size:12.5px; margin-bottom:14px;'>Invalid Client email or password.</div>";
                    }
                }
            }
        }
    }
}
