<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="userInfo.aspx.cs" Inherits="Savor___Skill.CreateAccount.userInfo" %>

<!DOCTYPE html>

<html>
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
    <style type="text/css">
        .backGround{
            background-color:hotpink;
            height:100px;
            color:white;
            font-family: 'Courier New', monospace;

        }

        .FooterbackGround {
            background-color: #FFDDF3; 
            color: #333; 
            padding: 20px;
            font-family: 'Courier New', monospace;

        }

        .navbar{
            position:absolute;
            right:0;
        }

        .navbar ul li{
            list-style: none;
            display: inline-block;
            padding-right: 20px;
            position: relative;
            margin:0 20px;
        }

        .navbar ul li a{
            font-family: sans-serif;
            color: deeppink;
            text-decoration: none;
            font-size: 20px;
        }
 
        .navbar ul li::after{
            content: '';
            height: 3px;
            width: 0;
            background: #FEB3DD;
            position: absolute;
            left: 0;
            bottom: -6px;
            transition: 0.5s;
        }

        .navbar ul li:hover::after{
            width: 90%;
    
        }

        

        .auto-style2 {
            
        }



        .footer {
            width: 100%;
            background-color: #FFDDF3;
            color: #333;
            padding: 20px;
            
            bottom: 0;

        }

        .contact-text {
            text-align: center;
        }

        .social-icons {
            margin-top: 20px;
            font-size: 24px;
            text-align: center;
        }

        .social-icons a {
            margin: 0 10px;
            color: #333;
            text-decoration: none;
        }

        .social-icons a:hover {
            color: #FF4081;
        }



        .auto-style4 {
            width: 535px;
        }



        .auto-style5 {
            width: 633px;
        }

        .logo{
            width: 100px;
            height: 100px;
            border-radius:50%;
            cursor: pointer;
        }


    </style>
</head>
<body>
    
    <form id="form1" runat="server">
        <div >
                <table style="width: 100%;">
                    <tr>
                        <td class="backGround" colspan="3" style="text-align: center">  
                               
                            <asp:ImageButton ID="logo" runat="server" PostBackUrl="~/Homepage.aspx" ImageUrl="~/recipe/HomePageImg/logo.png" CssClass="logo" ImageAlign="Left" />
                               <h1> Savor &amp; Skill</h1>  
                        </td>   
                    </tr>

                    <tr>
                        <td class="auto-style3">
                            &nbsp;</td>
                        <td class="auto-style2">
                            &nbsp;</td>
                   
                        
                    </tr>
                    <tr>
                        <td>&nbsp;</td>
                        <td class="navbar" >
                            <ul>
                                <li><a href="Homepage.aspx">Categories</a></li>
                                <li><a href="AboutUs.aspx">About Us</a></li>
                                <li>
                                    <asp:HyperLink ID="login" runat="server" NavigateUrl="~/Profile.aspx">Profile</asp:HyperLink></li>
                            </ul>
                            
                            
                        </td>
                    </tr>
                </table>
        </div>
            <style>
        .registerBox{
            padding-top:30px;
            padding-bottom:30px;
            text-align:center;       
            width:600px;
            margin-left:auto;
            margin-right:auto;
        }
    </style>
    <div class="registerBox">
        <div _designerregion="0">
            <table id="userInfoTable" style="color:Red;background-color:#FEB3DC;font-size:100%;width:600px;">
                <tr>
    <td align="center" colspan="2" style="color:#663300;background-color:#FFFBE5;border-color:#F1BDD8;border-style:Solid;font-family:Arial Black;font-weight:bold;font-style:normal;">Before creating an account, let us know about you!</td>
</tr>
                <tr>
    <td align="right" style="color:Red;">
        <asp:Label ID="NameLabel" runat="server">Name*:</asp:Label>
    </td>
    <td>
        <asp:TextBox ID="txtName" runat="server" BackColor="#FFE4ED" OnTextChanged="txtName_TextChanged"></asp:TextBox>
        <asp:RequiredFieldValidator ID="NameRequired" runat="server" ErrorMessage="You must enter a name" ControlToValidate="txtName" ForeColor="Red">*</asp:RequiredFieldValidator>
    </td>
</tr>
<tr>
    <td align="right" style="color:Red;">
        <asp:Label ID="DOBLabel" runat="server">Birth Date*:</asp:Label>
    </td>
    <td>
        <asp:Calendar ID="cldDOB" runat="server" OnSelectionChanged="cldDOB_SelectionChanged"></asp:Calendar>
        <br />
        <asp:Label ID="lblDOB" runat="server"></asp:Label>
    </td>
</tr>
<tr>
    <td align="right" style="color:Red;">
        <asp:Label ID="AddressLabel" runat="server">Address*:</asp:Label>
    </td>
    <td>
        <asp:TextBox ID="txtAddress" runat="server" BackColor="#FFE4ED" AutoPostBack="True" OnTextChanged="txtAddress_TextChanged"></asp:TextBox>
        <asp:RequiredFieldValidator ID="AddressRequired" runat="server" ErrorMessage="You must enter your home address" ControlToValidate="txtAddress" ForeColor="Red">*</asp:RequiredFieldValidator>
    </td>
</tr>
<tr>
    <td align="right" style="color:Red;">
        <asp:Label ID="ContactLabel" runat="server">Contact Number (0123456789)*:</asp:Label>
    </td>
    <td>
        <asp:TextBox ID="txtContact" runat="server" BackColor="#FFE4ED" AutoPostBack="True" OnTextChanged="txtContact_TextChanged"></asp:TextBox>
        <asp:RequiredFieldValidator ID="ContactRequired" runat="server" ErrorMessage="You must enter your contact number, enter only number" ControlToValidate="txtContact" ForeColor="Red">*</asp:RequiredFieldValidator>
    </td>
</tr>
<tr>
    <td align="left" style="color:Red;" colspan="2">
        <asp:Label ID="lblNameErrMsg" runat="server" Text="-&gt; Please enter a name."></asp:Label>
        <br />
        <asp:Label ID="lblDOBErrMsg" runat="server" Text="-&gt; Please select a valid date. The date must not greater than today's date."></asp:Label>
        <br />
        <asp:Label ID="lblAddressErrMsg" runat="server" Text="-&gt; Please enter a address."></asp:Label>
        <br />
        <asp:Label ID="lblContactErrMsg" runat="server" Text="-&gt; Please enter a valid contact number."></asp:Label>
    </td>
</tr>
            </table>
            <br />
            <asp:Button ID="btnNext" runat="server" OnClick="btnNext_Click" Text="Next" PostBackUrl="~/CreateAccount/CreateAccount.aspx" />
        </div>
    </div>
    </form>

    <footer class="footer">

        <table style="width:100%;">
            <tr>
                <td class="auto-style4">~ Savor &amp; Skill ~<br />
                    Your culinary journey starts here.<br />
                    Contact us for inquiries and inspiration!</td>
                <td class="auto-style5">Location:<br />
                    22, Jalan Cerdas, Taman Connaught,<br />
                    53000 Kuala Lumpur, Wilayah Persekutuan Kuala Lumpur</td>
                <td>
                    <div class="auto-style5">
                        <div class="contact-text">
                            FREE TO CONTACT US :
                        </div>
                        <div class="social-icons">
                            <div>
                                 <a href="https://www.facebook.com/facebook/" title="Facebook"><i class="fab fa-facebook"></i></a>
                                 <a href="https://www.instagram.com/?hl=en" title="Instagram"><i class="fab fa-instagram"></i></a>
                                 <a href="https://www.tiktok.com/" title="TikTok"><i class="fab fa-tiktok"></i></a>
                                 <a href="mailto:Savor&Skill@gmail.com" title="Email"><i class="fas fa-envelope"></i></a>
                            </div>
                        </div>
                    </div>
                </td>
            </tr>
        </table>
    </footer>
</body>
</html>
