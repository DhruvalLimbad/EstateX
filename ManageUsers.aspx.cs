using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EstateX
{
    public partial class ManageUsers : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["EstateXDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindUsers();
            }
        }

        private void BindUsers()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string sql = "SELECT UserId, FullName, Email, Phone, Status, CreatedAt FROM Users";
                SqlCommand cmd = new SqlCommand();
                if (!string.IsNullOrWhiteSpace(txtSearchUser.Text))
                {
                    sql += " WHERE FullName LIKE @Q OR Email LIKE @Q";
                    cmd.Parameters.AddWithValue("@Q", "%" + txtSearchUser.Text.Trim() + "%");
                }
                sql += " ORDER BY UserId DESC";
                cmd.CommandText = sql;
                cmd.Connection = con;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                phEmptyUsers.Visible = (dt.Rows.Count == 0);
                rptUsers.DataSource = dt;
                rptUsers.DataBind();
            }
        }

        protected void btnSearchUser_Click(object sender, EventArgs e)
        {
            BindUsers();
        }

        protected void btnSaveUser_Click(object sender, EventArgs e)
        {
            Page.Validate("vgUser");
            if (!Page.IsValid) return;

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    if (string.IsNullOrEmpty(hfEditUserId.Value))
                    {
                        string pass = string.IsNullOrWhiteSpace(txtUserPassword.Text) ? "user123" : txtUserPassword.Text.Trim();
                        string sql = "INSERT INTO Users (FullName, Email, Phone, PasswordHash, Status) VALUES (@Name, @Email, @Phone, @Pass, @Status)";
                        SqlCommand cmd = new SqlCommand(sql, con);
                        cmd.Parameters.AddWithValue("@Name", txtUserName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtUserEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone", txtUserPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@Pass", pass);
                        cmd.Parameters.AddWithValue("@Status", ddlUserStatus.SelectedValue);
                        cmd.ExecuteNonQuery();
                        litAlert.Text = "<div class='alert-success'>Client user added successfully.</div>";
                    }
                    else
                    {
                        string sql = string.IsNullOrWhiteSpace(txtUserPassword.Text)
                            ? "UPDATE Users SET FullName=@Name, Email=@Email, Phone=@Phone, Status=@Status WHERE UserId=@Id"
                            : "UPDATE Users SET FullName=@Name, Email=@Email, Phone=@Phone, PasswordHash=@Pass, Status=@Status WHERE UserId=@Id";
                        SqlCommand cmd = new SqlCommand(sql, con);
                        cmd.Parameters.AddWithValue("@Name", txtUserName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtUserEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone", txtUserPhone.Text.Trim());
                        if (!string.IsNullOrWhiteSpace(txtUserPassword.Text))
                            cmd.Parameters.AddWithValue("@Pass", txtUserPassword.Text.Trim());
                        cmd.Parameters.AddWithValue("@Status", ddlUserStatus.SelectedValue);
                        cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(hfEditUserId.Value));
                        cmd.ExecuteNonQuery();
                        litAlert.Text = "<div class='alert-success'>Client user updated successfully.</div>";
                    }
                }
                ResetForm();
                BindUsers();
            }
            catch (SqlException)
            {
                litAlert.Text = "<div class='alert-error'>Email address already exists for another user.</div>";
            }
        }

        protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "EditUser")
            {
                int userId = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("SELECT UserId, FullName, Email, Phone, Status FROM Users WHERE UserId = @Id", con);
                    cmd.Parameters.AddWithValue("@Id", userId);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        hfEditUserId.Value = dr["UserId"].ToString();
                        txtUserName.Text = dr["FullName"].ToString();
                        txtUserEmail.Text = dr["Email"].ToString();
                        txtUserPhone.Text = dr["Phone"].ToString();
                        ddlUserStatus.SelectedValue = dr["Status"].ToString();
                        txtUserPassword.Text = "";
                        litUserFormTitle.Text = "Edit User #" + userId;
                        litAlert.Text = "";
                    }
                }
            }
            else if (e.CommandName == "ToggleStatus")
            {
                string[] parts = e.CommandArgument.ToString().Split('|');
                int userId = Convert.ToInt32(parts[0]);
                string currentStatus = parts[1];
                string newStatus = currentStatus == "Active" ? "Blocked" : "Active";

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("UPDATE Users SET Status = @Status WHERE UserId = @Id", con);
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@Id", userId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                litAlert.Text = "<div class='alert-success'>User status updated to " + newStatus + ".</div>";
                BindUsers();
            }
            else if (e.CommandName == "DeleteUser")
            {
                int userId = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM Users WHERE UserId = @Id", con);
                    cmd.Parameters.AddWithValue("@Id", userId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                if (hfEditUserId.Value == userId.ToString()) ResetForm();
                litAlert.Text = "<div class='alert-success'>User account removed.</div>";
                BindUsers();
            }
        }

        protected void btnCancelUserEdit_Click(object sender, EventArgs e)
        {
            ResetForm();
            litAlert.Text = "";
        }

        private void ResetForm()
        {
            hfEditUserId.Value = "";
            txtUserName.Text = "";
            txtUserEmail.Text = "";
            txtUserPhone.Text = "";
            txtUserPassword.Text = "";
            ddlUserStatus.SelectedIndex = 0;
            litUserFormTitle.Text = "Add Client User";
        }
    }
}
