using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill.Admin
{
    public partial class AccountManagement : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                lblConfirm.Visible = false;
                btnYes.Visible = false;
                btnYes.Enabled = false;
                btnNo.Visible = false;
                btnNo.Enabled = false;
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if(gvAccountList.Rows.Count < 1)
            {
                string msg = "Currently there is no account can be deleted";
                lblNoAccount.Text = msg;
            }
            else
            {
                lblConfirm.Visible = true;
                btnYes.Visible = true;
                btnYes.Enabled = true;
                btnNo.Visible = true;
                btnNo.Enabled = true;
            }
        }

        protected void btnNo_Click(object sender, EventArgs e)
        {
            lblConfirm.Visible = false;
            btnYes.Visible = false;
            btnYes.Enabled = false;
            btnNo.Visible = false;
            btnNo.Enabled = false;
        }

        protected void btnYes_Click(object sender, EventArgs e)
        {
            GridViewRow gvr = gvAccountList.SelectedRow;
            string custID = gvr.Cells[1].Text;

            //Get user's assigned roles ID(s)
            SqlConnection conn;
            string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
            //"SAVORSKILLDB";
            conn = new SqlConnection(strCon);
            conn.Open();

            string strRetrieve = "SELECT RoleID FROM aspnet_UsersInRoles WHERE UserId = @userID;";
            SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
            sqlCmd.Parameters.AddWithValue("@userID", custID);
            SqlDataReader roleIDReader = sqlCmd.ExecuteReader();

            int IDcount = 0;

            ArrayList roleIDList = new ArrayList();

            while(roleIDReader.Read())
            {
                roleIDList.Add(roleIDReader["RoleId"].ToString());
                IDcount++;
            }

            roleIDReader.Close();

            if(IDcount < 1) //No Role is assigned
            {
                //Delete from Profile
                string strDelete = "DELETE FROM Profile WHERE custID = @custID;";
                SqlCommand deleteCmd = new SqlCommand(strDelete, conn);
                deleteCmd.Parameters.AddWithValue("@custID", custID);
                int result = deleteCmd.ExecuteNonQuery();

                if(result == 1)
                {
                    string msg = "success";
                }else
                {
                    string msg = "fail";
                }

                //Delete from Membership
                strDelete = "DELETE FROM aspnet_Membership WHERE UserId = @custID;";
                deleteCmd = new SqlCommand(strDelete, conn);
                deleteCmd.Parameters.AddWithValue("@custID", custID);
                result = deleteCmd.ExecuteNonQuery();

                if (result == 1)
                {
                    string msg = "success";
                }
                else
                {
                    string msg = "fail";
                }

                //Delete from Users
                strDelete = "DELETE FROM aspnet_Users WHERE UserId = @custID;";
                deleteCmd = new SqlCommand(strDelete, conn);
                deleteCmd.Parameters.AddWithValue("@custID", custID);
                result = deleteCmd.ExecuteNonQuery();

                if (result == 1)
                {
                    string msg = "success";
                }
                else
                {
                    string msg = "fail";
                }

                lblUserInRole.Text = "Account deleted successfully.";
            }else
            {
                string strRoleName;
                SqlCommand retrieveCmd;
                string roleName;


                //User has assigned with role(s)
                string msg = "Fail to delete account.<br />Reason - This user has roles in:<br />";
                for (int i = 0; i < IDcount; i++)
                {
                    strRoleName = "SELECT RoleName FROM aspnet_Roles WHERE RoleId = @roleID;";
                    retrieveCmd = new SqlCommand(strRoleName, conn);
                    retrieveCmd.Parameters.AddWithValue("@roleID", roleIDList[i].ToString());
                    roleName = retrieveCmd.ExecuteNonQuery().ToString();

                    msg += (i+1) + ") " + roleName;
                    msg += "<br />";
                }

                msg += "<br />Please remove the user from the assigned role(s) before delete the account.";

                lblUserInRole.Text = msg;
            }

            conn.Close();
        }
    }
}