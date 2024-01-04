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
using static Savor___Skill.cookie;

namespace Savor___Skill
{
    public partial class Categories : System.Web.UI.Page
    {  // Define a class to represent cake details
        public class CakeDetail
        {
            public string CourseID { get; set; }
            public string Name { get; set; }
            public string Description { get; set; }
            public List<string> Dates { get; set; } = new List<string>(); 
            public string Time { get; set; }
            public List<string> Teacher { get; set; } = new List<string>();
            public decimal Price { get; set; }
            public CakeDetail()
            {
                Dates = new List<string>();
                Teacher = new List<string>();
            }
        }

        // List to store CakeDetail objects
        private List<CakeDetail> cakeDetails;
        protected void Page_Load(object sender, EventArgs e)
        {
            // Initialize and bind cake details only on the first page load
            if (!IsPostBack)
            {
                cakeDetails = GetCakeDetailsFromDatabase();
                //Step 2 -> Assign the content of cakeDetails into the session variable

                // Store cakeDetails in session
                Session["CakeDetails"] = cakeDetails;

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
               "JOIN Schedule ON Course.courseID = Schedule.courseID " +  
               "WHERE Course.category = 'Cake'";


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
                                CakeDetail cakeDetail;

                                // Check if the CakeDetail for the current CourseID already exists
                                if (cakeDetails.Any(c => c.CourseID == reader["courseID"].ToString()))
                                {
                                    // If it exists, reuse the existing CakeDetail
                                    cakeDetail = cakeDetails.First(c => c.CourseID == reader["courseID"].ToString());
                                }
                                else
                                {
                                    // If it doesn't exist, create a new CakeDetail
                                    cakeDetail = new CakeDetail
                                    {
                                        CourseID = reader["courseID"].ToString(),
                                        Name = reader["foodName"].ToString(),
                                        Description = reader["courseDescription"].ToString(),
                                        Time = reader["courseTime"].ToString(),
                                        Price = Convert.ToDecimal(reader["coursePrice"])
                                    };

                                    // Add the new CakeDetail to the list
                                    cakeDetails.Add(cakeDetail);
                                }

                                // Convert the date to the desired format
                                DateTime courseDate = Convert.ToDateTime(reader["courseDate"]);
                                string formattedDate = courseDate.ToString("dd/MM/yyyy");

                                // Add the formatted date to the list
                                cakeDetail.Dates.Add(formattedDate);

                                // Add the teacher to the list
                                cakeDetail.Teacher.Add(reader["courseTeacher"].ToString());

                                // Print debug information
                                Debug.WriteLine($"Retrieved CourseID from database: {cakeDetail.CourseID}");
                                Debug.WriteLine($"Formatted Date: {formattedDate}");
                                Debug.WriteLine($"Dates list count: {cakeDetail.Dates.Count}");
                                Debug.WriteLine($"Teachers list count: {cakeDetail.Teacher.Count}");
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
     //   private List<CakeDetail> GetCakeDetailsFromSession()
    //    {
            // Retrieve cakeDetails from session
    //       return Session["CakeDetails"] as List<CakeDetail>;  
    //    }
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
                ContentPlaceHolder container = Page.Master.FindControl("ContentPlaceHolder1") as ContentPlaceHolder;
                if (container != null)
                {
                    ImageButton imageButton = container.FindControl(imageButtonID) as ImageButton;


                    if (imageButton != null)
                    {
                        // Set the command argument to the CourseID
                        imageButton.CommandArgument = cakeDetails[i].CourseID;

                        // Wire up the event handler
                        imageButton.Click += new ImageClickEventHandler(cakebtn_Click);

                        Debug.WriteLine($"Database CourseID: {cakeDetails[i].CourseID}, Button CourseID: {imageButton.CommandArgument}");
                    }
                    else
                    {
                        Debug.WriteLine($"ImageButton with ID {imageButtonID} was not found.");
                    }
                }
                else
                {
                    Debug.WriteLine($"Container with ID ContentPlaceHolder1 was not found in the master page.");
                }
            }
        }

        private void DisplayCakeDetails(CakeDetail selectedCake)
        {
            // Set the details in the modal content
            Control cakeDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$cakeDetailsContent");
            if (cakeDetailsContent != null && cakeDetailsContent is HtmlGenericControl)
            {
                // Join the list of dates into a comma-separated string
                string dates = string.Join(" or ", selectedCake.Dates);
                string Teachers = string.Join(" or ", selectedCake.Teacher);

                ((HtmlGenericControl)cakeDetailsContent).InnerHtml =
                    $"<p>{selectedCake.Name}</p>" +
                    $"<p>{selectedCake.Description}</p>" +
                    $"<p>Dates: {dates}</p>" +  
                    $"<p>Time: {selectedCake.Time}</p>" +
                    $"<p>Teacher: {Teachers}</p>" +
                    $"<p>Price(RM): {selectedCake.Price}</p>" + 
                    $"<button type= 'button' class='booking_button' onclick='redirectToBookingPage()'> Register now</button> ";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }


        protected void cakebtn_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the CourseID from the command argument
            string courseID = clickedButton.CommandArgument;

            // Retrieve cakeDetails from session
            List<CakeDetail> cakeDetails = Session["CakeDetails"] as List<CakeDetail>;

            if (cakeDetails != null)
            {
                // Print debug information
                Debug.WriteLine($"CakeDetails count in session: {cakeDetails.Count}");

                // Print the CourseID being searched
                Debug.WriteLine($"Searching for CourseID: {courseID}");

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
                    Debug.WriteLine($"Cake not found for CourseID: {courseID}");

                    // Display an alert message using JavaScript
                    ScriptManager.RegisterStartupScript(this, GetType(), "CakeNotFoundAlert", "alert('Cake not found. Please try again.');", true);
                }
            }
            else
            {
                // Debug statement to check if cakeDetails is null
                Debug.WriteLine("CakeDetails is null in session");

                // Handle the case where cakeDetails is null
                // (e.g., display an error message or take appropriate action)
                ScriptManager.RegisterStartupScript(this, GetType(), "CakeNotFoundAlert", "alert('Cake not found.');", true);
            }
        }
    }
}