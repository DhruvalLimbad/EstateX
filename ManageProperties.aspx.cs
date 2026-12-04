using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EstateX
{
    public partial class ManageProperties : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["EstateXDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategories();
                BindProperties();
            }
        }

        private void BindCategories()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT CategoryId, CategoryName FROM Categories ORDER BY CategoryName", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlCategory.DataSource = dt;
                ddlCategory.DataBind();
            }
        }

        private void BindProperties()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string sql = @"SELECT p.PropertyId, p.Title, c.CategoryName, p.Price, p.Location, p.ImageUrl, p.ListingType, p.Status
                               FROM Properties p
                               INNER JOIN Categories c ON p.CategoryId = c.CategoryId
                               ORDER BY p.PropertyId DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                phEmptyProps.Visible = (dt.Rows.Count == 0);
                rptProperties.DataSource = dt;
                rptProperties.DataBind();
            }
        }

        protected void btnSaveProperty_Click(object sender, EventArgs e)
        {
            Page.Validate("vgProperty");
            if (!Page.IsValid) return;

            string uploadedImageUrl = null;
            if (fuPropertyImage.HasFile && fuPropertyImage.PostedFile.ContentLength > 0)
            {
                string ext = Path.GetExtension(fuPropertyImage.FileName).ToLower();
                string folderPath = Server.MapPath("~/Images/Properties/");
                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }
                string fileName = "prop_" + Guid.NewGuid().ToString().Substring(0, 8) + ext;
                fuPropertyImage.SaveAs(Path.Combine(folderPath, fileName));
                uploadedImageUrl = "~/Images/Properties/" + fileName;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    if (string.IsNullOrEmpty(hfEditPropertyId.Value))
                    {
                        string insertSql = @"INSERT INTO Properties (Title, CategoryId, Price, Location, ImageUrl, ListingType, Status)
                                     VALUES (@Title, @CatId, @Price, @Loc, @Img, @Type, @Status)";
                        SqlCommand cmd = new SqlCommand(insertSql, con);
                        cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@CatId", Convert.ToInt32(ddlCategory.SelectedValue));
                        cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtPrice.Text.Trim()));
                        cmd.Parameters.AddWithValue("@Loc", txtLocation.Text.Trim());
                        cmd.Parameters.AddWithValue("@Img", uploadedImageUrl ?? "");   // CHANGED: no long default URL
                        cmd.Parameters.AddWithValue("@Type", ddlListingType.SelectedValue);
                        cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                        cmd.ExecuteNonQuery();

                        litAlert.Text = "<div class='alert-success'>Property added successfully.</div>";
                    }
                    else
                    {
                        string updateSql = uploadedImageUrl != null
                            ? @"UPDATE Properties SET Title=@Title, CategoryId=@CatId, Price=@Price, Location=@Loc, ImageUrl=@Img, ListingType=@Type, Status=@Status WHERE PropertyId=@Id"
                            : @"UPDATE Properties SET Title=@Title, CategoryId=@CatId, Price=@Price, Location=@Loc, ListingType=@Type, Status=@Status WHERE PropertyId=@Id";

                        SqlCommand cmd = new SqlCommand(updateSql, con);
                        cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@CatId", Convert.ToInt32(ddlCategory.SelectedValue));
                        cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtPrice.Text.Trim()));
                        cmd.Parameters.AddWithValue("@Loc", txtLocation.Text.Trim());
                        if (uploadedImageUrl != null) cmd.Parameters.AddWithValue("@Img", uploadedImageUrl);
                        cmd.Parameters.AddWithValue("@Type", ddlListingType.SelectedValue);
                        cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                        cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(hfEditPropertyId.Value));
                        cmd.ExecuteNonQuery();

                        litAlert.Text = "<div class='alert-success'>Property updated successfully.</div>";
                    }
                }
            }
            catch (Exception ex)   // ADDED: shows the real error instead of failing silently
            {
                litAlert.Text = "<div class='alert-error' style='color:#dc2626;'>Save failed: " + Server.HtmlEncode(ex.Message) + "</div>";
                return;
            }

            ResetForm();
            BindProperties();
        }
        protected void rptProperties_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int propId = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditProp")
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("SELECT * FROM Properties WHERE PropertyId = @Id", con);
                    cmd.Parameters.AddWithValue("@Id", propId);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        hfEditPropertyId.Value = dr["PropertyId"].ToString();
                        txtTitle.Text = dr["Title"].ToString();
                        ddlCategory.SelectedValue = dr["CategoryId"].ToString();
                        txtPrice.Text = Convert.ToDecimal(dr["Price"]).ToString("0.##");
                        txtLocation.Text = dr["Location"].ToString();
                        ddlListingType.SelectedValue = dr["ListingType"].ToString();
                        ddlStatus.SelectedValue = dr["Status"].ToString();
                        litFormTitle.Text = "Edit Property #" + propId;
                        litAlert.Text = "";
                    }
                }
            }
            else if (e.CommandName == "DeleteProp")
            {
                string existingImg = null;
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    SqlCommand selCmd = new SqlCommand("SELECT ImageUrl FROM Properties WHERE PropertyId = @Id", con);
                    selCmd.Parameters.AddWithValue("@Id", propId);
                    existingImg = selCmd.ExecuteScalar() as string;

                    SqlCommand cmd = new SqlCommand("DELETE FROM Properties WHERE PropertyId = @Id", con);
                    cmd.Parameters.AddWithValue("@Id", propId);
                    cmd.ExecuteNonQuery();
                }

                if (!string.IsNullOrEmpty(existingImg) && existingImg.StartsWith("~/Images/Properties/"))
                {
                    try
                    {
                        string physicalPath = Server.MapPath(existingImg);
                        if (File.Exists(physicalPath)) File.Delete(physicalPath);
                    }
                    catch { }
                }

                if (hfEditPropertyId.Value == propId.ToString()) ResetForm();
                litAlert.Text = "<div class='alert-success'>Property removed.</div>";
                BindProperties();
            }
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            ResetForm();
            litAlert.Text = "";
        }

        private void ResetForm()
        {
            hfEditPropertyId.Value = "";
            txtTitle.Text = "";
            txtPrice.Text = "";
            txtLocation.Text = "";
            if (ddlCategory.Items.Count > 0) ddlCategory.SelectedIndex = 0;
            ddlListingType.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
            litFormTitle.Text = "Add New Property";
        }
    }
}
