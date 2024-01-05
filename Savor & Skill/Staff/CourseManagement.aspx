<%@ Page Language="C#" MasterPageFile="~/Admin&Staff.Master" AutoEventWireup="true" CodeBehind="CourseManagement.aspx.cs" Inherits="Savor___Skill.Staff.CourseManagement" %>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 216px;
        }
        .auto-style2 {
            width: 16px;
        }

         .Title h2 {
            
            font-size: 50px;
         }

        .Title{
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: #345C75;
            font-family: sans-serif;
            padding-bottom:30px;

        }

        hr{
            background: #345C75;
            height: 5px;
            border:0;
            margin:15px auto;
            width: 60%;
        }

        .explore-button {
            background-color: #FF4081;
            color: #FFFBE5;
            border: none;
            padding: 12px 24px;
            font-size: 18px;
            cursor: pointer;
            border-radius: 8px;
        }
        .explore-button:hover {
            background-color: #FF99CC;
        }

        .CourseMan{
            font-family: sans-serif;
            
        }

        .GridView{
            text-align:center;
        }

        .title-text{
            padding-top:30px;
            text-align: center;
            padding-bottom:100px;

        }

        .title-text p{
            margin:auto;
            font-size: 20px;
            color:#ffffff;
            font-weight: bold;
            position: relative;
            z-index:1;
            display: inline-block;
            padding-left: 10px;
        }

        .title-text p::after {
            content: '';
            width: 137px;
            height: 75px;
            background: linear-gradient(#FDEA9F,#FF7396);
            position: absolute;
            top: -30px;
            left: 0;
            z-index: -1;
            transform: rotate(10deg);
            border-top-left-radius: 87.5px;
            border-bottom-right-radius: 87.5px;
        }

    </style>

   
        <div class="CourseMan">
            <div class="Title"> 
                <h2>COURSE MANAGEMENT</h2>
                <br />
                <hr> 
             </div>
          
            
            <table style="width:100%;">
                <tr>
                    <td colspan="3" class="title-text"><p>List Course</p></td>

                
                </tr>
                <tr>
                    <td colspan="3">
                        <asp:Button ID="btnCourseList" runat="server" Text="Get Course List" OnClick="btnCourseList_Click" CssClass="explore-button" />
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <br />
                        <div class="GridView">
                        <asp:GridView ID="gvCourseList" runat="server" AutoGenerateColumns="False" DataKeyNames="courseID" DataSourceID="sdsCourseList" Width="1257px" BorderColor="#FF0066" BorderStyle="Dotted">
                            <Columns >
                                <asp:CommandField ShowSelectButton="True" />
                                <asp:BoundField DataField="courseID" HeaderText="courseID" ReadOnly="True" SortExpression="courseID" />
                                <asp:BoundField DataField="courseTitle" HeaderText="courseTitle" SortExpression="courseTitle" />
                                <asp:BoundField DataField="foodName" HeaderText="foodName" SortExpression="foodName" />
                                <asp:BoundField DataField="status" HeaderText="status" SortExpression="status" />
                            </Columns>
                        </asp:GridView>

                        </div>
                        <br />
                        <asp:SqlDataSource ID="sdsCourseList" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" DeleteCommand="DELETE FROM [Course] WHERE [courseID] = @courseID" InsertCommand="INSERT INTO [Course] ([courseID], [courseTitle], [foodName], [status]) VALUES (@courseID, @courseTitle, @foodName, @status)" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [courseID], [courseTitle], [foodName], [status] FROM [Course]" UpdateCommand="UPDATE [Course] SET [courseTitle] = @courseTitle, [foodName] = @foodName, [status] = @status WHERE [courseID] = @courseID">
                            <DeleteParameters>
                                <asp:Parameter Name="courseID" Type="String" />
                            </DeleteParameters>
                            <InsertParameters>
                                <asp:Parameter Name="courseID" Type="String" />
                                <asp:Parameter Name="courseTitle" Type="String" />
                                <asp:Parameter Name="foodName" Type="String" />
                                <asp:Parameter Name="status" Type="String" />
                            </InsertParameters>
                            <UpdateParameters>
                                <asp:Parameter Name="courseTitle" Type="String" />
                                <asp:Parameter Name="foodName" Type="String" />
                                <asp:Parameter Name="status" Type="String" />
                                <asp:Parameter Name="courseID" Type="String" />
                            </UpdateParameters>
                        </asp:SqlDataSource>
                        <br />
                        <asp:Label ID="lblCourseDetail" runat="server"></asp:Label>
                        <br />
                        <asp:DetailsView ID="dvCourseDetail" runat="server" AutoGenerateRows="False" DataKeyNames="courseID" DataSourceID="sdsCourseDetail" Height="50px" Width="100%">
                            <Fields>
                                <asp:BoundField DataField="courseID" HeaderText="courseID" ReadOnly="True" SortExpression="courseID" />
                                <asp:BoundField DataField="courseTitle" HeaderText="courseTitle" SortExpression="courseTitle" />
                                <asp:BoundField DataField="courseDescription" HeaderText="courseDescription" SortExpression="courseDescription" />
                                <asp:BoundField DataField="coursePrice" HeaderText="coursePrice" SortExpression="coursePrice" />
                                <asp:BoundField DataField="foodName" HeaderText="foodName" SortExpression="foodName" />
                                <asp:BoundField DataField="category" HeaderText="category" SortExpression="category" />
                                <asp:BoundField DataField="ingredient" HeaderText="ingredient" SortExpression="ingredient" />
                                <asp:BoundField DataField="recipe" HeaderText="recipe" SortExpression="recipe" />
                                <asp:BoundField DataField="status" HeaderText="status" SortExpression="status" />
                            </Fields>
                        </asp:DetailsView>
                        <br />
                        <asp:SqlDataSource ID="sdsCourseDetail" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT courseID, courseTitle, courseDescription, coursePrice, foodName, category, ingredient, recipe, status FROM Course WHERE (courseID = @courseID)">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="gvCourseList" Name="courseID" PropertyName="SelectedValue" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <br />
                        Click this button to change the status of the selected course (Available -&gt; Not Available, or vice versa)<br />
                        <asp:Button ID="btnChangeStatus" runat="server" Text="Change Status" CssClass="explore-button" OnClick="btnChangeStatus_Click" CausesValidation="False"/>
                        <br />
                        <br />
                        <asp:Label ID="lblChangeStatus" runat="server" ForeColor="Red"></asp:Label>
                        <br />
                    </td>
                </tr>
                <tr>
                    <td colspan="3" class="title-text"><p>Add Course</p></td>
                    <td class="auto-style2">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style1">New Course Title</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:TextBox ID="txtTitle" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" ErrorMessage="Please enter a title" ForeColor="Red">*</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Description</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDescription" runat="server" ControlToValidate="txtDescription" ErrorMessage="Please enter a description" ForeColor="Red">*</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Price (RM)</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:TextBox ID="txtPrice" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice" ErrorMessage="Please enter a price for this course" ForeColor="Red">*</asp:RequiredFieldValidator>
                        <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtPrice" ErrorMessage="Please enter a price in range 5.00 - 300.00" ForeColor="Red"  MinimumValue="5.00" MaximumValue="300.00" Type="Double">*</asp:RangeValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Food Name</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:TextBox ID="txtFoodName" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFoodName" runat="server" ControlToValidate="txtFoodName" ErrorMessage="Please enter a food name" ForeColor="Red">*</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Category</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:DropDownList ID="ddlCategory" runat="server">
                            <asp:ListItem Value="-">-- Select a Category --</asp:ListItem>
                            <asp:ListItem>Bread</asp:ListItem>
                            <asp:ListItem>Cake</asp:ListItem>
                            <asp:ListItem>Cookie</asp:ListItem>
                            <asp:ListItem>Dessert</asp:ListItem>
                            <asp:ListItem>Main Dish</asp:ListItem>
                            <asp:ListItem>Side Dish</asp:ListItem>
                        </asp:DropDownList>
                        <asp:Label ID="lblCategorySign" runat="server" ForeColor="Red" Text="*"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Ingredient</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:TextBox ID="txtIngredient" runat="server" Height="130px" Width="1048px" TextMode="MultiLine"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtIngredient" ErrorMessage="Please enter the ingredient(s) for the food." ForeColor="Red">*</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Recipe</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:TextBox ID="txtRecipe" runat="server" Height="130px" Width="1048px" TextMode="MultiLine"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvRecipe" runat="server" ControlToValidate="txtRecipe" ErrorMessage="Please enter the recipe for the food." ForeColor="Red">*</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td>
                        <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" />
                        <asp:Label ID="lblCategoryErrMsg" runat="server" ForeColor="Red" Text="Please select a valid category."></asp:Label>
                        <br />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td>
                        <asp:Button ID="btnAddCourse" runat="server" OnClick="btnAddCourse_Click" Text="Add" CssClass="explore-button"  />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td>
                        <asp:Label ID="lblAddCourseStatus" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>

        </div>
</asp:Content>