<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Course.aspx.cs" Inherits="Savor___Skill.Course" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
 
        .course-container table {
            width: 100%;
            border-collapse: collapse;
            text-align:center;
        }

     
        .course-item {
            border: 1px solid #ddd;
            padding: 16px;
            padding-top:30px;
            text-align: center; 
            color: #333;
            background-color: #fff;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            transition: background-color 0.3s ease;
            position: relative; 
            width: calc(25% - 20px);
            margin:10px;
            max-width: 420px;
            margin-left:15px;
            
}

       
        .coursehead {
            background-color: #FF99CC;
            font-weight: bold;
            text-align: center;
            color: #FFFBE4;
        }

        .Enroll{
            font-family:sans-serif;
        }

        .coursebody {
            border: 1px solid #ddd;
            background-color: #CCCCFF;
            width: 465px;
            display:block;
            justify-content:space-between;
        }

        .food-name {
            position: absolute;
            top: 0px; 
            left: 0;
            right: 0;
            text-align: center;
            font-weight: bold; 
            font-size:20px;
        }

        .Title {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: #345C75;
            font-family: sans-serif;
            padding-bottom: 30px;
        }

        .Title h2 {
            
           font-size: 50px;
        }

        hr{
            background: #345C75;
            height: 5px;
            border:0;
            margin:15px auto;
            width: 60%;
        }
        


    </style>
    <div class="Enroll">
    <div class="Title"> 
        <h2>COURSES</h2>
        <hr> 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Label ID="lblempty" runat="server" ForeColor="Red"></asp:Label>
    </div>
    
<table class="course-container" runat="server" id="courseTable">
   
</table>
        </div>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="head">
    
</asp:Content>
