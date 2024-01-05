<%@ Page Language="C#"  AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="Savor___Skill.Payment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

        

<head runat="server">
    <title></title>
</head>
<body>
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
            Total to be paid:</td>
    </tr>
    <tr>
        <td class="auto-style9">
            <asp:DropDownList ID="ddlBankType" runat="server" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged" Width="223px">
                <asp:ListItem Value="nil">--Please Select Bank--</asp:ListItem>
                <asp:ListItem>MayBank</asp:ListItem>
                <asp:ListItem>Public Bank</asp:ListItem>
                <asp:ListItem>AmBank</asp:ListItem>
            </asp:DropDownList>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddlBankType" ErrorMessage="Please select the bank type" ForeColor="Red" InitialValue="nil">*</asp:RequiredFieldValidator>
        </td>
        <td class="auto-style7">
            <asp:Label ID="lblTotal" runat="server"></asp:Label>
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
            <asp:TextBox ID="txtCardName" runat="server" Width="250px" placeholder="Enter your card name" OnTextChanged="txtCardName_TextChanged"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvCardName" runat="server" ErrorMessage="Please enter your card's name." ControlToValidate="txtCardName" ForeColor="Red">*</asp:RequiredFieldValidator>
            </td>
        <td>
            <br />
        </td>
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
            <asp:TextBox ID="txtCardNum" runat="server" Width="250px" placeholder="XXXX-XXXX-XXXX-XXXX" OnTextChanged="txtCardNum_TextChanged"></asp:TextBox>
            <asp:RegularExpressionValidator ID="revCardNum" runat="server" ControlToValidate="txtCardNum" ErrorMessage="Please enter the card number in the pattern of (XXXX-XXXX-XXXX-XXXX), X represents number" ForeColor="Red" ValidationExpression="\d{4}-\d{4}-\d{4}-\d{4}">*</asp:RegularExpressionValidator>
            <asp:RequiredFieldValidator ID="rfvCardNumber" runat="server" ErrorMessage="Please enter your credit card number" ControlToValidate="txtCardNum" ForeColor="Red">*</asp:RequiredFieldValidator>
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
            &nbsp;<asp:TextBox ID="txtCardMonth" runat="server" placeholder="MM" Width="54px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvCardMonth" runat="server" ErrorMessage="Please enter month of expiration date (MM)." ControlToValidate="txtCardMonth" ForeColor="Red">*</asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revCardMonth" runat="server" ControlToValidate="txtCardMonth" ErrorMessage="The month of expiration date should be in MM and only contain numbers." ForeColor="Red" ValidationExpression="\d{2}">*</asp:RegularExpressionValidator>
            /
            <asp:TextBox ID="txtCardYear" runat="server" placeholder="YY" Width="54px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvCardYear" runat="server" ErrorMessage="Please enter the year of expiration date (YY)." ControlToValidate="txtCardYear" ForeColor="Red">*</asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revCardYear" runat="server" ControlToValidate="txtCardYear" ErrorMessage="The year of expiration date should be in YY and only contain numbers." ForeColor="Red" ValidationExpression="\d{2}">*</asp:RegularExpressionValidator>
        </td>
        <td class="auto-style7">
            <asp:TextBox ID="txtCardCode" runat="server" OnTextChanged="txtCardCode_TextChanged" placeholder="XXX or XXXX" Width="92px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvCardCode" runat="server" ErrorMessage="Please enter the security code of your card." ControlToValidate="txtCardCode" ForeColor="Red">*</asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revCardCode" runat="server" ControlToValidate="txtCardCode" ErrorMessage="The security code should be in XXX or XXXX and only contain numbers." ForeColor="Red" ValidationExpression="\d{3,4}">*</asp:RegularExpressionValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style8">
            <asp:ValidationSummary ID="vsPayment" runat="server" ForeColor="Red" />
        </td>
        <td>
            <asp:Button ID="btnProceed" runat="server" Text="Proceed" BackColor="#FF3399" ForeColor="White" OnClick="btnProceed_Click" />
        </td>
    </tr>
</table>

        </div>


    </form>
</body>
</html>


    



        