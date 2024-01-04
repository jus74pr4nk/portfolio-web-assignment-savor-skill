using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Web.Security;

namespace Savor___Skill.CreateAccount
{
    public partial class CreateAccount : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (PreviousPage != null && PreviousPage.IsCrossPagePostBack)
            {
                //TextBox name = PreviousPage.FindControl("txtName") as TextBox;
                //Calendar DOB = PreviousPage.FindControl("cldDOB") as Calendar;
                //TextBox address = PreviousPage.FindControl("txtAddress") as TextBox;
                //TextBox contact = PreviousPage.FindControl("txtContact") as TextBox;
                //lblUserName.Text = name.Text.Trim();
                //lblDOB.Text = DOB.SelectedDate.ToShortDateString();
                //lblAddress.Text = address.Text.Trim();
                //lblContact.Text = contact.Text.Trim();

                ProfileInfo profileInfoPage = PreviousPage as ProfileInfo;
                TextBox txtName = profileInfoPage.Name;
                Calendar cldDOB = profileInfoPage.DOB;
                TextBox txtAddress = profileInfoPage.Address;
                TextBox txtContact = profileInfoPage.Contact;

                lblUserName.Text = txtName.Text;

                this.Session["txtName"] = txtName.Text;
                this.Session["DOB"] = cldDOB.SelectedDate.ToShortDateString();
                this.Session["txtAddress"] = txtAddress.Text;
                this.Session["txtContact"] = txtContact.Text;
            }
        }

        protected void CreateUserWizard1_CreatedUser(object sender, EventArgs e)
        {
            string name = Session["txtName"].ToString();
            string dateBirth = Session["DOB"].ToString();
            string userAddress = Session["txtAddress"].ToString();
            string userContact = Session["txtContact"].ToString();
            SqlConnection conn;
            string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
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

            int initLesson = 0;

            string strInsert = "INSERT INTO Profile VALUES (@userID, @userName, @DOB, @joinDate, @numOfLesson, @address, @contact);";
            sqlCmd = new SqlCommand(strInsert, conn);
            sqlCmd.Parameters.AddWithValue("@userID", userID);
            sqlCmd.Parameters.AddWithValue("@userName", name);
            sqlCmd.Parameters.AddWithValue("@DOB", Convert.ToDateTime(dateBirth));
            sqlCmd.Parameters.AddWithValue("@joinDate", Convert.ToDateTime(dateTime.ToShortDateString()));
            sqlCmd.Parameters.AddWithValue("@numOfLesson", initLesson);
            sqlCmd.Parameters.AddWithValue("@address", userAddress);
            sqlCmd.Parameters.AddWithValue("@contact", userContact);
            int result = Convert.ToInt32(sqlCmd.ExecuteNonQuery());

            if(result == 1)
            {
                string success = "Success";
            }
            else
            {
                string fail = "Fail";
            }

            Roles.AddUserToRole(CreateUserWizard1.UserName, "normal");

            conn.Close();
        }
    }
}