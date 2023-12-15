using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Diagnostics;
using System.EnterpriseServices.CompensatingResourceManager;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using static Savor___Skill.Categories;

namespace Savor___Skill
{
    public partial class Categories : System.Web.UI.Page
    {  // Define a class to represent cake details
        public class CakeDetail
        {
            public string CourseID { get; set; }
            public string Name { get; set; }
            public string Description { get; set; }
            public string Duration { get; set; }
            public string Date { get; set; }
            public string Time { get; set; }
            public string Teacher { get; set; }
            public decimal Price { get; set; }
        }

        // List to store CakeDetail objects
        private List<CakeDetail> cakeDetails;
        //Step 1 -> Declare Session Variable

        protected void Page_Load(object sender, EventArgs e)
        {
            // Initialize and bind cake details only on the first page load
            if (!IsPostBack)
            {
                cakeDetails = GetCakeDetailsFromDatabase();
                //Step 2 -> Assign the content of cakeDetails into the session variable

                BindCakeDetails();
            }
        }

        private List<CakeDetail> GetCakeDetailsFromDatabase()
        {
            // Assuming you have a connection string in your web.config
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;

            // SQL query to join Course and Schedule tables and include the courseID
            string query = "SELECT Course.courseID, Course.foodName, Course.courseDescription, Course.coursePrice, " +
                           "Schedule.courseDate, Schedule.courseTime, Schedule.courseTeacher " +
                           "FROM Course " +
                           "JOIN Schedule ON Course.courseID = Schedule.courseID";

            // List to store CakeDetail objects
            List<CakeDetail> cakeDetails = new List<CakeDetail>();

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        connection.Open();

                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                CakeDetail cakeDetail = new CakeDetail
                                {
                                    CourseID = reader["courseID"].ToString(),
                                    Name = reader["foodName"].ToString(),
                                    Description = reader["courseDescription"].ToString(),
                                    Duration = "3 hours", // Assuming a default duration
                                    Date = reader["courseDate"].ToString(),
                                    Time = reader["courseTime"].ToString(),
                                    Teacher = reader["courseTeacher"].ToString(),
                                    Price = Convert.ToDecimal(reader["coursePrice"])
                                };

                                cakeDetails.Add(cakeDetail);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the exception details for troubleshooting
                System.Diagnostics.Debug.WriteLine($"Error in GetCakeDetailsFromDatabase: {ex.Message}");
            }

            return cakeDetails;  
        }




        protected void BindCakeDetails()
        {
          
            // Display the cake details in your web form as needed
            DisplayCakeDetails(cakeDetails);
        }

        private void DisplayCakeDetails(List<CakeDetail> cakeDetails)
        {
            // Assuming you have ImageButtons with IDs like cakebtn1, cakebtn2, ...
            for (int i = 0; i < cakeDetails.Count; i++)
            {
                // Construct the ID of the ImageButton dynamically
                string imageButtonID = "cakebtn" + (i + 1).ToString();

                // Find the ImageButton using FindControl
                ImageButton imageButton = Page.FindControl(imageButtonID) as ImageButton;

                if (imageButton != null)
                {
                    // Set the command argument to the CourseID
                    imageButton.CommandArgument = cakeDetails[i].CourseID;

                    // Wire up the event handler
                    imageButton.Click += new ImageClickEventHandler(cakebtn1_Click);

                    Debug.WriteLine($"Database CourseID: {cakeDetails[i].CourseID}, Button CourseID: {imageButton.CommandArgument}");
                }
            }
        }


        private void DisplayCakeDetails(CakeDetail selectedCake)
        {
            // Set the details in the modal content
            Control cakeDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$cakeDetailsContent");
            if (cakeDetailsContent != null && cakeDetailsContent is HtmlGenericControl)
            {
                ((HtmlGenericControl)cakeDetailsContent).InnerHtml =
                    $"<p>{selectedCake.Description}</p>" +
                    $"<p>Duration: {selectedCake.Duration}</p>" +
                    $"<p>Date: {selectedCake.Date}</p>" +
                    $"<p>Time: {selectedCake.Time}</p>" +
                    $"<p>Teacher: {selectedCake.Teacher}</p>" +
                    $"<p>Price: {selectedCake.Price}</p>";

            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }

        protected void cakebtn1_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the CourseID from the command argument
            string courseID = clickedButton.CommandArgument;

            // Ensure cakeDetails is not null
            if (cakeDetails.Count != 0)
            {
                // Find the corresponding cake details using LINQ
                CakeDetail selectedCake = cakeDetails.Find(cake => cake.CourseID == courseID);


                if (selectedCake != null)
                {
                    // Display the cake details
                    DisplayCakeDetails(selectedCake);
                }
                else
                {
                    // Display an alert message using JavaScript
                    ScriptManager.RegisterStartupScript(this, GetType(), "CakeNotFoundAlert", "alert('Cake not found. Please try again.');", true);
                }
            }
            else
            {
                // Handle the case where cakeDetails is null
                ScriptManager.RegisterStartupScript(this, GetType(), "CakeNotFoundAlert", "alert('Cake not found.');", true);
            }
        }
    }
}