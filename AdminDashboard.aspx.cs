using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace EstateX
{
    public partial class AdminDashboard : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["EstateXDBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStats();
                LoadRecentVisits();
            }
        }

        private void LoadDashboardStats()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string sql = @"SELECT 
                                (SELECT COUNT(*) FROM Properties) AS TotalProperties,
                                (SELECT COUNT(*) FROM Users WHERE Status = 'Active') AS ActiveUsers,
                                (SELECT COUNT(*) FROM VisitRequests WHERE Status = 'Pending') AS PendingVisits,
                                (SELECT COUNT(*) FROM Categories) AS TotalCategories";
                SqlCommand cmd = new SqlCommand(sql, con);
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    litTotalProperties.Text = dr["TotalProperties"].ToString();
                    litActiveUsers.Text = dr["ActiveUsers"].ToString();
                    litPendingVisits.Text = dr["PendingVisits"].ToString();
                    litTotalCategories.Text = dr["TotalCategories"].ToString();
                }
            }
        }

        private void LoadRecentVisits()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string sql = @"SELECT TOP 5 u.FullName AS Customer, p.Title AS Property, v.VisitDateTime AS VisitDate, v.Status, v.AssignedAgent
                               FROM VisitRequests v
                               INNER JOIN Users u ON v.UserId = u.UserId
                               INNER JOIN Properties p ON v.PropertyId = p.PropertyId
                               ORDER BY v.VisitId DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                phEmptyRecent.Visible = (dt.Rows.Count == 0);
                rptRecentVisits.DataSource = dt;
                rptRecentVisits.DataBind();
            }
        }
    }
}
