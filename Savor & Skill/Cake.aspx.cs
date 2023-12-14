using System;
using System.Collections.Generic;
using System.EnterpriseServices.CompensatingResourceManager;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace Savor___Skill
{
    public partial class Categories : System.Web.UI.Page
    {
        // Define a class to represent cake details
        public class CakeDetail
        {
            public string Name { get; set; }
            public string Description { get; set; }
            public string Type { get; set; }
        }

        //  list of cake details
        private List<CakeDetail> cakeDetails = new List<CakeDetail>
        {
            new CakeDetail { Name = "Cake 1", Type = "Cake", Description = "This is a mini strawberry towel roll. <br>"  + 
                "Duration: 3 hours<br>" +
                "Time: 5.00pm - 8.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 8/1/2024 or 15/1/2024 (MONDAY)<br>" +
                "Price: RM200.00" + "&nbsp&nbsp<button type= button>Click Me!</button> " },
            new CakeDetail { Name = "Cake 2",Type = "Cake", Description = "This is a Oreo Matcha Cheesecake. <br>" +
                "Duration: 3 hours<br>" +
                "Time: 9.00pm - 12.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 19/2/2024 or 26/2/2024 (MONDAY)<br>" +
                "Price: RM250.00" },
            new CakeDetail { Name = "Cake 3",Type = "Cake", Description = "This is a Retro Strawberry Layer Cake <br>" +
                "Duration: 3 hours<br>" +
                "Time: 1.00pm - 4.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 22/1/2024 or 29/1/2024 (MONDAY)<br>" +
                "Price: RM250.00" },
            new CakeDetail { Name = "Cake 4",Type = "Cake", Description = "This is a Summer square green tea matcha cake<br>" +
                 "Duration: 3 hours<br>" +
                "Time: 9.00pm - 12.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 8/1/2024 or 15/1/2024 (MONDAY)<br>" +
                "Price: RM250.00" },
            new CakeDetail { Name = "Cake 5",Type = "Cake", Description = "This is a Peach Crispy Cake Roll<br>" +
                "Duration: 3 hours<br>" +
                "Time: 5.00pm - 8.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 22/1/2024 or 29/1/2024 (MONDAY)<br>" +
                "Price: RM260.00" },
            new CakeDetail { Name = "Cake 6",Type = "Cake", Description = "This is a Matcha Basque cheesecake<br>"  +
                "Duration: 3 hours<br>" +
                "Time: 1.00pm - 4.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 8/1/2024 or 15/1/2024 (MONDAY)<br>" +
                "Price: RM260.00" },
            new CakeDetail { Name = "Cake 7",Type = "Cake", Description = "This is a Strawberry sandwich nude cake<br>"  +
                 "Duration: 3 hours<br>" +
                "Time: 1.00pm - 4.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 19/2/2024 or 26/2/2024 (MONDAY)<br>" +
                "Price: RM230.00" },
            new CakeDetail { Name = "Cake 8",Type = "Cake", Description = "This is a Sweet and sour blueberry hug rolls<br>" +
                 "Duration: 3 hours<br>" +
                "Time: 9.00pm - 12.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 22/1/2024 or 29/1/2024 (MONDAY)<br>" +
                "Price: RM230.00" },
            new CakeDetail { Name = "Cake 9",Type = "Cake", Description = "This is a Fried Taro Cake<br>"  +
                 "Duration: 3 hours<br>" +
                "Time: 5.00pm - 8.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 19/2/2024 or 26/2/2024 (MONDAY)<br>" +
                "Price: RM200.00" },
            
            // Add more cake details as needed
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            // Bind the cake details to the image buttons
            BindCakeDetails();
        }

        protected void BindCakeDetails()
        {
            // Loop through each image button and set the command argument
            foreach (Control control in Page.Master.FindControl("ContentPlaceHolder1").Controls)
            {
                if (control is ImageButton)
                {
                    ImageButton imageButton = (ImageButton)control;

                    // Get the index of the cake detail in the list
                    int index = int.Parse(imageButton.ID.Replace("cakebtn", "")) - 1;

                    // Set the command argument to the index
                    imageButton.CommandArgument = index.ToString();
                    imageButton.Click += new ImageClickEventHandler(cakebtn1_Click);
                }
            }
        }

        protected void cakebtn1_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the index from the command argument
            int index = int.Parse(clickedButton.CommandArgument);

            // Get the cake detail based on the index
            CakeDetail selectedCake = cakeDetails[index];

            // Set the details in the modal content
            Control cakeDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$cakeDetailsContent");
            if (cakeDetailsContent != null && cakeDetailsContent is HtmlGenericControl)
            {
                ((HtmlGenericControl)cakeDetailsContent).InnerHtml = $"<p>{selectedCake.Description}</p>";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }
    }
}
