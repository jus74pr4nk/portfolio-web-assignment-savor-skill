using Microsoft.SqlServer.Server;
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
            lblUserInRole.Text = string.Empty;
            if(gvAccountList.Rows.Count < 1)
            {
                string msg = "Currently there is no account can be deleted";
                lblNoAccount.Text = msg;
            }
            else
            {
                if (!(dvAccountDetails.Rows.Count < 1))
                {
                    GridViewRow gvr = gvAccountList.SelectedRow;
                    string custID = gvr.Cells[1].Text;

                    //Get user's assigned roles ID(s)
                    SqlConnection conn;
                    string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
                    //"SAVORSKILLDB";
                    conn = new SqlConnection(strCon);
                    conn.Open();

                    //Retrieve current user's custID
                    string userName = Page.User.Identity.Name;//Current user login name
                    string strRetrieve = "SELECT UserId FROM aspnet_Users WHERE UserName = @UserName;";
                    SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
                    sqlCmd.Parameters.AddWithValue("@UserName", userName);
                    string currentCustID = Convert.ToString(sqlCmd.ExecuteScalar());

                    if (!currentCustID.Equals(custID))
                    {
                        lblNoAccount.Text = "";
                        strRetrieve = "SELECT RoleID FROM aspnet_UsersInRoles WHERE UserId = @userID;";
                        sqlCmd = new SqlCommand(strRetrieve, conn);
                        sqlCmd.Parameters.AddWithValue("@userID", custID);
                        SqlDataReader roleIDReader = sqlCmd.ExecuteReader();

                        int IDcount = 0;

                        ArrayList roleIDList = new ArrayList();

                        while (roleIDReader.Read())
                        {
                            roleIDList.Add(roleIDReader["RoleId"].ToString());
                            IDcount++;
                        }

                        roleIDReader.Close();

                        if (IDcount < 1)
                        {//No Role is assigned
                            lblConfirm.Visible = true;
                            btnYes.Visible = true;
                            btnYes.Enabled = true;
                            btnNo.Visible = true;
                            btnNo.Enabled = true;
                        }
                        else
                        {
                            string strRoleName;
                            SqlCommand retrieveCmd;
                            string roleName;

                            //User has assigned with role(s)
                            string msg = "Fail to delete account.<br />Reason - This user has roles in:<br />";
                            strRoleName = "SELECT RoleName FROM aspnet_Roles WHERE RoleId = @roleID;";
                            for (int i = 0; i < IDcount; i++)
                            {
                                retrieveCmd = new SqlCommand(strRoleName, conn);
                                retrieveCmd.Parameters.AddWithValue("@roleID", roleIDList[i].ToString());
                                roleName = retrieveCmd.ExecuteScalar().ToString();

                                msg += (i + 1) + ") " + roleName;
                                msg += "<br />";
                            }

                            msg += "<br />Please remove the user from the assigned role(s) before delete the account.";

                            lblUserInRole.Text = msg;
                        }
                    }
                    else
                    {
                        lblNoAccount.Text = "You cannot delete yourself.";
                    }

                    conn.Close();
                }
                else
                {
                    lblNoAccount.Text = "Please select an account.";
                }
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

            //Backup deleted account's data
            //Retrieve from aspnet_Membership
            string strMembership = "SELECT * FROM aspnet_Membership WHERE UserId = @custID;";
            SqlCommand retrieveCmd = new SqlCommand(strMembership, conn);
            retrieveCmd.Parameters.AddWithValue("@custID", custID);
            SqlDataReader membershipRecord = retrieveCmd.ExecuteReader();

            //Store the retrieved value in corresponding variable
            string applicationID = "";
            string password = "";
            int passwordFormat = 0;
            string passwordSalt = "";
            string mobilePIN = "";
            string email = "";
            string loweredEmail = "";
            string passwordQuestion = "";
            string passwordAnswer = "";
            Boolean isApproved = true;
            Boolean isLockedOut = true;
            DateTime createDate = new DateTime();
            DateTime lastLoginDate = new DateTime();
            DateTime lastPasswordChangedDate = new DateTime();
            DateTime lastLockoutDate = new DateTime();
            int failedPasswordAttemptCount = 0;
            DateTime failedPasswordAttemptWindowStart = new DateTime();
            int failedPasswordAnswerAttemptCount = 0;
            DateTime failedPasswordAnswerAttemptWindowStart = new DateTime();
            string comment = "";

            while (membershipRecord.Read())
            {
                applicationID = membershipRecord["ApplicationId"].ToString();
                password = membershipRecord["Password"].ToString();
                passwordFormat = Convert.ToInt32(membershipRecord["PasswordFormat"]);
                passwordSalt = membershipRecord["PasswordSalt"].ToString();

                if (membershipRecord["MobilePIN"] != null)
                {
                    mobilePIN = membershipRecord["MobilePIN"].ToString();
                }
                email = membershipRecord["Email"].ToString();
                loweredEmail = membershipRecord["LoweredEmail"].ToString();

                if (membershipRecord["PasswordQuestion"] != null)
                {
                    passwordQuestion = membershipRecord["PasswordQuestion"].ToString();
                }
                if (membershipRecord["PasswordAnswer"] != null)
                {
                    passwordAnswer = membershipRecord["PasswordAnswer"].ToString();
                }

                isApproved = Convert.ToBoolean(membershipRecord["IsApproved"]);

                isLockedOut = Convert.ToBoolean(membershipRecord["IsLockedOut"]);

                createDate = Convert.ToDateTime(membershipRecord["CreateDate"]);
                lastLoginDate = Convert.ToDateTime(membershipRecord["LastLoginDate"]);
                lastPasswordChangedDate = Convert.ToDateTime(membershipRecord["LastPasswordChangedDate"]);
                lastLockoutDate = Convert.ToDateTime(membershipRecord["LastLockoutDate"]);

                failedPasswordAttemptCount = Convert.ToInt32(membershipRecord["FailedPasswordAttemptCount"]);
                failedPasswordAttemptWindowStart = Convert.ToDateTime(membershipRecord["FailedPasswordAttemptWindowStart"]);
                failedPasswordAnswerAttemptCount = Convert.ToInt32(membershipRecord["FailedPasswordAnswerAttemptCount"]);
                failedPasswordAnswerAttemptWindowStart = Convert.ToDateTime(membershipRecord["FailedPasswordAnswerAttemptWindowStart"]);

                if (membershipRecord["Comment"] != null)
                {
                    comment = membershipRecord["Comment"].ToString();
                }
            }
            membershipRecord.Close();

            //Retrieve from aspnet_Users
            string strUsers = "SELECT * FROM aspnet_Users WHERE UserId = @custID;";
            retrieveCmd = new SqlCommand(strUsers, conn);
            retrieveCmd.Parameters.AddWithValue("@custID", custID);
            SqlDataReader usersRecord = retrieveCmd.ExecuteReader();

            //Store the retrieved value in corresponding variable
            string usersAppID = "";
            string userName = "";
            string loweredUserName = "";
            string mobileAlias = "";
            Boolean isAnonymous = false;
            DateTime lastActivityDate = new DateTime();

            while (usersRecord.Read())
            {
                usersAppID = usersRecord["ApplicationId"].ToString();
                userName = usersRecord["UserName"].ToString();
                loweredUserName = usersRecord["LoweredUserName"].ToString();

                if (usersRecord["MobileAlias"] != null)
                {
                    mobileAlias = usersRecord["MobileAlias"].ToString();
                }

                isAnonymous = Convert.ToBoolean(usersRecord["IsAnonymous"]);
                lastActivityDate = Convert.ToDateTime(usersRecord["LastActivityDate"]);
            }

            usersRecord.Close();

            //Retrieve from Profile
            string strProfile = "SELECT * FROM Profile WHERE custID = @custID;";
            retrieveCmd = new SqlCommand(strProfile, conn);
            retrieveCmd.Parameters.AddWithValue("@custID", custID);
            SqlDataReader profileRecord = retrieveCmd.ExecuteReader();

            //Store the retrieved value in corresponding variable
            string custName = "";
            DateTime custDOB = new DateTime();
            DateTime joinDate = new DateTime();
            int noLessonReg = 0;
            string custAddress = "";
            string custContact = "";

            while (profileRecord.Read())
            {
                custName = profileRecord["custName"].ToString();

                string custDOBStr = profileRecord["custDOB"].ToString();
                custDOB = Convert.ToDateTime(custDOBStr);

                string joinDateStr = profileRecord["joinDate"].ToString();
                joinDate = Convert.ToDateTime(joinDateStr);

                noLessonReg = Convert.ToInt32(profileRecord["noLessonReg"]);
                custAddress = profileRecord["custAddress"].ToString();
                custContact = profileRecord["custContact"].ToString();
            }

            profileRecord.Close();

            //Insert into backup table
            string insertMembership = "INSERT INTO Deleted_aspnet_Membership_Record " +
                                      "VALUES (@ApplicationId, @UserId, @Password, @PasswordFormat, " +
                                      "@PasswordSalt, @MobilePIN, @Email, @LoweredEmail, " +
                                      "@PasswordQuestion, @PasswordAnswer, @IsApproved, " +
                                      "@IsLockedOut, @CreateDate, @LastLoginDate, @LastPasswordChangedDate, " +
                                      "@LastLockoutDate, @FailedPasswordAttemptCount, @FailedPasswordAttemptWindowStart, " +
                                      "@FailedPasswordAnswerAttemptCount, @FailedPasswordAnswerAttemptWindowStart, @Comment);";

            SqlCommand insertCmd = new SqlCommand(insertMembership, conn);
            insertCmd.Parameters.AddWithValue("@ApplicationId", applicationID);
            insertCmd.Parameters.AddWithValue("@UserId", custID);
            insertCmd.Parameters.AddWithValue("@Password", password);
            insertCmd.Parameters.AddWithValue("@PasswordFormat", passwordFormat);
            insertCmd.Parameters.AddWithValue("@PasswordSalt", passwordSalt);
            insertCmd.Parameters.AddWithValue("@MobilePIN", mobilePIN);
            insertCmd.Parameters.AddWithValue("@Email", email);
            insertCmd.Parameters.AddWithValue("@LoweredEmail", loweredEmail);
            insertCmd.Parameters.AddWithValue("@PasswordQuestion", passwordQuestion);
            insertCmd.Parameters.AddWithValue("@PasswordAnswer", passwordAnswer);
            insertCmd.Parameters.AddWithValue("@IsApproved", isApproved);
            insertCmd.Parameters.AddWithValue("@IsLockedOut", isLockedOut);
            insertCmd.Parameters.AddWithValue("@CreateDate", createDate);
            insertCmd.Parameters.AddWithValue("@LastLoginDate", lastLoginDate);
            insertCmd.Parameters.AddWithValue("@LastPasswordChangedDate", lastPasswordChangedDate);
            insertCmd.Parameters.AddWithValue("@LastLockoutDate", lastLockoutDate);
            insertCmd.Parameters.AddWithValue("@FailedPasswordAttemptCount", failedPasswordAttemptCount);
            insertCmd.Parameters.AddWithValue("@FailedPasswordAttemptWindowStart", failedPasswordAttemptWindowStart);
            insertCmd.Parameters.AddWithValue("@FailedPasswordAnswerAttemptCount", failedPasswordAnswerAttemptCount);
            insertCmd.Parameters.AddWithValue("@FailedPasswordAnswerAttemptWindowStart", failedPasswordAnswerAttemptWindowStart);
            insertCmd.Parameters.AddWithValue("@Comment", comment);
            int insertResult = Convert.ToInt32(insertCmd.ExecuteNonQuery());

            if (insertResult == 1)
            {
                string success = "Success";
            }
            else
            {
                string fail = "Fail";
            }

            string insertUsers = "INSERT INTO Deleted_aspnet_Users_Record " +
                                 "VALUES (@ApplicationId, @UserId, @UserName, " +
                                 "@LoweredUserName, @MobileAlias, @IsAnonymous, @LastActivityDate);";
            insertCmd = new SqlCommand(insertUsers, conn);
            insertCmd.Parameters.AddWithValue("@ApplicationId", usersAppID);
            insertCmd.Parameters.AddWithValue("@UserId", custID);
            insertCmd.Parameters.AddWithValue("@UserName", userName);
            insertCmd.Parameters.AddWithValue("@LoweredUserName", loweredUserName);
            insertCmd.Parameters.AddWithValue("@MobileAlias", mobileAlias);
            insertCmd.Parameters.AddWithValue("@IsAnonymous", isAnonymous);
            insertCmd.Parameters.AddWithValue("@LastActivityDate", lastActivityDate);
            insertResult = Convert.ToInt32(insertCmd.ExecuteNonQuery());

            if (insertResult == 1)
            {
                string success = "Success";
            }
            else
            {
                string fail = "Fail";
            }

            string insertProfile = "INSERT INTO Deleted_Profile_Record " +
                                   "VALUES (@custID, @custName, @custDOB, " +
                                   "@joinDate, @noLessonReg, @custAddress, @custContact);";
            insertCmd = new SqlCommand(insertProfile, conn);
            insertCmd.Parameters.AddWithValue("@custID", custID);
            insertCmd.Parameters.AddWithValue("@custName", custName);
            insertCmd.Parameters.AddWithValue("@custDOB", custDOB);
            insertCmd.Parameters.AddWithValue("@joinDate", joinDate);
            insertCmd.Parameters.AddWithValue("@noLessonReg", noLessonReg);
            insertCmd.Parameters.AddWithValue("@custAddress", custAddress);
            insertCmd.Parameters.AddWithValue("@custContact", custContact);
            insertResult = Convert.ToInt32(insertCmd.ExecuteNonQuery());

            if (insertResult == 1)
            {
                string success = "Success";
            }
            else
            {
                string fail = "Fail";
            }


            //Delete from Profile
            string strDelete = "DELETE FROM Profile WHERE custID = @custID;";
            SqlCommand deleteCmd = new SqlCommand(strDelete, conn);
            deleteCmd.Parameters.AddWithValue("@custID", custID);
            int result = deleteCmd.ExecuteNonQuery();

            //Delete from Membership
            strDelete = "DELETE FROM aspnet_Membership WHERE UserId = @custID;";
            deleteCmd = new SqlCommand(strDelete, conn);
            deleteCmd.Parameters.AddWithValue("@custID", custID);
            result = deleteCmd.ExecuteNonQuery();

            //Delete from Users
            strDelete = "DELETE FROM aspnet_Users WHERE UserId = @custID;";
            deleteCmd = new SqlCommand(strDelete, conn);
            deleteCmd.Parameters.AddWithValue("@custID", custID);
            result = deleteCmd.ExecuteNonQuery();

            lblUserInRole.Text = "Account deleted successfully.";
            conn.Close();
            gvAccountList.DataBind();
            lblConfirm.Visible = false;
            btnYes.Visible = false;
            btnYes.Enabled = false;
            btnNo.Visible = false;
            btnNo.Enabled = false;
            lblNoAccount.Text = string.Empty;
        }
    }
}