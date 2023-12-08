using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace Savor___Skill.CreateAccount
{
    public partial class CreateAccount : System.Web.UI.Page
    {
        TextBox name;
        Calendar DOB;
        TextBox address;
        TextBox contact;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (PreviousPage != null && PreviousPage.IsCrossPagePostBack)
            {
                name = PreviousPage.FindControl("txtName") as TextBox;
                TextBox test = (TextBox)PreviousPage.FindControl("txtName");
                DOB = PreviousPage.FindControl("cldDOB") as Calendar;
                address = PreviousPage.FindControl("txtAddress") as TextBox;
                contact = PreviousPage.FindControl("txtContact") as TextBox;
            }
        }

        protected void CreateUserWizard1_CreatedUser(object sender, EventArgs e)
        {
            SqlConnection conn;
            string strCon = ConfigurationManager.ConnectionStrings["SAVORSKILLDB"].ConnectionString;
            //"SAVORSKILLDB";
            conn = new SqlConnection(strCon);
            conn.Open();

            string strRetrieve = "SELECT UserId FROM aspnet_Users WHERE UserName = @UserName;";
            SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
            sqlCmd.Parameters.AddWithValue("@UserName", CreateUserWizard1.UserName);
            string userID = Convert.ToString(sqlCmd.ExecuteScalar());

            string strJoinDateRetrieve = "SELECT CreateDate FROM aspnet_Membership WHERE UserId = @UserId;";
            sqlCmd = new SqlCommand(strJoinDateRetrieve, conn);
            sqlCmd.Parameters.AddWithValue("@UserId", userID);
            string joinDate = Convert.ToString(sqlCmd.ExecuteScalar());
            DateTime dateTime = Convert.ToDateTime(joinDate);





            string strInsert = "INSERT INTO Profile VALUES (" + "'" + userID + "'" + "," +
                               "'" + name.Text.Trim() + "'" + "," +
                               "'" + DOB.SelectedDate.ToShortDateString() + "'" + "," +
                               "'" + dateTime.ToShortDateString() + "'" + "," +
                                0 + "," +
                               "'" + address.Text.Trim() + "'" + "," +
                               "'" + contact.Text.Trim() + "'" + "," +
                               ");";
            sqlCmd = new SqlCommand(strInsert, conn);
            int result = Convert.ToInt32(sqlCmd.ExecuteNonQuery());

            if(result == 1)
            {
                string success = "Success";
            }
            else
            {
                string fail = "Fail";
            }
        }
    }
}