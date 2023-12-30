using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using static Savor___Skill.Categories;
using System.Data.SqlClient;
using System.Diagnostics;

namespace Savor___Skill
{
    public partial class dessert : System.Web.UI.Page
    {
        // Define a class to represent dessert details
        public class dessertDetail
        {
            public string CourseID { get; set; }
            public string Name { get; set; }
            public string Description { get; set; }
            public List<string> Dates { get; set; } = new List<string>();
            public string Time { get; set; }
            public List<string> Teacher { get; set; } = new List<string>();
            public decimal Price { get; set; }
            public dessertDetail()
            {
                Dates = new List<string>();
                Teacher = new List<string>();
            }
        }

        // List to store dessertDetail objects
        private List<dessertDetail> dessertDetails;
        protected void Page_Load(object sender, EventArgs e)
        {
            // Initialize and bind dessert details only on the first page load
            if (!IsPostBack)
            {
                dessertDetails = GetdessertDetailsFromDatabase();
                //Step 2 -> Assign the content of dessertDetails into the session variable

                // Store dessertDetails in session
                Session["dessertDetails"] = dessertDetails;

                BindCakeDetails();
            }
        }
        private List<dessertDetail> GetdessertDetailsFromDatabase()
        {
            // Assuming you have a connection string in your web.config
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;

            // SQL query to join Course and Schedule tables and include the courseID
            string query = "SELECT Course.courseID, Course.foodName, Course.courseDescription, Course.coursePrice, " +
             "Schedule.courseDate, Schedule.courseTime, Schedule.courseTeacher " +
             "FROM Course " +
             "JOIN Schedule ON Course.courseID = Schedule.courseID " +  // Add space here
             "WHERE Course.category = 'Dessert'";

            // List to store dessertDetail objects
            List<dessertDetail> dessertDetails = new List<dessertDetail>();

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
                                dessertDetail dessertDetail;

                                // Check if the dessertDetail for the current CourseID already exists
                                if (dessertDetails.Any(c => c.CourseID == reader["courseID"].ToString()))
                                {
                                    // If it exists, reuse the existing dessertDetail
                                    dessertDetail = dessertDetails.First(c => c.CourseID == reader["courseID"].ToString());
                                }
                                else
                                {
                                    // If it doesn't exist, create a new dessertDetail
                                    dessertDetail = new dessertDetail
                                    {
                                        CourseID = reader["courseID"].ToString(),
                                        Name = reader["foodName"].ToString(),
                                        Description = reader["courseDescription"].ToString(),
                                        Time = reader["courseTime"].ToString(),
                                    
                                        Price = Convert.ToDecimal(reader["coursePrice"])
                                    };

                                    // Add the new dessertDetail to the list
                                    dessertDetails.Add(dessertDetail);
                                }

                                // Convert the date to the desired format
                                DateTime courseDate = Convert.ToDateTime(reader["courseDate"]);
                                string formattedDate = courseDate.ToString("dd/MM/yyyy");

                                // Add the formatted date to the list
                                dessertDetail.Dates.Add(formattedDate);

                                // Add the teacher to the list
                                dessertDetail.Teacher.Add(reader["courseTeacher"].ToString());

                                // Print debug information
                                Debug.WriteLine($"Retrieved CourseID from database: {dessertDetail.CourseID}");
                                Debug.WriteLine($"Formatted Date: {formattedDate}");
                                Debug.WriteLine($"Dates list count: {dessertDetail.Dates.Count}");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the exception details for troubleshooting
                System.Diagnostics.Debug.WriteLine($"Error in GetdessertDetailsFromDatabase: {ex.Message}");
            }

            return dessertDetails;
        }
        //   private List<CakeDetail> GetCakeDetailsFromSession()
        //    {
        // Retrieve cakeDetails from session
        //       return Session["CakeDetails"] as List<CakeDetail>;  
        //    }
        protected void BindCakeDetails()
        {

            // Display the dessert details in your web form as needed
            DisplaydessertDetails(dessertDetails);
        }
        private void DisplaydessertDetails(List<dessertDetail> dessertDetails)
        {
            // Assuming you have ImageButtons with IDs like dessertbtn1, dessertbtn2, ...
            for (int i = 0; i < dessertDetails.Count; i++)
            {
                // Construct the ID of the ImageButton dynamically
                string imageButtonID = "dessertbtn" + (i + 1).ToString();

                // Find the ImageButton using FindControl
                ContentPlaceHolder container = Page.Master.FindControl("ContentPlaceHolder1") as ContentPlaceHolder;
                if (container != null)
                {
                    ImageButton imageButton = container.FindControl(imageButtonID) as ImageButton;


                    if (imageButton != null)
                    {
                        // Set the command argument to the CourseID
                        imageButton.CommandArgument = dessertDetails[i].CourseID;

                        // Wire up the event handler
                        imageButton.Click += new ImageClickEventHandler(dessertbtn_Click);

                        Debug.WriteLine($"Database CourseID: {dessertDetails[i].CourseID}, Button CourseID: {imageButton.CommandArgument}");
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

        private void DisplaydessertDetails(dessertDetail selecteddessert)
        {
            // Set the details in the modal content
            Control dessertDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$dessertDetailsContent");
            if (dessertDetailsContent != null && dessertDetailsContent is HtmlGenericControl)
            {
                // Join the list of dates into a comma-separated string
                string dates = string.Join(" or ", selecteddessert.Dates);
                string Teachers = string.Join(" or ", selecteddessert.Teacher);

                ((HtmlGenericControl)dessertDetailsContent).InnerHtml =
                    $"<p>{selecteddessert.Name}</p>" +
                    $"<p>{selecteddessert.Description}</p>" +
                    $"<p>Dates: {dates}</p>" +  // Display all dates
                    $"<p>Time: {selecteddessert.Time}</p>" +
                    $"<p>Teacher: {Teachers}</p>" +
                    $"<p>Price: {selecteddessert.Price}</p>" +
                    $"<button type= 'button' class='booking_button' onclick='redirectToBookingPage()'> Register now</button> ";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }


        protected void dessertbtn_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the CourseID from the command argument
            string courseID = clickedButton.CommandArgument;

            // Retrieve dessertDetails from session
            List<dessertDetail> dessertDetails = Session["dessertDetails"] as List<dessertDetail>;

            if (dessertDetails != null)
            {
                // Print debug information
                Debug.WriteLine($"dessertDetails count in session: {dessertDetails.Count}");

                // Print the CourseID being searched
                Debug.WriteLine($"Searching for CourseID: {courseID}");

                // Find the corresponding dessert details using LINQ
                dessertDetail selecteddessert = dessertDetails.Find(dessert => dessert.CourseID == courseID);

                if (selecteddessert != null)
                {
                    // Display the dessertdetails
                    DisplaydessertDetails(selecteddessert);
                }
                else
                {
                    // Display an alert message using JavaScript
                    Debug.WriteLine($"dessert not found for CourseID: {courseID}");

                    // Display an alert message using JavaScript
                    ScriptManager.RegisterStartupScript(this, GetType(), "dessertNotFoundAlert", "alert('dessert not found. Please try again.');", true);
                }
            }
            else
            {
                // Debug statement to check if dessertDetails is null
                Debug.WriteLine("dessertDetails is null in session");

                // Handle the case where dessertDetails is null
                // (e.g., display an error message or take appropriate action)
                ScriptManager.RegisterStartupScript(this, GetType(), "dessertNotFoundAlert", "alert('dessert not found.');", true);
            }
        }

       
    }
}