<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="asp.net_final_project.register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">

    <div class="container-fluid contact py-6 wow bounceInUp" data-wow-delay="0.1s">
        <div class="container">
            <div class="row g-0">

                <div class="col-1">
                    <img src="img/background-site.jpg"
                        class="img-fluid h-100 w-100 rounded-start"
                        style="object-fit: cover; opacity: 0.7;" alt="">
                </div>

                <div class="col-10">

                    <div class="border-bottom border-top border-primary bg-light py-5 px-4">

                        <div class="text-center">
                            <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Register
                            </small>

                            <h1 class="display-5 mb-5">Create Your Account</h1>
                        </div>

                        <div class="row g-4 form">

                            <!-- Name -->
                            <div class="col-lg-6 col-md-6">
                                <asp:TextBox ID="txtName" runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Enter Your Name">
                                </asp:TextBox>
                            </div>

                            <!-- Email -->
                            <div class="col-lg-6 col-md-6">
                                <asp:TextBox ID="txtEmail" runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Enter Your Email"
                                    TextMode="Email">
                                </asp:TextBox>
                            </div>

                            <!-- Mobile -->
                            <div class="col-lg-6 col-md-6">
                                <asp:TextBox ID="txtMobile" runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Enter Your Mobile Number"
                                    TextMode="Phone">
                                </asp:TextBox>
                            </div>

                            <!-- Password -->
                            <div class="col-lg-6 col-md-6">
                                <asp:TextBox ID="txtPassword" runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Enter Your Password"
                                    TextMode="Password">
                                </asp:TextBox>
                            </div>

                            <!-- Save Button -->
                            <div class="col-12 text-center">

                                <asp:Button ID="Button1" runat="server"
                                    Text="Save"
                                    OnClick="Button1_Click" />

                                <br />
                                <br />

                                <!-- GridView -->

                                <asp:GridView ID="GridView1" runat="server"
                                    AutoGenerateColumns="False"
                                    OnRowCommand="GridView1_RowCommand">

                                    <Columns>

                                        <asp:TemplateField HeaderText="ID">
                                            <ItemTemplate>
                                                <asp:Label ID="Label1" runat="server"
                                                    Text='<%# Eval("Id") %>'>
                                                </asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Name">
                                            <ItemTemplate>
                                                <asp:Label ID="Label2" runat="server"
                                                    Text='<%# Eval("Name") %>'>
                                                </asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Email">
                                            <ItemTemplate>
                                                <asp:Label ID="Label3" runat="server"
                                                    Text='<%# Eval("Email") %>'>
                                                </asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Mobile">
                                            <ItemTemplate>
                                                <asp:Label ID="Label4" runat="server"
                                                    Text='<%# Eval("Mobile") %>'>
                                                </asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Password">
                                            <ItemTemplate>
                                                <asp:Label ID="Label5" runat="server"
                                                    Text='<%# Eval("Password") %>'>
                                                </asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Edit">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="LinkButton1"
                                                    runat="server"
                                                    CommandArgument='<%# Eval("Id") %>'
                                                    CommandName="cmd_edt">
                                                    Edit
                                                </asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Delete">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="LinkButton2"
                                                    runat="server"
                                                    CommandArgument='<%# Eval("Id") %>'
                                                    CommandName="cmd_del">
                                                    Delete
                                                </asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                    </Columns>

                                </asp:GridView>

                            </div>

                        </div>

                    </div>

                </div>

                <div class="col-1">
                    <img src="img/background-site.jpg"
                        class="img-fluid h-100 w-100 rounded-end"
                        style="object-fit: cover; opacity: 0.7;" alt="">
                    <br />
                </div>

            </div>
        </div>
    </div>
    <br />
    <br />

    <a href="login.aspx">Already have an account? Login</a>

</asp:Content>
