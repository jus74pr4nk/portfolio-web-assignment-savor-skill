<%@ Page Language="C#"  AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="Savor___Skill.Payment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

        <style type="text/css">
    body {
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0;
        font-family: sans-serif;
    }

    .card-container h4 {
    margin: 20px;
    font-size: 50px;
    color: #345C75;
    text-align: center;
    line-height: 1; 
}


    .card-container table {
        padding: 50px; 
        background: #CCCCFF;
        border-radius: 4px;
        width: 80%; 
        max-width: 800px;
        margin: auto; 
    }

    .auto-style8,
    .auto-style9,
    .auto-style12,
    #ddlBankType,
    #txtCardName,
    #txtCardNum,
    #txtCardMonth,
    #txtCardYear,
    #txtCardCode,
    #btnProceed {
        font-size: 18px;
    }

    .payment-cell {
        background-color: hotpink; 
        color: #FFFFFF; 
        text-align: center;
        font-weight: bold;
    }
</style>

<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        
                <div class="card-container">

<h4>&nbsp;</h4>
<table class="auto-style12">
    <tr>
        <td class="payment-cell" colspan="2"><h4>PAYMENT</h4></td>
    </tr>
    <tr>
        <td class="auto-style8">&nbsp;</td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style8">Bank Type:
            </td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style9">
            <asp:DropDownList ID="ddlBankType" runat="server" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged" Width="223px">
                <asp:ListItem>--Please Select Bank--</asp:ListItem>
                <asp:ListItem>MayBank</asp:ListItem>
                <asp:ListItem>Public Bank</asp:ListItem>
                <asp:ListItem>AmBank</asp:ListItem>
            </asp:DropDownList>
        </td>
        <td class="auto-style7">
        </td>
    </tr>
    <tr>
        <td class="auto-style8">&nbsp;</td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style8">Name On Card:</td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style8">
            <asp:TextBox ID="txtCardName" runat="server" Width="250px" ForeColor="#999999" OnTextChanged="txtCardName_TextChanged">Name</asp:TextBox>
            </td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style8">&nbsp;</td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style9">Card Number:
            </td>
        <td class="auto-style7">
        </td>
    </tr>
    <tr>
        <td class="auto-style9">
            <asp:TextBox ID="txtCardNum" runat="server" Width="250px" ForeColor="#999999" OnTextChanged="txtCardNum_TextChanged">XXXX-XXXX-XXXX-XXXX</asp:TextBox>
            </td>
        <td class="auto-style7">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style9">&nbsp;</td>
        <td class="auto-style7">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style9">Expiry Date:
            </td>
        <td class="auto-style7">
            Security Code:
            </td>
    </tr>
    <tr>
        <td class="auto-style9">
            &nbsp;<asp:TextBox ID="txtCardMonth" runat="server" ForeColor="#999999" Width="54px">MM</asp:TextBox>
            /
            <asp:TextBox ID="txtCardYear" runat="server" ForeColor="#999999" Width="54px">YY</asp:TextBox>
        </td>
        <td class="auto-style7">
            <asp:TextBox ID="txtCardCode" runat="server" ForeColor="#999999" OnTextChanged="txtCardCode_TextChanged" Width="92px">XXX</asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style8">&nbsp;</td>
        <td>
            <asp:Button ID="btnProceed" runat="server" Text="Proceed" BackColor="#FF3399" ForeColor="White" />
        </td>
    </tr>
</table>

        </div>


    </form>
</body>
</html>


    



        