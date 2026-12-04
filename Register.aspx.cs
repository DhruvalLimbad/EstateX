using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace EstateX
{
    public partial class Register : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["EstateXDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            Page.Validate("vgReg");
            if (!Page.IsValid) return;

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string sql = "INSERT INTO Users (FullName, Email, Phone, PasswordHash, Status) VALUES (@Name, @Email, @Phone, @Pass, 'Active')";
                    SqlCommand cmd = new SqlCommand(sql, con);
                    cmd.Parameters.AddWithValue("@Name", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Pass", txtPassword.Text.Trim());
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                Response.Redirect("~/Login.aspx");
            }
            catch (SqlException)
            {
                litRegMsg.Text = "<div style='background:#fef2f2; border:1px solid #fecaca; color:#991b1b; padding:10px; border-radius:6px; font-size:12.5px; margin-bottom:14px;'>This email address is already registered.</div>";
            }
        }
    }
}
