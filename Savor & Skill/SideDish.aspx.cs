using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using static Savor___Skill.Categories;
using static Savor___Skill.dessert;

namespace Savor___Skill
{
    public partial class SideDish : System.Web.UI.Page
    {
        // Define a class to represent SideDish details
        public class SideDishDetail
        {
            public string CourseID { get; set; }
            public string Name { get; set; }
            public string Description { get; set; }
            public List<string> Dates { get; set; } = new List<string>();
            public string Time { get; set; }
            public List<string> Teacher { get; set; } = new List<string>();
            public decimal Price { get; set; }
            public SideDishDetail()
            {
                Dates = new List<string>();
                Teacher = new List<string>();
            }
        }

        // List to store SideDishDetail objects
        private List<SideDishDetail> SideDishDetails;
        protected void Page_Load(object sender, EventArgs e)
        {
            // Initialize and bind SideDish details only on the first page load
            if (!IsPostBack)
            {
                SideDishDetails = GetSideDishDetailsFromDatabase();
                //Step 2 -> Assign the content of SideDishDetails into the session variable

                // Store SideDishDetails in session
                Session["SideDishDetails"] = SideDishDetails;

                BindCakeDetails();
            }
        }
        private List<SideDishDetail> GetSideDishDetailsFromDatabase()
        {
            // Assuming you have a connection string in your web.config
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;

            // SQL query to join Course and Schedule tables and include the courseID
            string query = "SELECT Course.courseID, Course.foodName, Course.courseDescription, Course.coursePrice, " +
               "Schedule.courseDate, Schedule.courseTime, Schedule.courseTeacher " +
               "FROM Course " +
               "JOIN Schedule ON Course.courseID = Schedule.courseID " +  // Add space here
               "WHERE Course.category = 'Side Dish'";


            // List to store SideDishDetail objects
            List<SideDishDetail> SideDishDetails = new List<SideDishDetail>();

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
                                SideDishDetail SideDishDetail;

                                // Check if the SideDishDetail for the current CourseID already exists
                                if (SideDishDetails.Any(c => c.CourseID == reader["courseID"].ToString()))
                                {
                                    // If it exists, reuse the existing SideDishDetail
                                    SideDishDetail = SideDishDetails.First(c => c.CourseID == reader["courseID"].ToString());
                                }
                                else
                                {
                                    // If it doesn't exist, create a new SideDishDetail
                                    SideDishDetail = new SideDishDetail
                                    {
                                        CourseID = reader["courseID"].ToString(),
                                        Name = reader["foodName"].ToString(),
                                        Description = reader["courseDescription"].ToString(),
                                        Time = reader["courseTime"].ToString(),
                                      
                                        Price = Convert.ToDecimal(reader["coursePrice"])
                                    };

                                    // Add the new SideDishDetail to the list
                                    SideDishDetails.Add(SideDishDetail);
                                }

                                // Convert the date to the desired format
                                DateTime courseDate = Convert.ToDateTime(reader["courseDate"]);
                                string formattedDate = courseDate.ToString("dd/MM/yyyy");

                                // Add the formatted date to the list
                                SideDishDetail.Dates.Add(formattedDate);

                                // Add the teacher to the list
                                SideDishDetail.Teacher.Add(reader["courseTeacher"].ToString());

                                // Print debug information
                                Debug.WriteLine($"Retrieved CourseID from database: {SideDishDetail.CourseID}");
                                Debug.WriteLine($"Formatted Date: {formattedDate}");
                                Debug.WriteLine($"Dates list count: {SideDishDetail.Dates.Count}");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the exception details for troubleshooting
                System.Diagnostics.Debug.WriteLine($"Error in GetSideDishDetailsFromDatabase: {ex.Message}");
            }

            return SideDishDetails;
        }
        //   private List<CakeDetail> GetCakeDetailsFromSession()
        //    {
        // Retrieve cakeDetails from session
        //       return Session["CakeDetails"] as List<CakeDetail>;  
        //    }
        protected void BindCakeDetails()
        {

            // Display the SideDish details in your web form as needed
            DisplaySideDishDetails(SideDishDetails);
        }
        private void DisplaySideDishDetails(List<SideDishDetail> SideDishDetails)
        {
        
            for (int i = 0; i < SideDishDetails.Count; i++)
            {
                // Construct the ID of the ImageButton dynamically
                string imageButtonID = "SideDishbtn" + (i + 1).ToString();

                // Find the ImageButton using FindControl
                ContentPlaceHolder container = Page.Master.FindControl("ContentPlaceHolder1") as ContentPlaceHolder;
                if (container != null)
                {
                    ImageButton imageButton = container.FindControl(imageButtonID) as ImageButton;


                    if (imageButton != null)
                    {
                        // Set the command argument to the CourseID
                        imageButton.CommandArgument = SideDishDetails[i].CourseID;

                        // Wire up the event handler
                        imageButton.Click += new ImageClickEventHandler(SideDishbtn_Click);

                        Debug.WriteLine($"Database CourseID: {SideDishDetails[i].CourseID}, Button CourseID: {imageButton.CommandArgument}");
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

        private void DisplaySideDishDetails(SideDishDetail selectedSideDish)
        {
            // Set the details in the modal content
            Control SideDishDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$SideDishDetailsContent");
            if (SideDishDetailsContent != null && SideDishDetailsContent is HtmlGenericControl)
            {
                // Join the list of dates into a comma-separated string
                string dates = string.Join(" or ", selectedSideDish.Dates);
                string Teachers = string.Join(" or ", selectedSideDish.Teacher);

                ((HtmlGenericControl)SideDishDetailsContent).InnerHtml =
                    $"<p>{selectedSideDish.Name}</p>" +
                    $"<p>{selectedSideDish.Description}</p>" +
                    $"<p>Dates: {dates}</p>" +  // Display all dates
                    $"<p>Time: {selectedSideDish.Time}</p>" +
                    $"<p>Teacher: {Teachers}</p>" +
                    $"<p>Price: {selectedSideDish.Price}</p>" +
                    $"<button type= 'button' class='booking_button' onclick='redirectToBookingPage()'> Register now</button> ";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }


        protected void SideDishbtn_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the CourseID from the command argument
            string courseID = clickedButton.CommandArgument;

            // Retrieve SideDishDetails from session
            List<SideDishDetail> SideDishDetails = Session["SideDishDetails"] as List<SideDishDetail>;

            if (SideDishDetails != null)
            {
                // Print debug information
                Debug.WriteLine($"SideDishDetails count in session: {SideDishDetails.Count}");

                // Print the CourseID being searched
                Debug.WriteLine($"Searching for CourseID: {courseID}");

                // Find the corresponding SideDish details using LINQ
                SideDishDetail selectedSideDish = SideDishDetails.Find(SideDish => SideDish.CourseID == courseID);

                if (selectedSideDish != null)
                {
                    // Display the SideDish details
                    DisplaySideDishDetails(selectedSideDish);
                }
                else
                {
                    // Display an alert message using JavaScript
                    Debug.WriteLine($"SideDish not found for CourseID: {courseID}");

                    // Display an alert message using JavaScript
                    ScriptManager.RegisterStartupScript(this, GetType(), "SideDishNotFoundAlert", "alert('SideDish not found. Please try again.');", true);
                }
            }
            else
            {
                // Debug statement to check if SideDishDetails is null
                Debug.WriteLine("SideDishDetails is null in session");

                // Handle the case where SideDishDetails is null
                // (e.g., display an error message or take appropriate action)
                ScriptManager.RegisterStartupScript(this, GetType(), "SideDishNotFoundAlert", "alert('SideDish not found.');", true);
            }
        }
    }
}