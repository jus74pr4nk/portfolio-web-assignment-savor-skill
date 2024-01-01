<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Maindish.aspx.cs" Inherits="Savor___Skill.maindish" %>

 <asp:content id="content1" contentplaceholderid="contentplaceholder1" runat="server">
     <table style="width:100%;">
         <tr>
             <td class="auto-style17">
                <div class="image-container">
                   <asp:imagebutton id="maindishbtn1" runat="server" imageurl="recipe/main dish/main dish1.jpg" cssclass="auto-style6" height="270px" width="291px" OnClick="maindishbtn_Click" />
                    <div class="image-overlay">
                     maindish 1
                    </div>
                </div></td>               
             <td class="auto-style16">
                <div class="image-container">
                  <asp:imagebutton id="maindishbtn2" runat="server" imageurl="recipe/main dish/main dish2.jpg" cssclass="auto-style6" height="270px" width="291px" OnClick="maindishbtn_Click"/>
                  <div class="image-overlay">
                     maindish 2
                </div>
             </div></td>
             <td class="auto-style18">
                 <div class="image-container">
                 <asp:imagebutton id="maindishbtn3" runat="server" imageurl="recipe/main dish/main dish3.jpg" cssclass="auto-style6" height="270px" width="291px" OnClick="maindishbtn_Click"/>
                 <div class="image-overlay">
                     maindish 3
                </div>
             </div></td>
         </tr>
         <tr>
              <td class="auto-style17">
                 <div class="image-container">
                 <asp:imagebutton id="maindishbtn4" runat="server" imageurl="recipe/main dish/main dish4.jpg" cssclass="auto-style6" height="270px" width="291px" OnClick="maindishbtn_Click"/>
                 <div class="image-overlay">
                      maindish 4
                 </div>
                 </div></td>               
              <td class="auto-style16">
                 <div class="image-container">
                 <asp:imagebutton id="maindishbtn5" runat="server" imageurl="recipe/main dish/main dish5.jpg" cssclass="auto-style6" height="270px" width="291px" OnClick="maindishbtn_Click"/>
                 <div class="image-overlay">
                      maindish 5
                 </div>
                 </div></td>
              <td class="auto-style18">
                 <div class="image-container">
                 <asp:imagebutton id="maindishbtn6" runat="server" imageurl="recipe/main dish/main dish6.jpg" cssclass="auto-style6" height="270px" width="291px" OnClick="maindishbtn_Click"/>
                 <div class="image-overlay">
                      maindish 6
                 </div>
                 </div></td>
         </tr>

     </table>
                     <!-- Modal Popup for dessert Details -->
    <div id="maindishDetailsModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeDetailsModal()">&times;</span>
            <div id="maindishDetailsContent" runat="server" ClientIDMode="Static">
              
            </div>
        </div>
    </div>



 </asp:content>
<asp:content id="content2" runat="server" contentplaceholderid="head">
    <style type="text/css">
        .auto-style6 {
            margin-left: 97px;
            margin-right: 0px;
            margin-top: 25px;
        }
       
        .auto-style16 {
            width: 512px;
            height: 239px;
        }

        .auto-style17 {
            width: 512px;
            height: 239px;
        }

        .auto-style18 {
            width: 512px;
            height: 239px;
        }

         .image-container {
            position: relative;
            overflow: hidden;
            margin-bottom: 20px;
            margin-top:20px;
         }

        .image-overlay {
           margin-left: 97px;
           margin-right: 0px;
           margin-top: 25px;
           position: absolute;
           bottom: 2%;      
           width: 270px;
           height: 40%;
           color: #FFFBE4; 
           font-size: 18px;
           font-weight: bold;
           opacity: 0;
           transition: opacity 0.3s ease;
           background: rgba(255, 179, 217, 0.5); 
           padding: 10px;
           text-align: center;
           line-height: 5; 
        }

        .image-container:hover .image-overlay {
            opacity: 1;
        }
        .auto-style19 {
            position: absolute;
            bottom: 400%;
            left: 20%;
            width: 56%;
            height: 40%;
            color: grey;
            font-size: 18px;
            font-weight: bold;
            opacity: 0;
            transition: opacity 0.3s ease;
            padding: 10px;
            text-align: center;
            line-height: 5; /* Adjust line-height for vertical centering */
        }

        /* Styles for the Modal Popup */
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgb(0,0,0);
            background-color: rgba(0,0,0,0.7);
        }

        .modal-content {
            position: relative;
            background-color: #fefefe;
            margin: 15% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 80%;
        }

        .close {
            position: absolute;
            top: 0;
            right: 0;
            padding: 10px;
            font-size: 20px;
            cursor: pointer;
        }

        .booking_button {
            position: absolute;
            bottom: 10px;
            right: 10px;
            padding: 10px; 
            background-color: #4CAF50; 
            color: white; 
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

    </style>

<script type="text/javascript">
    // Function to show the maindish Details Modal
    function showDetails() {
        // Get the modal
        var modal = document.getElementById('maindishDetailsModal');

        // Get the content container
        var modalContent = document.getElementById('maindishDetailsContent');

        // Display the modal if the content container is found
        if (modalContent) {
            modal.style.display = 'block';
        } else {
            console.error('maindishDetailsContent not found.');
        }
    }

    function redirectToBookingPage() {
        // Assuming "BookingPage.aspx" is the desired booking page
        window.location.href = 'EnrollCourse.aspx';
    }

    // Function to close the maindish Details Modal
    function closeDetailsModal() {
        // Get the modal
        var modal = document.getElementById('maindishDetailsModal');

        // Hide the modal
        modal.style.display = 'none';
    }
</script>


        
</asp:Content>
