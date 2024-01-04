using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill.Admin
{
    public partial class ManageRole : System.Web.UI.Page
    {
        string[] rolesArray;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //Bind roles to ListBox
                rolesArray = Roles.GetAllRoles();
                lstRole.DataSource = rolesArray;
                lstRole.DataBind();

                lstUsers.DataSource = Membership.GetAllUsers();
                lstUsers.DataBind();

            }
        }

        protected void btnCreateRole_Click(object sender, EventArgs e)
        {
            Boolean valid = false;
            string roleName = txtRole.Text.Trim().ToLower();

            if(Regex.IsMatch(roleName, @"^[a-zA-Z]+$"))
            {
                valid = true;
            }

            if (valid)
            {
                try
                {
                    if (Roles.RoleExists(roleName))
                    {
                        //Display Error Message
                        lblCreateRoleErrMsg.Text = "Role Existed";
                    }
                    else
                    {
                        //Create a new role
                        Roles.CreateRole(roleName);
                        //Refresh role list
                        lstRole.DataSource = Roles.GetAllRoles();
                        lstRole.DataBind();
                        lblCreateRoleErrMsg.Text = "New Role Created";
                    }
                }
                catch (Exception ex)
                {
                    //Display error
                    lblCreateRoleErrMsg.Text = "Role creation failed<br />Please enter a valid role";
                }
            }
            else
            {
                lblCreateRoleErrMsg.Text = "Role creation failed<br />Please enter a valid role";
            }
        }

        protected void btnAssignRole_Click(object sender, EventArgs e)
        {
            Boolean userSelected = false;
            Boolean roleSelected = false;

            for(int i = 0; i < lstUsers.Items.Count; i++)
            {
                if (lstUsers.Items[i].Selected && !lstRole.SelectedItem.Text.Equals("super admin"))
                {
                    userSelected = true;
                    break;
                }
                else
                {
                    userSelected = false;
                }
            }

            for (int i = 0; i < lstRole.Items.Count; i++)
            {
                if (lstRole.Items[i].Selected && !lstRole.SelectedItem.Text.Equals("super admin"))
                {
                    roleSelected = true;
                    break;
                }
                else
                {
                    roleSelected = false;
                }
            }

            if (userSelected && roleSelected)
            {
                lblAssignRoleErrMsg.Text = "";
                Roles.AddUserToRole(lstUsers.SelectedItem.Text, lstRole.SelectedItem.Text);
            } else
            {
                lblAssignRoleErrMsg.Text = "Please select a role and a user from role list and user list respectively.<br />You cannot select super admin";
            }
        }

        protected void btnRemoveRole_Click(object sender, EventArgs e)
        {
            Boolean userSelected = false;
            Boolean roleSelected = false;
            lblRemoveUserErrMsg.Text = "";

            for (int i = 0; i < lstUsers.Items.Count; i++)
            {
                if (lstUsers.Items[i].Selected && !lstRole.SelectedItem.Text.Equals("super admin"))
                {
                    userSelected = true;
                    break;
                }
                else
                {
                    userSelected = false;
                }
            }

            for (int i = 0; i < lstRole.Items.Count; i++)
            {
                if (lstRole.Items[i].Selected && !lstRole.SelectedItem.Text.Equals("super admin"))
                {
                    roleSelected = true;
                    break;
                }
                else
                {
                    roleSelected = false;
                }
            }

            if (userSelected && roleSelected)
            {
                lblRemoveUserErrMsg.Text = "";

                string name = lblRemoveUser.Text;
                string roleName = lblRoleChosen.Text;

                SqlConnection conn;
                string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
                //"SAVORSKILLDB";
                conn = new SqlConnection(strCon);
                conn.Open();

                string strRetrieve = "SELECT UserId FROM aspnet_Users WHERE UserName = @UserName;";
                SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
                sqlCmd.Parameters.AddWithValue("@UserName", name);
                string userID = Convert.ToString(sqlCmd.ExecuteScalar());

                strRetrieve = "SELECT RoleId FROM aspnet_Roles WHERE RoleName = @RoleName;";
                sqlCmd = new SqlCommand(strRetrieve, conn);
                sqlCmd.Parameters.AddWithValue("@RoleName", roleName);
                string roleID = Convert.ToString(sqlCmd.ExecuteScalar());

                strRetrieve = "SELECT COUNT(*) FROM aspnet_UsersInRoles WHERE UserId = @UserId AND RoleId = @RoleId;";
                sqlCmd = new SqlCommand(strRetrieve, conn);
                sqlCmd.Parameters.AddWithValue("@UserId", userID);
                sqlCmd.Parameters.AddWithValue("@RoleId", roleID);
                int userInRole = Convert.ToInt32(sqlCmd.ExecuteScalar());

                if (userInRole != 0)
                {
                    Roles.RemoveUserFromRole(lstUsers.SelectedItem.Text, lstRole.SelectedItem.Text);
                    lblRemoveUserErrMsg.Text = "User removed from role successfully.";
                } else
                {
                    lblRemoveUserErrMsg.Text = name + " is not in the " + roleName + " list.";
                }

                conn.Close();
            } else
            {
                lblRemoveUserErrMsg.Text = "Please select a role and a user from role list and user list respectively.<br />You cannot select super admin";
            }
        }

        protected void lstRole_SelectedIndexChanged(object sender, EventArgs e)
        {
            lblRoleChosen.Text = lstRole.SelectedItem.Text;
        }

        protected void lstUsers_SelectedIndexChanged(object sender, EventArgs e)
        {
            lblRemoveUser.Text = lstUsers.SelectedItem.Text;
        }

        protected void btnGetUser_Click1(object sender, EventArgs e)
        {
            Boolean roleSelected = false;

            for (int i = 0; i < lstRole.Items.Count; i++)
            {
                if (lstRole.Items[i].Selected && !lstRole.SelectedItem.Text.Equals("super admin"))
                {
                    roleSelected = true;
                    break;
                }
                else
                {
                    roleSelected = false;
                }
            }

            if (roleSelected)
            {
                lblGetUserInRoleErrMsg.Text = "";
                lstRoleUsers.DataSource = Roles.GetUsersInRole(lstRole.SelectedItem.Text);
                lstRoleUsers.DataBind();
            } else
            {
                lblGetUserInRoleErrMsg.Text = "Please select a role from the role list.<br />You cannot select super admin";
            }
        }
    }
}