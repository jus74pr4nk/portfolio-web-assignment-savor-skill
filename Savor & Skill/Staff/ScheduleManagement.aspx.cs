using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill.Staff
{
    public partial class ScheduleManagement : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                cldDate.SelectedDate = DateTime.Now.AddDays(-1);
                lblCalendarMsg.Visible = false;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            Boolean input_correct = true;
            string time_period = "";
            lblSelectDate.Text = cldDate.SelectedDate.ToShortDateString();

            //Check date
            if (lblSelectDate.Text.Length < 1)
            { //No date selected
                lblCalendarMsg.Visible = true;
                input_correct = false;
            }
            else
            { //Date selected
                //Check if date selected is lesser than today's date
                if (cldDate.SelectedDate < DateTime.Now.Date)
                {
                    //Lesser / Incorrect
                    lblCalendarMsg.Visible = true;
                    input_correct = false;
                }
                else
                {  //greater or equal / Correct
                    lblCalendarMsg.Visible = false;
                    input_correct = true;
                }
            }

            //If date incorrect, skip, otherwise enter
            if (input_correct)
            {

                //If there is dropdownlist nothing chosen
                if(ddlFromHour.SelectedIndex == 0 || ddlFromAMPM.SelectedIndex == 0 ||
                    ddlToHour.SelectedIndex == 0 || ddlToAMPM.SelectedIndex == 0) {
                    lblTimePeriodErrMsg.Text = "Please enter valid period (There is a dropdownlist with nothing is selected)";
                    input_correct = false;
                } else
                {
                    //From PM to AM is not allowed
                    if(ddlFromAMPM.SelectedIndex == 2 && ddlToAMPM.SelectedIndex == 1)
                    {
                        input_correct = false;
                    } //From 12PM is not allowed 
                    else if(ddlFromAMPM.SelectedIndex == 2 && ddlFromHour.SelectedIndex == 12)
                    {
                        input_correct = false;
                    } //To 1PM is not allowed
                    else if(ddlToAMPM.SelectedIndex == 2 && ddlToHour.SelectedIndex == 1)
                    {
                        input_correct = false;
                    } else
                    {
                        //Operation Period: 9 AM to 8 PM
                        //AM to AM case (Between 9AM - 12PM)
                        if (ddlFromAMPM.SelectedIndex == 1 && ddlToAMPM.SelectedIndex == 1)
                        {
                            //From and To hours are not in range of 9 - 12
                            if(!(ddlFromHour.SelectedIndex >= 9 && ddlFromHour.SelectedIndex <= 12) || 
                                !(ddlToHour.SelectedIndex >= 9 && ddlToHour.SelectedIndex <= 12))
                            {
                                input_correct = false; //Not in range
                            } else
                            { //In range
                                //Check less than 2 hours or exceed 3 hours
                                if (ddlToHour.SelectedIndex - ddlFromHour.SelectedIndex < 2 || ddlToHour.SelectedIndex - ddlFromHour.SelectedIndex > 3)
                                {
                                    input_correct = false; // < 2 || > 3
                                }
                                else
                                {
                                    input_correct = true; // >= 2 && <= 3
                                    if(ddlToHour.SelectedIndex == 12) //If 12AM is selected, treated as 12PM
                                    {
                                        ddlToAMPM.SelectedIndex = 2;
                                    }
                                }
                            }
                        //PM to PM case (Between 1 PM - 8 PM)
                        } else if(ddlFromAMPM.SelectedIndex == 2 && ddlToAMPM.SelectedIndex == 2)
                        {
                            //From and To hours are not in range of 1 - 8
                            if (!(ddlFromHour.SelectedIndex >= 1 && ddlFromHour.SelectedIndex <= 8) ||
                                !(ddlToHour.SelectedIndex >= 1 && ddlToHour.SelectedIndex <= 8))
                            {
                                input_correct = false; //Not in range
                            } else
                            {//In range
                                if(ddlToHour.SelectedIndex - ddlFromHour.SelectedIndex < 2 || ddlToHour.SelectedIndex - ddlFromHour.SelectedIndex > 3)
                                {
                                    input_correct = false; // < 2 || > 3
                                }
                                else
                                {
                                    input_correct = true; // >=2 && <= 3
                                }
                            }
                        } //AM to PM case (Only 9AM-12PM or 10AM-12PM) 
                        else if(ddlFromAMPM.SelectedIndex == 1 && ddlToAMPM.SelectedIndex == 2)
                        {
                            if (ddlFromHour.SelectedIndex == 9 && ddlToHour.SelectedIndex == 12)
                            {
                                input_correct = true;
                            } else if (ddlFromHour.SelectedIndex == 10 && ddlToHour.SelectedIndex == 12)
                            {
                                input_correct = true;
                            } else
                            {
                                input_correct = false;
                            }
                        } 
                        else
                        {
                            input_correct = false; //Nothing correct
                        }
                    }
                    
                }
            }

            if (input_correct)
            {
                time_period = ddlFromHour.SelectedItem.Text.ToString() + ":00 " + ddlFromAMPM.SelectedItem.Text.ToString() + " - " +
                              ddlToHour.SelectedItem.Text.ToString() + ":00 " + ddlToAMPM.SelectedItem.Text.ToString();

                string courseID = ddlSelectCourse.SelectedItem.Value.ToString();
                string date = cldDate.SelectedDate.ToShortDateString();
                string teacher = txtTeacher.Text;
                int maxCust = Convert.ToInt32(txtMaxCust.Text);

                SqlConnection conn;
                string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
                //"SAVORSKILLDB";
                conn = new SqlConnection(strCon);
                conn.Open();

                string strRetrieve = "SELECT TOP 1 scheduleID FROM Schedule ORDER BY scheduleID DESC;";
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
                        if (!(lastID[i] == 'S'))
                        {
                            retrieveNum += lastID[i];
                        }
                    }
                }

                num = Convert.ToInt32(retrieveNum);
                num += 1;
                retrieveNum = Convert.ToString(num);
                int length = retrieveNum.Length;

                if (length == 1)
                {
                    idStart = "S000";
                }
                else if (length == 2)
                {
                    idStart = "S00";
                }
                else if (length == 3)
                {
                    idStart = "S0";
                }
                else
                {
                    idStart = "S";
                }

                newID = idStart + num;
                string strInsert = "INSERT INTO Schedule VALUES (@scheduleID, @courseID, @courseDate, @courseTime, @courseTeacher, @noSeatLeft, @status);";
                sqlCmd = new SqlCommand(strInsert, conn);
                sqlCmd.Parameters.AddWithValue("@scheduleID", newID);
                sqlCmd.Parameters.AddWithValue("@courseID", courseID);
                sqlCmd.Parameters.AddWithValue("@courseDate", Convert.ToDateTime(date));
                sqlCmd.Parameters.AddWithValue("@courseTime", time_period);
                sqlCmd.Parameters.AddWithValue("@courseTeacher", teacher);
                sqlCmd.Parameters.AddWithValue("@noSeatLeft", maxCust);
                sqlCmd.Parameters.AddWithValue("@status", "Available");
                int result = Convert.ToInt32(sqlCmd.ExecuteNonQuery());

                if (result == 1)
                {
                    lblAddScheduleMsg.Text = "New schedule is added.";
                }
                else
                {
                    lblAddScheduleMsg.Text = "New schedule is not added. Please try again";
                }

                conn.Close();
            } else
            {//Have incorrect input
                lblAddScheduleMsg.Text = "New schedule is not added. Please try again";
                return;
            }



        }

        protected void btnChangeStatus_Click(object sender, EventArgs e)
        {
            if (dvScheduleList.Rows.Count == 0)
            {
                lblChangeStatus.Text = "Please select a schedule.";
            }
            else
            {
                SqlConnection conn;
                string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
                //"SAVORSKILLDB";
                conn = new SqlConnection(strCon);
                conn.Open();

                string status;
                //Get schedule ID
                string scheduleID = gvScheduleList.SelectedValue.ToString();

                //Retrieve the current status
                string strRetrieve = "SELECT status FROM Schedule WHERE scheduleID = @scheduleID;";
                SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
                sqlCmd.Parameters.AddWithValue("@scheduleID", scheduleID);
                status = sqlCmd.ExecuteScalar().ToString();

                if (status.Equals("Available"))
                {
                    status = "Not Available";
                }
                else
                {
                    status = "Available";
                }

                //Update the corresponding course's status in the table
                string strUpdate = "UPDATE Schedule SET status = @status WHERE scheduleID = @scheduleID;";
                sqlCmd = new SqlCommand(strUpdate, conn);
                sqlCmd.Parameters.AddWithValue("@status", status);
                sqlCmd.Parameters.AddWithValue("@scheduleID", scheduleID);
                int result = sqlCmd.ExecuteNonQuery();

                if (result == 1)
                {
                    lblChangeStatus.Text = "Status changed successfuuly.";
                    //Refresh list
                    this.gvScheduleList.DataBind();
                    this.dvScheduleList.DataBind();
                }
                else
                {
                    lblChangeStatus.Text = "Fail to change the status.";
                }
            }
        }
    }
}