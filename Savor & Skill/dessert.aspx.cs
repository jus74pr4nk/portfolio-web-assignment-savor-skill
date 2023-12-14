using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;

namespace Savor___Skill
{
    public partial class dessert : System.Web.UI.Page
    {
        // Define a class to represent dessert details
        public class dessertDetail
        {
            public string Name { get; set; }
            public string Description { get; set; }
            public string Type { get; set; }
        }

        //  list of dessert details
        private List<dessertDetail> dessertDetails = new List<dessertDetail>
        {
            new dessertDetail { Name = "dessert 1", Type = "dessert", Description = "This is a chocolate lava cake. <br>"  +
                "Duration: 2 hours<br>" +
                "Time: 10.00am - 12.00pm<br>" +
                "Number of pax: 1 <br>" +
                "Date: 13/1/2024 or 20/1/2024 (SATURDAY)<br>" +
                "Price: RM150.00" },
            new dessertDetail { Name = "dessert 2",Type = "dessert", Description = "This is a oreo cheese mochi . <br>" +
                "Duration: 2 hours<br>" +
                "Time: 1.00pm - 3.00pm<br>" +
                "Number of pax: 1  <br>" +
                "Date: 27/2/2024 or 3/2/2024 (SATURDAY)<br>" +
                "Price: RM150.00" },
            new dessertDetail { Name = "dessert 3",Type = "dessert", Description = "This is a smol flower tart <br>" +
                "Duration: 2 hours<br>" +
                "Time: 4.00pm - 6.00pm<br>" +
                "Number of pax: 1 <br>" +
                "Date: 27/2/2024 or 3/2/2024 (SATURDAY)<br>" +
                "Price: RM200.00" },
            new dessertDetail { Name = "dessert 4",Type = "dessert", Description = "This is a pumpkin sweet rice pancake<br>" +
                "Duration: 2 hours<br>" +
                "Time: 10.00am - 12.00pm<br>" +
                "Number of pax: 1 <br>" +
                "Date: 27/2/2024 or 3/2/2024 (SATURDAY)<br>" +
                "Price: RM200.00" },
            new dessertDetail { Name = "dessert 5",Type = "dessert", Description = "This is a itali churros<br>" +
                "Duration: 2 hours<br>" +
                "Time: 1.00pm - 3.00pm<br>" +
                "Number of pax: 1 <br>" +
                "Date: 13/1/2024 or 20/1/2024 (SATURDAY)<br>" +
                "Price: RM210.00" },
            new dessertDetail { Name = "dessert 6",Type = "dessert", Description = "This is a cream puff<br>"  +
                "Duration: 2 hours<br>" +
                "Time: 4.00pm - 6.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 13/1/2024 or 20/1/2024 (SATURDAY)<br>" +
                "Price: RM210.00" },
            
            // Add more dessert details as needed
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            // Bind the dessert details to the image buttons
            BinddessertDetails();
        }

        protected void BinddessertDetails()
        {
            // Loop through each image button and set the command argument
            foreach (Control control in Page.Master.FindControl("ContentPlaceHolder1").Controls)
            {
                if (control is ImageButton)
                {
                    ImageButton imageButton = (ImageButton)control;

                    // Get the index of the dessert detail in the list
                    int index = int.Parse(imageButton.ID.Replace("dessertbtn", "")) - 1;

                    // Set the command argument to the index
                    imageButton.CommandArgument = index.ToString();
                    imageButton.Click += new ImageClickEventHandler(dessertbtn1_Click);
                }
            }
        }

        protected void dessertbtn1_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the index from the command argument
            int index = int.Parse(clickedButton.CommandArgument);

            // Get the dessert detail based on the index
            dessertDetail selecteddessert = dessertDetails[index];

            // Set the details in the modal content
            Control dessertDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$dessertDetailsContent");
            if (dessertDetailsContent != null && dessertDetailsContent is HtmlGenericControl)
            {
                ((HtmlGenericControl)dessertDetailsContent).InnerHtml = $"<p>{selecteddessert.Description}</p>";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }
    }
}
