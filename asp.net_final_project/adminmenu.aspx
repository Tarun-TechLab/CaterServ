<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="adminmenu.aspx.cs" Inherits="asp.net_final_project.adminmenu" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">

        <!-- Hero Start -->
        <div class="container-fluid bg-light py-4">
            <div class="container text-center">
                <h1 class="display-1 mb-0">Manage Menu</h1>
            </div>
        </div>
        <!-- Hero End -->


        <!-- Manage Menu Start -->
        <div class="container-fluid py-6">
            <div class="container">
                <div class="text-center mb-5">
                    <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Admin Only</small>
                    <h1 class="display-5 mb-3">Add, Edit &amp; Remove Dishes</h1>
                    <a href="admin.aspx" class="btn btn-primary py-2 px-4 rounded-pill">Back to Admin Panel</a>
                </div>

                <!-- Dish form -->
                <div class="border border-primary rounded p-4 mb-4 bg-light">
                    <h5 class="mb-3">Dish Details</h5>
                    <div class="row g-3 align-items-end">
                        <div class="col-md-4">
                            <label class="form-label">Dish name</label>
                            <asp:TextBox ID="txtDishName" runat="server" CssClass="form-control border-primary p-2" placeholder="e.g. Aloo Paratha"></asp:TextBox>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label">Price (Rs.)</label>
                            <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control border-primary p-2" placeholder="e.g. 80" TextMode="Number"></asp:TextBox>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">Menu</label>
                            <asp:DropDownList ID="ddlFoodType" runat="server" CssClass="form-select border-primary p-2">
                                <asp:ListItem Text="Punjabi" Value="Punjabi"></asp:ListItem>
                                <asp:ListItem Text="Gujarati" Value="Gujarati"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">Photo</label>
                            <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control border-primary p-2" />
                        </div>
                        <div class="col-md-9">
                            <label class="form-label">Description</label>
                            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control border-primary p-2" placeholder="A short line about the dish"></asp:TextBox>
                        </div>
                        <div class="col-md-3">
                            <asp:Button ID="Button1" runat="server" Text="Save" CssClass="btn btn-primary w-100 py-2 rounded-pill" OnClick="Button1_Click" />
                        </div>
                    </div>
                    <asp:Label ID="Label1" runat="server" CssClass="d-block mt-3 fw-bold text-primary"></asp:Label>
                </div>

                <!-- Dish list -->
                <h4 class="mb-3">Dishes On The Menu</h4>
                <div class="table-responsive">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered bg-white align-middle" OnRowCommand="GridView1_RowCommand">
                        <Columns>
                            <asp:TemplateField HeaderText="Photo">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" runat="server" CssClass="rounded-circle dish-thumb" ImageUrl='<%# "~/MenuImages/" + Eval("Image") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Dish">
                                <ItemTemplate>
                                    <%# Eval("DishName") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Menu">
                                <ItemTemplate>
                                    <%# Eval("FoodType") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Price (Rs.)">
                                <ItemTemplate>
                                    <%# Eval("Price") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Description">
                                <ItemTemplate>
                                    <%# Eval("Description") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:LinkButton ID="LinkButton1" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_edt">Edit</asp:LinkButton>
                                    <br />
                                    <asp:LinkButton ID="LinkButton2" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_del">Delete</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
        <!-- Manage Menu End -->

</asp:Content>