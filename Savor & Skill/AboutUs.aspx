<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="Savor___Skill.AboutUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .Font h1,h2, h3, h4 {
            color: #FF4081; 
            font-family: 'YourFont', sans-serif;
        }

        .Font{
            padding-top: 20px;
        }

        p {
            font-size: 16px;
            line-height: 1.6;
            color: #555;
        }

        li{
            font-size: 16px;
            line-height: 1.6;
            color: #555;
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

        .right{
            width: 463px;
            
        }

        .left {
            width: 544px;
            text-align:right;
        }
        .middle {
            width: 155px;
        }
        
        .auto-style6 {
            width: 463px;
            height: 29px;
        }
        .auto-style7 {
            width: 155px;
            height: 29px;
        }
        .auto-style8 {
            width: 544px;
            height: 29px;
        }

        .Experience{
            color: #FF4081;
            text-align:left;
        } 

        .Experience hr{
            background: #CCCCFF;
            height: 3px;
            border: 0;
            text-align: left;
            width: 20%; 
            margin: 0;
        }
        
    </style>
    <div class="Font">
        <br />
    <h1 style="text-align:center;">Welcome to Savor &amp; Skill</h1>
    <p>
        <table style="width:100%;">
            <tr>
                <td class="left" >At Savor &amp; Skill, we are passionate about the art of baking and cooking. With 10 years of experience, we have been delighting taste buds and empowering aspiring chefs to discover the joy of creating delectable masterpieces in the kitchen.
    </td>
                <td class="middle">&nbsp;</td>
                <td class="right">
                    <asp:Image ID="AboutUsImg1" runat="server" ImageUrl="~/recipe/HomePageImg/Home2.png" Height="250px"   />
                </td>
            </tr>
        </table>
    </p>
        <br/>    
        <h2 style="text-align:center;">Our Story</h2>
    <p>
        <table style="width:100%;">
            <tr>
                <td class="auto-style6">
                    <asp:Image ID="AboutUsImg2" runat="server" Height="250px" ImageUrl="~/recipe/HomePageImg/AboutUs2.jpg" CssClass="ImgAboutUs" ImageAlign="Right" />
                </td>
                <td class="auto-style7"></td>
                <td class="auto-style8">Founded with a vision to share the secrets of culinary excellence, Savor &amp; Skill has been a culinary haven since 2003. Over the years, we have evolved and grown, turning our kitchen into a place where creativity and expertise converge.
    </td>
                
            </tr>
            </table>
    </p>

    <br />
        <h2 style="text-align:center;">The Savor &amp; Skill Experience</h2>
        <p>&nbsp;</p>

        <div class="Experience">
    <h3>In-Person Classes</h3>
        <hr />
        <table style="width:100%;">
            <tr>
                <td class="left">
                    <p style="text-align:right;">
        Our physical classes provide an immersive experience that goes beyond recipes. We believe in the power of hands-on learning, where you can feel the texture of the dough, smell the aroma of freshly baked goods, and interact with fellow enthusiasts.
    </p>

    </td>
                <td class="middle">&nbsp;</td>
                <td class="right">
                    <asp:Image ID="AboutUsImg3" runat="server" Height="250px" ImageUrl="~/recipe/HomePageImg/Home1.png" />
                </td>
            </tr>
        </table>
        <br />
    <h3 >Online Classes (During MCO)</h3>
        <hr />
        <table style="width:100%;">
            <tr>
                <td class="auto-style6">
                    <asp:Image ID="AboutUsImg4" runat="server" Height="250px" ImageAlign="Right" ImageUrl="~/recipe/HomePageImg/AboutUs3.jpg" />
                </td>
                <td class="auto-style7"></td>
                <td class="auto-style8">
    <p>
        Adapting to the changing times, we understand the importance of flexibility. During Movement Control Order (MCO) or when circumstances demand, we seamlessly transition to online classes. Our virtual kitchen becomes a space where you can learn, connect, and hone your skills from the comfort of your home.
    </p>

    </td>
                
            </tr>
            </table>
        <br />
    <h3 >Meet Our Expert Instructors</h3>
        <hr />

            </div>
        <table style="width:100%;">
            <tr>
                <td class="left">
    <p style="text-align:right;">
        Behind every great course is an even greater instructor. Our team of experienced chefs brings a wealth of knowledge and a dash of inspiration to every class. They are not just teachers; they are mentors who guide you through the intricacies of the culinary world.
    </p>

    </td>
                <td class="middle">&nbsp;</td>
                <td class="right">
                    <asp:Image ID="AboutUsImg5" runat="server" Height="250px" ImageUrl="~/recipe/HomePageImg/AboutUs4.png" />
                </td>
            </tr>
        </table>
        <br />
    <h2 style="text-align:center;">What Sets Us Apart</h2>
    <ul>
        <li>
            <h4><i class="fas fa-hands"></i> Hands-On Learning:</h4> Whether in-person or online, we believe in learning by doing. Our courses are designed to let you roll up your sleeves and dive into the world of flavors.
        </li>
        <li>
            <h4><i class="fas fa-book"></i> Tailored Courses:</h4> From beginner basics to advanced techniques, our courses cater to all skill levels. Discover your culinary passion at your own pace.
        </li>
        <li>
            <h4><i class="fas fa-users"></i> Community and Connection:</h4> Join a community of like-minded individuals who share your love for baking and cooking. Our classes foster a sense of camaraderie that extends beyond the kitchen.
        </li>
    </ul>

        <br />
    <h2 style="text-align:center;">Let's Cook Up Something Extraordinary Together!</h2>
        <table style="width:100%;">
            <tr>
                <td class="auto-style6">
                    <asp:Image ID="AboutUsImg6" runat="server" Height="250px" ImageAlign="Right" ImageUrl="~/recipe/HomePageImg/AboutUs5.jpg" />
                </td>
                <td class="auto-style7"></td>
                <td class="auto-style8">
    <p>
        Embark on a culinary journey with Savor &amp; Skill. Whether you're a baking enthusiast or aspiring chef, we have the perfect course for you. Join us and unlock the secrets to creating culinary masterpieces that will leave a lasting impression.
    </p>
    <p>
        Ready to get started? Browse our courses and take the first step towards unleashing your culinary creativity!
    </p>
    </td>
                
            </tr>
            </table>
        <br />
    <p>
        <asp:Button ID="Button1" runat="server" CssClass="explore-button" OnClick="Button1_Click" Text="Explore Courses" PostBackUrl="~/Homepage.aspx" />
    </p>
        </div>
</asp:Content>
