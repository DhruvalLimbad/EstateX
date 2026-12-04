using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace EstateX
{
    public partial class AdminProfile : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["EstateXDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["AdminId"] != null)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT FullName, Email, Phone FROM Admins WHERE AdminId = @Id", con);
                cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(Session["AdminId"]));
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtFullName.Text = dr["FullName"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                    txtPhone.Text = dr["Phone"].ToString();
                }
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            Page.Validate("vgProfile");
            if (!Page.IsValid) return;

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string sql = "UPDATE Admins SET FullName=@Name, Email=@Email, Phone=@Phone, UpdatedAt=GETDATE() WHERE AdminId=@Id";
                    SqlCommand cmd = new SqlCommand(sql, con);
                    cmd.Parameters.AddWithValue("@Name", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(Session["AdminId"]));
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                Session["AdminName"] = txtFullName.Text.Trim();
                litAlert.Text = "<div class='alert-success'>Admin profile updated successfully.</div>";
            }
            catch (SqlException)
            {
                litAlert.Text = "<div class='alert-error'>Email address is already in use by another admin account.</div>";
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            Page.Validate("vgPassword");
            if (!Page.IsValid) return;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string sql = "UPDATE Admins SET PasswordHash=@Pass, UpdatedAt=GETDATE() WHERE AdminId=@Id";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@Pass", txtNewPassword.Text.Trim());
                cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(Session["AdminId"]));
                con.Open();
                cmd.ExecuteNonQuery();
            }

            litAlert.Text = "<div class='alert-success'>Password updated successfully.</div>";
        }
    }
}
