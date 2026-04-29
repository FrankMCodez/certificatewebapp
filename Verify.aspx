<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Verify.aspx.cs" Inherits="CertificateWebFormApp.Verify" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Certificate Verification</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            background: #f1f1f1;
            font-family: Arial, sans-serif;
        }

        .verify-card {
            width: 650px;
            margin: 80px auto;
            background: white;
            padding: 35px;
            border-radius: 8px;
            box-shadow: 0 3px 14px rgba(0,0,0,0.18);
        }

        h2 {
            color: #1b3f8b;
            margin-top: 0;
            text-align: center;
        }

        .success {
            background: #e8f5e9;
            border: 1px solid #2e7d32;
            color: #1b5e20;
            padding: 12px;
            margin-bottom: 25px;
            font-weight: bold;
            text-align: center;
        }

        .error {
            background: #fdecea;
            border: 1px solid #c62828;
            color: #b71c1c;
            padding: 12px;
            margin-bottom: 25px;
            font-weight: bold;
            text-align: center;
        }

        .row {
            margin-bottom: 12px;
            font-size: 16px;
        }

        .label {
            font-weight: bold;
            display: inline-block;
            width: 160px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="verify-card">
            <h2>Certificate Verification</h2>

            <asp:Panel ID="pnlValid" runat="server" Visible="false">
                <div class="success">
                    This certificate record is valid and exists in the system.
                </div>

                <div class="row">
                    <span class="label">Student Name:</span>
                    <asp:Label ID="lblStudentName" runat="server"></asp:Label>
                </div>

                <div class="row">
                    <span class="label">Student ID:</span>
                    <asp:Label ID="lblStudentID" runat="server"></asp:Label>
                </div>

                <div class="row">
                    <span class="label">Faculty:</span>
                    <asp:Label ID="lblFaculty" runat="server"></asp:Label>
                </div>

                <div class="row">
                    <span class="label">Major:</span>
                    <asp:Label ID="lblMajor" runat="server"></asp:Label>
                </div>

                <div class="row">
                    <span class="label">Academic Year:</span>
                    <asp:Label ID="lblAcademicYear" runat="server"></asp:Label>
                </div>

                <div class="row">
                    <span class="label">Status:</span>
                    <asp:Label ID="lblStatus" runat="server"></asp:Label>
                </div>

                <div class="row">
                    <span class="label">Approved By:</span>
                    <asp:Label ID="lblApprovedBy" runat="server"></asp:Label>
                </div>
            </asp:Panel>

            <asp:Panel ID="pnlInvalid" runat="server" Visible="false">
                <div class="error">
                    Invalid certificate record. No matching certificate was found.
                </div>
            </asp:Panel>
        </div>

    </form>
</body>
</html>