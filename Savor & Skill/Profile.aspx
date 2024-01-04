<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Savor___Skill.Profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style type="text/css">
    .auto-style6 {
        width: 348px;
    }
    .auto-style7 {
        width: 61px;
    }
    .explore-button {
        background-color: #FF4081;
        color: #FFFBE5;
        border: none;
        padding: 12px 24px;
        font-size: 18px;
        cursor: pointer;
        border-radius: 8px;
    }
    
    .explore-button:hover {
        background-color: #FF99CC;

    }

    .Title h2 {         
        font-size: 50px;
    }
    
    .Title{
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        color: #345C75;
        font-family: sans-serif;
        padding-bottom:30px;
    }

     hr{
         background: #345C75;
         height: 5px;
         border:0;
         margin:15px auto;
         width: 60%;
         
     }

     .Profile{
         font-family: sans-serif;
         font-size:large;
     }
</style>
    <div class="Profile">

        <div class="Title"> 
            <h2>Profile Information</h2>

            <hr> 
        </div>

    <table style="width:100%;">
        
        
           
        <tr>
            <td colspan="3" >Here is your profile information</td>
        </tr>
        
        
           
        <tr>
            <td colspan="3" style="text-align:center;">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style6" >Name</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblName" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Date of Birth</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblDOB" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6" >Date Join</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblDateJoin" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">No. of Lesson Registered</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblNoLessonReg" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6" >Address</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblAddress" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Contact</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblContact" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td>
                <asp:Button ID="btnEditProfile" runat="server" Text="Edit Profile" OnClick="btnEditProfile_Click" PostBackUrl="~/MyProfile/EditProfile.aspx" CssClass="explore-button" />
                <br />
                <br />
                <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/EnrollCourse.aspx">HyperLink</asp:HyperLink>
                <br />
                <br />
                <asp:LoginStatus ID="LoginStatus1" runat="server" ForeColor="#345C75" Font-Size="Large" />
            </td>
        </tr>
    </table>
        </div>


</asp:Content>
