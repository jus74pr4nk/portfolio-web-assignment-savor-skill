using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data.SqlTypes;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //Retrieve authenticated user's profile information from Profile table
                SqlConnection conn;
                string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
                //"SAVORSKILLDB";
                conn = new SqlConnection(strCon);
                conn.Open();

                //1) Retrieve custID
                string userName = Page.User.Identity.Name;//Current user login name
                string strRetrieve = "SELECT UserId FROM aspnet_Users WHERE UserName = @UserName;";
                SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
                sqlCmd.Parameters.AddWithValue("@UserName", userName);
                string custID = Convert.ToString(sqlCmd.ExecuteScalar());

                //2) Retrieve the row
                string userProfileStatement = "SELECT custName, custDOB, joinDate, noLessonReg, custAddress, custContact FROM Profile WHERE custID = @custID;";
                SqlCommand userProfileInfo = new SqlCommand(userProfileStatement, conn);
                userProfileInfo.Parameters.AddWithValue("custID", custID);
                SqlDataReader userInfoReader = userProfileInfo.ExecuteReader();

                //3) Write to the labels
                while (userInfoReader.Read())
                {
                    lblName.Text = userInfoReader["custName"].ToString();

                    DateTime DOB = new DateTime();
                    DOB = Convert.ToDateTime(userInfoReader["custDOB"].ToString());
                    lblDOB.Text = DOB.ToShortDateString();

                    DateTime joinDate = new DateTime();
                    joinDate = Convert.ToDateTime(userInfoReader["joinDate"].ToString());
                    lblDateJoin.Text = joinDate.ToShortDateString();

                    lblNoLessonReg.Text = userInfoReader["noLessonReg"].ToString();
                    lblAddress.Text = userInfoReader["custAddress"].ToString();
                    lblContact.Text = userInfoReader["custContact"].ToString();
                }

                userInfoReader.Close();

                conn.Close();

            }
        }

        protected void btnEditProfile_Click(object sender, EventArgs e)
        {

        }
    }
}