<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CourseManagement.aspx.cs" Inherits="Savor___Skill.Staff.CourseManagement" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 216px;
        }
        .auto-style2 {
            width: 16px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h4>Course Management</h4>
            <br />
            <table style="width:100%;">
                <tr>
                    <td colspan="3">List Course</td>
                </tr>
                <tr>
                    <td colspan="3">
                        <asp:Button ID="btnCourseList" runat="server" Text="Get Course List" OnClick="btnCourseList_Click" />
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <br />
                        <asp:GridView ID="gvCourseList" runat="server" AutoGenerateColumns="False" DataKeyNames="courseID" DataSourceID="sdsCourseList">
                            <Columns>
                                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ShowSelectButton="True" />
                                <asp:BoundField DataField="courseID" HeaderText="courseID" ReadOnly="True" SortExpression="courseID" />
                                <asp:BoundField DataField="courseTitle" HeaderText="courseTitle" SortExpression="courseTitle" />
                                <asp:BoundField DataField="foodName" HeaderText="foodName" SortExpression="foodName" />
                            </Columns>
                        </asp:GridView>
                        <br />
                        <asp:SqlDataSource ID="sdsCourseList" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" DeleteCommand="DELETE FROM [Course] WHERE [courseID] = @courseID" InsertCommand="INSERT INTO [Course] ([courseID], [courseTitle], [foodName]) VALUES (@courseID, @courseTitle, @foodName)" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [courseID], [courseTitle], [foodName] FROM [Course]" UpdateCommand="UPDATE [Course] SET [courseTitle] = @courseTitle, [foodName] = @foodName WHERE [courseID] = @courseID">
                            <DeleteParameters>
                                <asp:Parameter Name="courseID" Type="String" />
                            </DeleteParameters>
                            <InsertParameters>
                                <asp:Parameter Name="courseID" Type="String" />
                                <asp:Parameter Name="courseTitle" Type="String" />
                                <asp:Parameter Name="foodName" Type="String" />
                            </InsertParameters>
                            <UpdateParameters>
                                <asp:Parameter Name="courseTitle" Type="String" />
                                <asp:Parameter Name="foodName" Type="String" />
                                <asp:Parameter Name="courseID" Type="String" />
                            </UpdateParameters>
                        </asp:SqlDataSource>
                        <br />
                        <asp:Label ID="lblCourseDetail" runat="server"></asp:Label>
                        <br />
                        <asp:DetailsView ID="dvCourseDetail" runat="server" AutoGenerateRows="False" DataKeyNames="courseID" DataSourceID="sdsCourseDetail" Height="50px" Width="125px">
                            <Fields>
                                <asp:BoundField DataField="courseID" HeaderText="courseID" ReadOnly="True" SortExpression="courseID" />
                                <asp:BoundField DataField="courseTitle" HeaderText="courseTitle" SortExpression="courseTitle" />
                                <asp:BoundField DataField="courseDescription" HeaderText="courseDescription" SortExpression="courseDescription" />
                                <asp:BoundField DataField="coursePrice" HeaderText="coursePrice" SortExpression="coursePrice" />
                                <asp:BoundField DataField="foodName" HeaderText="foodName" SortExpression="foodName" />
                                <asp:BoundField DataField="category" HeaderText="category" SortExpression="category" />
                                <asp:BoundField DataField="ingredient" HeaderText="ingredient" SortExpression="ingredient" />
                                <asp:BoundField DataField="recipe" HeaderText="recipe" SortExpression="recipe" />
                            </Fields>
                        </asp:DetailsView>
                        <br />
                        <asp:SqlDataSource ID="sdsCourseDetail" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT courseID, courseTitle, courseDescription, coursePrice, foodName, category, ingredient, recipe FROM Course WHERE (courseID = @courseID)">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="gvCourseList" Name="courseID" PropertyName="SelectedValue" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <br />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Add Course</td>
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
                        <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtPrice" ErrorMessage="Please enter a price in range 5.00 - 300.00" ForeColor="Red" MaximumValue="5.00" MinimumValue="300.00">*</asp:RangeValidator>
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
                        <asp:Button ID="btnAddCourse" runat="server" OnClick="btnAddCourse_Click" Text="Add" />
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
    </form>
</body>
</html>
