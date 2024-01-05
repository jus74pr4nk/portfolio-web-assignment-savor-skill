using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Collections;
using System.Data.SqlTypes;

namespace Savor___Skill
{
    public partial class Payment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (PreviousPage != null && PreviousPage.IsCrossPagePostBack)
            {
                EnrollCourse enrollCoursePage = PreviousPage as EnrollCourse;
                CheckBoxList cblBreadList = enrollCoursePage.BreadList;
                CheckBoxList cblCakeList = enrollCoursePage.CakeList;
                CheckBoxList cblCookieList = enrollCoursePage.CookieList;
                CheckBoxList cblDessertList = enrollCoursePage.DessertList;
                CheckBoxList cblMainDishList = enrollCoursePage.MainDishList;
                CheckBoxList cblSideDishList = enrollCoursePage.SideDishList;
                this.Session.Add("BreadList", cblBreadList.Items);
                this.Session.Add("CakeList", cblCakeList.Items);
                this.Session.Add("CookieList", cblCookieList.Items);
                this.Session.Add("DessertList", cblDessertList.Items);
                this.Session.Add("MainDishList", cblMainDishList.Items);
                this.Session.Add("SideDishList", cblSideDishList.Items);
                this.Session["total"] = enrollCoursePage.Total;

                double total = 0.00f;
                total = Convert.ToDouble(this.Session["total"]);
                lblTotal.Text = "RM " + total.ToString("0.00");
            }
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void txtCardNum_TextChanged(object sender, EventArgs e)
        {

        }

        protected void txtCardCode_TextChanged(object sender, EventArgs e)
        {

        }

        protected void txtCardName_TextChanged(object sender, EventArgs e)
        {

        }

        protected void btnProceed_Click(object sender, EventArgs e)
        {
            //Read item from session
            CheckBoxList cblBreadList = new CheckBoxList();
            CheckBoxList cblCakeList = new CheckBoxList();
            CheckBoxList cblCookieList = new CheckBoxList();
            CheckBoxList cblDessertList = new CheckBoxList();
            CheckBoxList cblMainDishList = new CheckBoxList();
            CheckBoxList cblSideDishList = new CheckBoxList();

            if (Session["BreadList"] != null)
            {
                foreach (ListItem item in (ListItemCollection)Session["BreadList"])
                {
                    cblBreadList.Items.Add(item);
                }
            }

            if (Session["CakeList"] != null)
            {
                foreach (ListItem item in (ListItemCollection)Session["CakeList"])
                {
                    cblCakeList.Items.Add(item);
                }
            }

            if (Session["CookieList"] != null)
            {
                foreach (ListItem item in (ListItemCollection)Session["CookieList"])
                {
                    cblCookieList.Items.Add(item);
                }
            }

            if (Session["DessertList"] != null)
            {
                foreach (ListItem item in (ListItemCollection)Session["DessertList"])
                {
                    cblDessertList.Items.Add(item);
                }
            }

            if (Session["MainDishList"] != null)
            {
                foreach (ListItem item in (ListItemCollection)Session["MainDishList"])
                {
                    cblMainDishList.Items.Add(item);
                }
            }

            if (Session["SideDishList"] != null)
            {
                foreach (ListItem item in (ListItemCollection)Session["SideDishList"])
                {
                    cblSideDishList.Items.Add(item);
                }
            }

            double total = 0.00f;
            total = Convert.ToDouble(this.Session["total"]);

            //SQL Statement
            SqlConnection conn;
            string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
            //"SAVORSKILLDB";
            conn = new SqlConnection(strCon);
            conn.Open();

            //Create new Payment ID
            string strRetrieve = "SELECT TOP 1 paymentID FROM Payment ORDER BY paymentID DESC;";
            SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
            string lastPaymentID = Convert.ToString(sqlCmd.ExecuteScalar());

            string retrieveNum = "";
            string idStart = "";
            int num = 0;
            string newPaymentID = "";

            if (lastPaymentID.Length == 0)
            {
                retrieveNum = "0";
            }
            else
            {
                for (int i = 0; i < lastPaymentID.Length; i++)
                {
                    if (!(lastPaymentID[i] == 'P'))
                    {
                        retrieveNum += lastPaymentID[i];
                    }
                }
            }

            num = Convert.ToInt32(retrieveNum);
            num += 1;
            retrieveNum = Convert.ToString(num);
            int length = retrieveNum.Length;

            if (length == 1)
            {
                idStart = "P000";
            }
            else if (length == 2)
            {
                idStart = "P00";
            }
            else if (length == 3)
            {
                idStart = "P0";
            }
            else
            {
                idStart = "P";
            }

            newPaymentID = idStart + num;

            //Create Payment Description content
            //Course Title
            string title = "Course Title__";

            //Array List to record schedule ID
            ArrayList listScheduleID = new ArrayList();

            for(int i = 0; i < cblBreadList.Items.Count; i++)
            {
                if (cblBreadList.Items[i].Selected)
                {
                    title += cblBreadList.Items[i].Text.ToString() + "__";
                    listScheduleID.Add(cblBreadList.Items[i].Value.ToString());
                }
            }

            for (int i = 0; i < cblCakeList.Items.Count; i++)
            {
                if (cblCakeList.Items[i].Selected)
                {
                    title += cblCakeList.Items[i].Text.ToString() + "__";
                    listScheduleID.Add(cblCakeList.Items[i].Value.ToString());
                }
            }

            for (int i = 0; i < cblCookieList.Items.Count; i++)
            {
                if (cblCookieList.Items[i].Selected)
                {
                    title += cblCookieList.Items[i].Text.ToString() + "__";
                    listScheduleID.Add(cblCookieList.Items[i].Value.ToString());
                }
            }

            for (int i = 0; i < cblDessertList.Items.Count; i++)
            {
                if (cblDessertList.Items[i].Selected)
                {
                    title += cblDessertList.Items[i].Text.ToString() + "__";
                    listScheduleID.Add(cblDessertList.Items[i].Value.ToString());
                }
            }

            for (int i = 0; i < cblMainDishList.Items.Count; i++)
            {
                if (cblMainDishList.Items[i].Selected)
                {
                    title += cblMainDishList.Items[i].Text.ToString() + "__";
                    listScheduleID.Add(cblMainDishList.Items[i].Value.ToString());
                }
            }

            for (int i = 0; i < cblSideDishList.Items.Count; i++)
            {
                if (cblSideDishList.Items[i].Selected)
                {
                    title += cblSideDishList.Items[i].Text.ToString() + "__";
                    listScheduleID.Add(cblSideDishList.Items[i].Value.ToString());
                }
            }

            title += "Total: RM " + total.ToString("0.00") + "__";

            //Payment Date
            DateTime todayDateTime = DateTime.Now;
            string date = todayDateTime.ToShortDateString();

            //Payment Time
            string time = todayDateTime.ToShortTimeString();

            //Payment Status
            string status = "Success";

            //Payment Amount
            //Refer to total variable

            //Insert new record into payment table
            string strInsert = "INSERT INTO Payment VALUES (@paymentID, @paymentDescription, @paymentDate, @paymentTime, @paymentStatus, @paymentAmount);";
            sqlCmd = new SqlCommand(strInsert, conn);
            sqlCmd.Parameters.AddWithValue("@paymentID", newPaymentID);
            sqlCmd.Parameters.AddWithValue("@paymentDescription", title);
            sqlCmd.Parameters.AddWithValue("@paymentDate", Convert.ToDateTime(date));
            sqlCmd.Parameters.AddWithValue("@paymentTime", Convert.ToDateTime(time));
            sqlCmd.Parameters.AddWithValue("@paymentStatus", status);
            sqlCmd.Parameters.AddWithValue("@paymentAmount", total);
            int result = Convert.ToInt32(sqlCmd.ExecuteNonQuery());

            //Update noOfSeat in Schedule Table
            for (int i = 0; i < cblBreadList.Items.Count; i++)
            {
                if (cblBreadList.Items[i].Selected)
                {
                    updateNoOfSeat(cblBreadList.Items[i].Value.ToString());
                }
            }

            for (int i = 0; i < cblCakeList.Items.Count; i++)
            {
                if (cblCakeList.Items[i].Selected)
                {
                    updateNoOfSeat(cblCakeList.Items[i].Value.ToString());
                }
            }

            for (int i = 0; i < cblCookieList.Items.Count; i++)
            {
                if (cblCookieList.Items[i].Selected)
                {
                    updateNoOfSeat(cblCookieList.Items[i].Value.ToString());
                }
            }

            for (int i = 0; i < cblDessertList.Items.Count; i++)
            {
                if (cblDessertList.Items[i].Selected)
                {
                    updateNoOfSeat(cblDessertList.Items[i].Value.ToString());
                }
            }

            for (int i = 0; i < cblMainDishList.Items.Count; i++)
            {
                if (cblMainDishList.Items[i].Selected)
                {
                    updateNoOfSeat(cblMainDishList.Items[i].Value.ToString());
                }
            }

            for (int i = 0; i < cblSideDishList.Items.Count; i++)
            {
                if (cblSideDishList.Items[i].Selected)
                {
                    updateNoOfSeat(cblSideDishList.Items[i].Value.ToString());
                }
            }

            //Add new record(s) into Registration table
            //1) Retrieve custID
            string userName = Page.User.Identity.Name;

            strRetrieve = "SELECT UserId FROM aspnet_Users WHERE UserName = @UserName;";
            sqlCmd = new SqlCommand(strRetrieve, conn);
            sqlCmd.Parameters.AddWithValue("@UserName", userName);
            string custID = Convert.ToString(sqlCmd.ExecuteScalar());

            //2) Get all selected Schedule ID(s)
            //listScheduleID

            //3) Get Date and Time
            //Refer to paymentDate and paymentTime (line 242,245), variable name: date, time

            //4) Get Payment ID
            //newPaymentID

            //5) Insert new record for each schedule ID in the list
            //SQL Insert statement to be used:
            string strInsertSchedule = "INSERT INTO Registration VALUES (@custID, @scheduleID, @regDate, @regTime, @paymentID);";

            for (int i = 0; i < listScheduleID.Count; i++)
            {
                SqlCommand scheduleInsertCmd = new SqlCommand(strInsertSchedule, conn);
                scheduleInsertCmd.Parameters.AddWithValue("@custID", custID);
                scheduleInsertCmd.Parameters.AddWithValue("@scheduleID", listScheduleID[i].ToString());
                scheduleInsertCmd.Parameters.AddWithValue("@regDate", Convert.ToDateTime(date));
                scheduleInsertCmd.Parameters.AddWithValue("@regTime", Convert.ToDateTime(time));
                scheduleInsertCmd.Parameters.AddWithValue("@paymentID", newPaymentID);
                int insertResult = Convert.ToInt32(scheduleInsertCmd.ExecuteNonQuery());

                if(insertResult == 1)
                {
                    string success;
                    updateNoLessonReg(custID);
                }else
                {
                    string fail;
                }
            }

            conn.Close();
            Response.Redirect("~/StatusPage/PaymentSuccessful.aspx");
        }

        private void updateNoOfSeat(string scheduleID)
        {
            //SQL Statement
            SqlConnection conn;
            string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
            //"SAVORSKILLDB";
            conn = new SqlConnection(strCon);
            conn.Open();

            //Retrieve original no of seat
            string strRetrieve = "SELECT noSeatLeft FROM Schedule WHERE scheduleID = @scheduleID;";
            SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
            sqlCmd.Parameters.AddWithValue("@scheduleID", scheduleID);
            int NoOfSeat= Convert.ToInt32(sqlCmd.ExecuteScalar());

            //Update no of seat
            NoOfSeat--;

            //Update Statement
            string strUpdate = "UPDATE Schedule SET noSeatLeft = @NoOfSeat WHERE scheduleID = @scheduleID;";
            sqlCmd = new SqlCommand(strUpdate, conn);
            sqlCmd.Parameters.AddWithValue("@NoOfSeat", NoOfSeat);
            sqlCmd.Parameters.AddWithValue("@scheduleID", scheduleID);
            int result = Convert.ToInt32(sqlCmd.ExecuteNonQuery());

            //If NoOfSeat reach 0
            if(NoOfSeat == 0)
            {
                string strStatus = "UPDATE Schedule SET status = @status WHERE scheduleID = @scheduleID;";
                sqlCmd = new SqlCommand(strStatus, conn);
                sqlCmd.Parameters.AddWithValue("@status", "Not Available");
                int statusResult = Convert.ToInt32(sqlCmd.ExecuteNonQuery());

                if (statusResult == 1)
                {
                    string msg = "Success";
                }
                else
                {
                    string msg = "Fail";
                }
            }

            if(result == 1)
            {
                string msg = "Success";
            }
            else
            {
                string msg = "Fail";
            }

            conn.Close();

        }

        private void updateNoLessonReg(string custID)
        {
            //SQL Statement
            SqlConnection conn;
            string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
            //"SAVORSKILLDB";
            conn = new SqlConnection(strCon);
            conn.Open();

            //Update Statement
            string strUpdate = "UPDATE Profile SET noLessonReg = noLessonReg + 1 WHERE custID = @custID";
            SqlCommand sqlCmd = new SqlCommand(strUpdate, conn);
            sqlCmd.Parameters.AddWithValue("@custID", custID);
            int result = Convert.ToInt32(sqlCmd.ExecuteNonQuery());

            if (result == 1)
            {
                string msg = "Success";
            }
            else
            {
                string msg = "Fail";
            }

            conn.Close();
        }
    }
}