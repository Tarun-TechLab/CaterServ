<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="hotel.aspx.cs" Inherits="asp.net_final_project.hotel" %>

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

                            <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Hotel
                            </small>

                            <h1 class="display-5 mb-5">Add Menu</h1>

                        </div>
                        <a href="showhotel.aspx">Show menu</a>
                        <div class="row g-4 form">

                            <!-- Hotel Name -->
                            <div class="col-lg-6 col-md-6">

                                <asp:TextBox ID="txtHotelName"
                                    runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Menu Name">
                                </asp:TextBox>

                            </div>

                            <!-- Owner Name -->
                            <div class="col-lg-6 col-md-6">

                                <asp:TextBox ID="txtOwnerName"
                                    runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Owner Name">
                                </asp:TextBox>

                            </div>

                            <!-- Email -->
                            <div class="col-lg-6 col-md-6">

                                <asp:TextBox ID="txtEmail"
                                    runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Email"
                                    TextMode="Email">
                                </asp:TextBox>

                            </div>

                            <!-- Mobile -->
                            <div class="col-lg-6 col-md-6">

                                <asp:TextBox ID="txtMobile"
                                    runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Mobile"
                                    TextMode="Phone">
                                </asp:TextBox>

                            </div>

                            <!-- Address -->
                            <div class="col-lg-6 col-md-6">

                                <asp:TextBox ID="txtAddress"
                                    runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Address"
                                    TextMode="MultiLine">
                                </asp:TextBox>

                            </div>

                            <!-- City -->
                            <div class="col-lg-6 col-md-6">

                                <asp:TextBox ID="txtCity"
                                    runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="City">
                                </asp:TextBox>

                            </div>

                            <!-- Hotel Type -->
                            <div class="col-lg-6 col-md-6">

                                <asp:DropDownList ID="ddlHotelType"
                                    runat="server"
                                    CssClass="form-select border-primary p-2">

                                    <asp:ListItem Text="Select Hotel Type" Value=""></asp:ListItem>
                                    <asp:ListItem Text="Panjabi" Value="Panjabi"></asp:ListItem>
                                    <asp:ListItem Text="Gujarati" Value="Gujarati"></asp:ListItem>

                                </asp:DropDownList>

                            </div>

                            <!-- Description -->
                            <div class="col-lg-6 col-md-6">

                                <asp:TextBox ID="txtDescription"
                                    runat="server"
                                    CssClass="form-control border-primary p-2"
                                    placeholder="Description"
                                    TextMode="MultiLine">
                                </asp:TextBox>
x
                            </div>

                            <!-- Hotel Image -->
                            <div class="col-lg-6 col-md-6">

                                <asp:FileUpload ID="FileUpload1"
                                    runat="server"
                                    CssClass="form-control border-primary p-2" />

                            </div>

                    
                   
                            <!-- Save -->
                            <div class="col-12 text-center">

                                <asp:Button ID="Button1"
                                    runat="server"
                                    Text="Save"
                                    OnClick="Button1_Click" />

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
