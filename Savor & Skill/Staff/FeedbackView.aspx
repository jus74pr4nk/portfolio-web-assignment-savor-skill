<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FeedbackView.aspx.cs" Inherits="Savor___Skill.Staff.FeedbackView" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 516px;
        }
        .auto-style2 {
            width: 659px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h4>Feedback View</h4>
            <br />
            <table style="width:100%;">
                <tr>
                    <td class="auto-style1">1. Select Course</td>
                    <td class="auto-style2">
                        <asp:CheckBoxList ID="CheckBoxList1" runat="server">
                        </asp:CheckBoxList>
                        or<br />
                        <asp:DropDownList ID="DropDownList1" runat="server">
                        </asp:DropDownList>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style1">2. Display all the feedback into repeater</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style1">3. Select one of the feedback to view from the list</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style1">4. Decide whether want to display to public</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
