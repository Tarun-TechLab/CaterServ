<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="asp.net_final_project.login" %>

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

                            <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">
                                Login
                            </small>

                            <h1 class="display-5 mb-5">Login To Your Account</h1>

                        </div>

                        <div class="row g-4 form">

                            <!-- Email -->
                            <div class="col-lg-6 col-md-6 offset-lg-3">

                                <asp:TextBox ID="txtEmail" runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Enter Your Email"
                                    TextMode="Email">
                                </asp:TextBox>

                            </div>

                            <!-- Password -->
                            <div class="col-lg-6 col-md-6 offset-lg-3">

                                <asp:TextBox ID="txtPassword" runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Enter Your Password"
                                    TextMode="Password">
                                </asp:TextBox>

                            </div>

                            <!-- Login Button -->
                            <div class="col-12 text-center">

                                <asp:Button ID="Button1"
                                    runat="server"
                                    Text="Login"
                                    OnClick="Button1_Click" />

                                <br />
                                <br />

                                <asp:Label ID="Label1"
                                    runat="server"
                                    Text="">
                                </asp:Label>

                                <br />
                                <br />

                                <a href="register.aspx">    
                                    Don't have an account? Register
                                </a>

                            </div>

                        </div>

                    </div>

                </div>

                <div class="col-1">

                    <img src="img/background-site.jpg"
                        class="img-fluid h-100 w-100 rounded-end"
                        style="object-fit: cover; opacity: 0.7;" alt="">

                </div>

            </div>
        </div>
    </div>

</asp:Content>