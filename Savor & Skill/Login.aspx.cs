using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace Savor___Skill
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Login1_Authenticate(object sender, AuthenticateEventArgs e)
        {
            //SqlConnection conn;
            //string strCon = ConfigurationManager.ConnectionStrings["SAVORSKILLDBConnectionString"].ConnectionString;
            ////"SAVORSKILLDBConnectionString";
            //conn = new SqlConnection(strCon);
            //conn.Open();

            //string strRetrieve = "Select COUNT(1) FROM Account WHERE username=@username AND password=@password";
            //SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
            //sqlCmd.Parameters.AddWithValue("@username", LoginAcc.UserName);
            //sqlCmd.Parameters.AddWithValue("@password", LoginAcc.Password);

            //int count = Convert.ToInt32(sqlCmd.ExecuteScalar());
            //if (count == 1)
            //{
            //    lblMessage.Text = "Successful login";
            //}
            //else
            //{
            //    lblMessage.Text = "Login failed";
            //}
        }
    }
}