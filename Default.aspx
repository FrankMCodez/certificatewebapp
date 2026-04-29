<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CertificateWebFormApp.Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Certificate of Good Standing</title>

    <link href="Styles/CertificateStyles.css" rel="stylesheet" type="text/css" />

    <script>
        function printCertificate() {
            window.print();
        }
    </script>
</head>

<body>
    <form id="form1" runat="server">

        <!-- Search Section -->
        <div class="search-box">
            <h2>Generate Certificate of Good Standing</h2>

            <asp:TextBox ID="txtStudentID" runat="server" placeholder="Enter Student ID"></asp:TextBox>

            <asp:Button ID="btnGenerate" runat="server"
                Text="Generate Certificate"
                CssClass="btn btn-generate"
                OnClick="btnGenerate_Click" />

            <button type="button" class="btn btn-print" onclick="printCertificate()">Print / Save PDF</button>

            <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>
        </div>

        <!-- Certificate Section -->
        <asp:Panel ID="pnlCertificate" runat="server" CssClass="certificate" Visible="false">

            <!-- AUCA Header Image -->
            <div class="university-header">
                <img src="Images/auca-header.jpg" alt="Adventist University of Central Africa" />
            </div>

            <!-- Directorate Title -->
            <div class="department-title">
                Directorate for Admissions and Academic Records
            </div>

            <!-- Contact Details -->
            <div class="contact-info">
                <div>Mobile Phone : (+250)724 796 996 / 724 474 805 / 788 473 035</div>
                <div>Email: registrar@auca.ac.rw, || juvenal.nsengiyumva@auca.ac.rw</div>
            </div>

            <div class="header-line"></div>

            <!-- Date -->
            <div class="date">
                Kigali,
                <asp:Label ID="lblDate" runat="server"></asp:Label>
            </div>

            <!-- Certificate Title -->
            <div class="cert-title">
                CERTIFICATE OF GOOD STANDING
            </div>

            <!-- Certificate Body -->
            <div class="content">
                I, the undersigned,
                <span class="bold">
                    <asp:Label ID="lblApprovedByIntro" runat="server"></asp:Label>
                </span>,
                Director for Admissions and Academic Records of the Adventist University of Central Africa,
                hereby certify that:

                <br /><br />

                <span class="student-name">
                    <asp:Label ID="lblStudentName" runat="server"></asp:Label>,
                </span>

                <br />

                Born on
                <span class="bold">
                    <asp:Label ID="lblBornDate" runat="server"></asp:Label>
                </span>

                <br />

                has been a regular student of this University, registered under ID No.
                <span class="bold">
                    <asp:Label ID="lblStudentID" runat="server"></asp:Label>,
                </span>

                <br />

                From
                <span class="bold">
                    <asp:Label ID="lblStudiedFrom" runat="server"></asp:Label>
                </span>
                to
                <span class="bold">
                    <asp:Label ID="lblStudiedTo" runat="server"></asp:Label>.
                </span>
            </div>

            <!-- Academic Details -->
            <div class="details">
                <span class="label-text">Year:</span>
                <span class="value-text">
                    <asp:Label ID="lblYear" runat="server"></asp:Label>
                </span>

                <br />

                <span class="label-text">Faculty:</span>
                <span class="value-text">
                    <asp:Label ID="lblFaculty" runat="server"></asp:Label>
                </span>

                <br />

                <span class="label-text">Major:</span>
                <span class="value-text">
                    <asp:Label ID="lblMajor" runat="server"></asp:Label>
                </span>

                <br />

                <span class="label-text">Academic year:</span>
                <span class="value-text">
                    <asp:Label ID="lblAcademicYear" runat="server"></asp:Label>
                </span>

                <br />

                <span class="label-text">Validity:</span>
                <span class="value-text">
                    <asp:Label ID="lblValidity" runat="server"></asp:Label>
                </span>

                <br />

                <span class="label-text">Status:</span>
                <span class="value-text">
                    <asp:Label ID="lblStatus" runat="server"></asp:Label>
                </span>
            </div>

            <!-- Comment -->
            <div class="comment">
                <asp:Label ID="lblComment" runat="server"></asp:Label>
            </div>

            <!-- Bottom Section: Signature Left, QR Right -->
            <div class="bottom">

                <!-- Signature Block -->
                <div class="signature">
                    <img src="Images/signature.png" alt="Signature" />

                    <div class="signature-line"></div>

                    <div class="signer-name">
                        <asp:Label ID="lblApprovedBySignature" runat="server"></asp:Label>
                    </div>

                    <div class="signature-title">
                        Director for Admissions and Academic Records
                    </div>

                    <div>
                        Adventist University of Central Africa
                    </div>
                </div>

                <!-- Real QR Code Block -->
                <div class="qr">
                    <div class="qr-box">
                        <asp:Image ID="imgQrCode" runat="server"
                            CssClass="qr-image"
                            AlternateText="Certificate QR Verification" />
                    </div>

                    <div>Scan to verify my</div>
                    <div>Validity</div>
                </div>

            </div>

        </asp:Panel>

    </form>
</body>
</html>