using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace Savor___Skill
{
    public partial class SideDish : System.Web.UI.Page
    {
        // Define a class to represent SideDish details
        public class SideDishDetail
        {
            public string Name { get; set; }
            public string Description { get; set; }
            public string Type { get; set; }
        }

        //  list of SideDish details
        private List<SideDishDetail> SideDishDetails = new List<SideDishDetail>
        {
            new SideDishDetail { Name = "SideDish 1", Type = "SideDish", Description = "This is a Fried thumb buns. <br>"  +
                "Duration: 2 hours<br>" +
                "Time: 10.00am - 12.00pm<br>" +
                "Number of pax: 1  <br>" +
                "Date: 23/2/2024 or 2/3/2024 (FRIDAY)<br>" +
                "Price: RM200.00" },
            new SideDishDetail { Name = "SideDish 2",Type = "SideDish", Description = "This is a Golden Potato and Shrimp Balls. <br>" +
                "Duration: 2 hours<br>" +
                "Time: 4.00pm - 6.00pm<br>" +
                "Number of pax: 1 <br>" +
                "Date: 12/1/2024 or 19/1/2024 (FRIDAY)<br>" +
                "Price: RM250.00" },
            new SideDishDetail { Name = "SideDish 3",Type = "SideDish", Description = "This is a Crispy fried salmon <br>" +
                "Duration: 2 hours<br>" +
                "Time: 1.00pm - 3.00pm<br>" +
                "Number of pax: 1 <br>" +
                "Date: 26/1/2024 or 2/2/2024 (FRIDAY)<br>" +
                "Price: RM250.00" },
            new SideDishDetail { Name = "SideDish 4",Type = "SideDish", Description = "This is a Japanese croquette<br>" +
                 "Duration: 2 hours<br>" +
                "Time: 10.00pm - 12.00pm<br>" +
                "Number of pax: 1 <br>" +
                "Date: 12/1/2024 or 19/1/2024 (FRIDAY)<br>" +
                "Price: RM250.00" },
            new SideDishDetail { Name = "SideDish 5",Type = "SideDish", Description = "This is a Egg Golden Ball<br>" +
                "Duration: 2 hours<br>" +
                "Time: 1.00pm - 3.00pm<br>" +
                "Number of pax: 1 <br>" +
                "Date: 23/2/2024 or 2/3/2024 (FRIDAY)<br>" +
                "Price: RM260.00" },
            new SideDishDetail { Name = "SideDish 6",Type = "SideDish", Description = "This is a Crispy sweet potato balls<br>"  +
                "Duration: 2 hours<br>" +
                "Time: 4.00pm - 6.00pm<br>" +
                "Number of pax: 1  <br>" +
                "Date: 23/2/2024 or 2/3/2024 (FRIDAY)<br>" +
                "Price: RM260.00" },
            new SideDishDetail { Name = "SideDish 7",Type = "SideDish", Description = "This is a chess hotdog<br>"  +
                 "Duration: 3 hours<br>" +
                "Time: 10.00am - 12.00pm<br>" +
                "Number of pax: 1 <br>" +
                "Date: 26/1/2024 or 2/2/2024 (FRIDAY)<br>" +
                "Price: RM230.00" },
            new SideDishDetail { Name = "SideDish 8",Type = "SideDish", Description = "This is a Crispy Fried milk<br>" +
                 "Duration: 2 hours<br>" +
                "Time: 1.00pm - 3.00pm<br>" +
                "Number of pax: 1  <br>" +
                "Date: 12/1/2024 or 19/1/2024 (FRIDAY)<br>" +
                "Price: RM230.00" },
            new SideDishDetail { Name = "SideDish 9",Type = "SideDish", Description = "Takoyaki<br>"  +
                 "Duration: 2 hours<br>" +
                "Time: 10.00am - 12.00pm<br>" +
                "Number of pax: 1  <br>" +
                "Date: 26/1/2024 or 2/2/2024 (FRIDAY)<br>" +
                "Price: RM200.00" },
            
            // Add more SideDish details as needed
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            // Bind the SideDish details to the image buttons
            BindSideDishDetails();
        }

        protected void BindSideDishDetails()
        {
            // Loop through each image button and set the command argument
            foreach (Control control in Page.Master.FindControl("ContentPlaceHolder1").Controls)
            {
                if (control is ImageButton)
                {
                    ImageButton imageButton = (ImageButton)control;

                    // Get the index of the SideDish detail in the list
                    int index = int.Parse(imageButton.ID.Replace("SideDishbtn", "")) - 1;

                    // Set the command argument to the index
                    imageButton.CommandArgument = index.ToString();
                    imageButton.Click += new ImageClickEventHandler(SideDishbtn1_Click1);
                }
            }
        }

        protected void SideDishbtn1_Click1(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the index from the command argument
            int index = int.Parse(clickedButton.CommandArgument);

            // Get the SideDish detail based on the index
            SideDishDetail selectedSideDish = SideDishDetails[index];

            // Set the details in the modal content
            Control SideDishDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$SideDishDetailsContent");
            if (SideDishDetailsContent != null && SideDishDetailsContent is HtmlGenericControl)
            {
                ((HtmlGenericControl)SideDishDetailsContent).InnerHtml = $"<p>{selectedSideDish.Description}</p>";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }

        
    }
}
