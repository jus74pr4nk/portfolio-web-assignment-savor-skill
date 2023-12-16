<%@ Page Language="C#" MasterPageFile="~/Admin&Staff.Master" AutoEventWireup="true" CodeBehind="StaffMainPage.aspx.cs" Inherits="Savor___Skill.Staff.StaffMainPage" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .banner_image{
            position: relative;
        }

        .banner_image img{
            filter: brightness(70%);
        }

        header .banner-text{
            text-align: center;
            position: absolute;
            top: 25%;
            left: 48%;
            transform: translate(-50%);
            color: rgba(255, 255, 255, 0.8);
            font-size: 50px;
            font-weight: bolder;
            font-family: sans-serif;
        }

        .ImageButtonStyle {
            padding-top:30px;
            width: 250px;
            height: 250px;
            display: block;
            margin: 0 auto;
            
        }

        hr{
            background: #FF99CC;
            height: 2px;
            border:0;
            margin:15px auto;
            width: 60%;
        }

        .cat-category h3{
            font-size: 20px;
            color:#FF99CC;
            font-family: sans-serif;
        }
    </style>
    <header>
            <div class="banner_image">
                    <asp:Image ID="Image1" runat="server" ImageUrl="~/Admin&Staff/HOME.jpeg"  width="100%" height="450px"/>
                    <div class="banner-text">
                    <h1>Savor & Skill</h1>
                    </div>
                </div>
    </header>
               

    
        <table style="width:100%;">
            <tr>
                <td>
                    <div class="cat-category">
                        <asp:ImageButton ID="IMGSchedule" runat="server" ImageUrl="../Admin&Staff/Course.jpg" 
                            OnMouseOver="this.src='../Admin&Staff/Course1.jpg'" 
                            OnMouseOut="this.src='../Admin&Staff/Course.jpg'" CssClass="ImageButtonStyle" PostBackUrl="~/Staff/CourseManagement.aspx"/>
                            <br />
                        <h3 style="text-align:center">COURSE</h3>
                            <hr> 
                            </div>


                </td>

                <td>
                    <div class="cat-category">
                    <asp:ImageButton ID="IMGCourse" runat="server" ImageUrl="../Admin&Staff/Schedule.jpg" 
                        OnMouseOver="this.src='../Admin&Staff/Schedule1.jpg'" 
                        OnMouseOut="this.src='../Admin&Staff/Schedule.jpg'" CssClass="ImageButtonStyle" PostBackUrl="~/Staff/ScheduleManagement.aspx"/>
                    <br />
                    <h3 style="text-align:center">SCHEDULE</h3>
                    <hr>    
                        </div>
                    </td>

                    <td>
                        <div class="cat-category">
                        <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="" 
                            OnMouseOver="this.src=''" 
                            OnMouseOut="this.src=''" CssClass="ImageButtonStyle"/>
                            <br />
                        <h3 style="text-align:center"></h3>
                        <hr>    
                            </div>
                        </td>
                  </tr>
        </table>
    
</asp:Content>
