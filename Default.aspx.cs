using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using QRCoder;

namespace CertificateWebFormApp
{
    public partial class Default : System.Web.UI.Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings["CertificateDbConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlCertificate.Visible = false;
                lblMessage.Text = "";
            }
        }

        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "";

            string studentId = txtStudentID.Text.Trim();

            if (string.IsNullOrWhiteSpace(studentId))
            {
                pnlCertificate.Visible = false;
                lblMessage.Text = "Please enter the Student ID.";
                return;
            }

            LoadCertificate(studentId);
        }

        private void LoadCertificate(string studentId)
        {
            string query = @"
                SELECT TOP 1
                    ID,
                    StudentName,
                    BornDate,
                    StudentID,
                    StudiedFrom,
                    StudiedTo,
                    Year,
                    Faculty,
                    Major,
                    AcademicYear,
                    ApprovedBy,
                    Comment,
                    Status
                FROM CertificateOfAttendance
                WHERE StudentID = @StudentID";

            using (SqlConnection connection = new SqlConnection(connectionString))
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                command.Parameters.Add("@StudentID", SqlDbType.NVarChar, 100).Value = studentId;

                connection.Open();

                using (SqlDataReader reader = command.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        FillCertificate(reader);
                        pnlCertificate.Visible = true;
                    }
                    else
                    {
                        pnlCertificate.Visible = false;
                        lblMessage.Text = "No record found for the entered Student ID.";
                    }
                }
            }
        }

        private void FillCertificate(SqlDataReader reader)
        {
            string certificateId = GetString(reader, "ID");
            string studentName = GetString(reader, "StudentName");
            string studentId = GetString(reader, "StudentID");
            string studiedFrom = GetString(reader, "StudiedFrom");
            string studiedTo = GetString(reader, "StudiedTo");
            string year = GetString(reader, "Year");
            string faculty = GetString(reader, "Faculty");
            string major = GetString(reader, "Major");
            string academicYear = GetString(reader, "AcademicYear");
            string approvedBy = GetString(reader, "ApprovedBy");
            string comment = GetString(reader, "Comment");
            string status = GetString(reader, "Status");

            lblDate.Text = DateTime.Now.ToString("MMMM dd, yyyy", CultureInfo.InvariantCulture);

            lblStudentName.Text = studentName;
            lblBornDate.Text = GetDate(reader, "BornDate");
            lblStudentID.Text = studentId;
            lblStudiedFrom.Text = studiedFrom;
            lblStudiedTo.Text = studiedTo;

            lblYear.Text = year;
            lblFaculty.Text = faculty;
            lblMajor.Text = major;
            lblAcademicYear.Text = academicYear;
            lblValidity.Text = academicYear;

            lblApprovedByIntro.Text = string.IsNullOrWhiteSpace(approvedBy)
                ? "Authorized Officer"
                : approvedBy;

            lblApprovedBySignature.Text = string.IsNullOrWhiteSpace(approvedBy)
                ? "Authorized Officer"
                : approvedBy;

            lblComment.Text = string.IsNullOrWhiteSpace(comment)
                ? "This certificate is issued for any legal or administrative purpose it may serve."
                : comment;

            lblStatus.Text = string.IsNullOrWhiteSpace(status)
                ? "Regular Student"
                : status;

            GenerateCertificateQrCode(certificateId);
        }

        private void GenerateCertificateQrCode(string certificateId)
        {
            string verificationUrl =
                Request.Url.GetLeftPart(UriPartial.Authority) +
                ResolveUrl("~/Verify.aspx?id=" + Server.UrlEncode(certificateId));

            imgQrCode.ImageUrl = GenerateQrCodeBase64(verificationUrl);
        }
        
        private string GenerateQrCodeBase64(string qrText)
        {
            QRCodeGenerator qrGenerator = new QRCodeGenerator();
            QRCodeData qrCodeData = qrGenerator.CreateQrCode(qrText, QRCodeGenerator.ECCLevel.Q);

            PngByteQRCode qrCode = new PngByteQRCode(qrCodeData);
            byte[] qrCodeBytes = qrCode.GetGraphic(20);

            return "data:image/png;base64," + Convert.ToBase64String(qrCodeBytes);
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

        private string GetDate(SqlDataReader reader, string columnName)
        {
            object value = reader[columnName];

            if (value == DBNull.Value || value == null)
            {
                return "";
            }

            DateTime date = Convert.ToDateTime(value);
            return date.ToString("MMMM dd, yyyy", CultureInfo.InvariantCulture);
        }
    }
}