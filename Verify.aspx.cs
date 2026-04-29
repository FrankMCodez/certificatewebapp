using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace CertificateWebFormApp
{
    public partial class Verify : System.Web.UI.Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings["CertificateDbConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                VerifyCertificate();
            }
        }

        private void VerifyCertificate()
        {
            string idValue = Request.QueryString["id"];

            int certificateId;

            if (!int.TryParse(idValue, out certificateId))
            {
                pnlValid.Visible = false;
                pnlInvalid.Visible = true;
                return;
            }

            string query = @"
                SELECT TOP 1
                    ID,
                    StudentName,
                    StudentID,
                    Faculty,
                    Major,
                    AcademicYear,
                    ApprovedBy,
                    Status
                FROM CertificateOfAttendance
                WHERE ID = @ID";

            using (SqlConnection connection = new SqlConnection(connectionString))
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                command.Parameters.Add("@ID", SqlDbType.Int).Value = certificateId;

                connection.Open();

                using (SqlDataReader reader = command.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        pnlValid.Visible = true;
                        pnlInvalid.Visible = false;

                        lblStudentName.Text = GetString(reader, "StudentName");
                        lblStudentID.Text = GetString(reader, "StudentID");
                        lblFaculty.Text = GetString(reader, "Faculty");
                        lblMajor.Text = GetString(reader, "Major");
                        lblAcademicYear.Text = GetString(reader, "AcademicYear");
                        lblApprovedBy.Text = GetString(reader, "ApprovedBy");
                        lblStatus.Text = GetString(reader, "Status");
                    }
                    else
                    {
                        pnlValid.Visible = false;
                        pnlInvalid.Visible = true;
                    }
                }
            }
        }

        private string GetString(SqlDataReader reader, string columnName)
        {
            object value = reader[columnName];

            if (value == DBNull.Value || value == null)
            {
                return "";
            }

            return value.ToString();
        }
    }
}