using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill.Staff
{
    public partial class CourseManagement : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAddCourse_Click(object sender, EventArgs e)
        {
            string title = txtTitle.Text;
            string description = txtDescription.Text;
            double price = 0.00f;
            price = Convert.ToDouble(txtPrice.Text);
            string foodName = txtFoodName.Text;
            string category = txtCategory.Text;
            string ingredient = txtIngredient.Text;
            string recipe = txtRecipe.Text;

            SqlConnection conn;
            string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
            //"SAVORSKILLDB";
            conn = new SqlConnection(strCon);
            conn.Open();

            string strRetrieve = "SELECT TOP 1 courseID FROM Course ORDER BY courseID DESC;";
            SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
            string lastID = Convert.ToString(sqlCmd.ExecuteScalar());
            
            string retrieveNum = "";
            string idStart = "";
            int num = 0;
            string newID = "";

            if (lastID.Length == 0)
            {
                retrieveNum = "0";
            }
            else
            {
                for (int i = 0; i < lastID.Length; i++)
                {
                    if (lastID[i] == 'C')
                    {

                    }
                    else
                    {
                        retrieveNum += lastID[i];
                    }
                }
            }

            num = Convert.ToInt32(retrieveNum);
            num += 1;
            retrieveNum = Convert.ToString(num);
            int length = retrieveNum.Length;

            if(length == 1)
            {
                idStart = "C000";
            } else if(length == 2)
            {
                idStart = "C00";
            } else if(length == 3)
            {
                idStart = "C0";
            } else
            {
                idStart = "C";
            }

            newID = idStart + num;
            string strInsert = "INSERT INTO Course VALUES (@courseID, @courseTitle, @courseDescription, @Price, @foodName, @Category, @Ingredient, @Recipe);";
            sqlCmd = new SqlCommand(strInsert, conn);
            sqlCmd.Parameters.AddWithValue("@courseID", newID);
            sqlCmd.Parameters.AddWithValue("@courseTitle", title);
            sqlCmd.Parameters.AddWithValue("@courseDescription", description);
            sqlCmd.Parameters.AddWithValue("@Price", price);
            sqlCmd.Parameters.AddWithValue("@foodName", foodName);
            sqlCmd.Parameters.AddWithValue("@Category", category);
            sqlCmd.Parameters.AddWithValue("@Ingredient", ingredient);
            sqlCmd.Parameters.AddWithValue("@Recipe", recipe);
            int result = Convert.ToInt32(sqlCmd.ExecuteNonQuery());

            if(result == 1)
            {
                string msg = "Success";
            }else
            {
                string msg = "Fail";
            }
        }

        protected void btnCourseList_Click(object sender, EventArgs e)
        {
            
        }
    }
}