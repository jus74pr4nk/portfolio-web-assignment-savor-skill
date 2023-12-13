<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="Savor___Skill.Payment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 371px;
        }
        .auto-style2 {
            width: 33px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h4>Payment</h4>
            <table style="width:100%;">
                <tr>
                    <td class="auto-style1">Bank Type</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:DropDownList ID="DropDownList1" runat="server">
                            <asp:ListItem>MayBank</asp:ListItem>
                            <asp:ListItem>Public Bank</asp:ListItem>
                            <asp:ListItem>AmBank</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Credit Card Number</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revCreditCardNum" runat="server" ErrorMessage="RegularExpressionValidator">*</asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td>
                        <asp:Button ID="btnProceed" runat="server" Text="Proceed" />
                    </td>
                </tr>
            </table>
            <br />
            
        </div>
    </form>
</body>
</html>
