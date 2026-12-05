<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="re.aspx.cs" Inherits="asp.net_final_project.re" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">

        <!-- Hero Start -->
        <div class="container-fluid bg-light py-4">
            <div class="container text-center">
                <h1 class="display-1 mb-0">Booking</h1>
            </div>
        </div>
        <!-- Hero End -->


        <!-- Book Us Start -->
        <div class="container-fluid contact py-6">
            <div class="container">
                <div class="row g-0">
                    <div class="col-1">
                        <img src="img/background-site.jpg" class="img-fluid h-100 w-100 rounded-start" style="object-fit: cover; opacity: 0.7;" alt="">
                    </div>
                    <div class="col-10">
                        <div class="border-bottom border-top border-primary bg-light py-5 px-4">
                            <div class="text-center">
                                <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Book Us</small>
                                <h1 class="display-5 mb-5">Where you want Our Services</h1>
                            </div>
                            <div class="row g-4 form">
                                <!-- State -->
                                <div class="col-lg-4 col-md-6">
                                    <asp:DropDownList ID="ddlState" runat="server" CssClass="form-select border-primary p-2" AutoPostBack="True" OnSelectedIndexChanged="ddlState_SelectedIndexChanged">
                                        <asp:ListItem Text="Select State" Value=""></asp:ListItem>
                                        <asp:ListItem Text="Gujarat" Value="Gujarat"></asp:ListItem>
                                        <asp:ListItem Text="Punjab" Value="Punjab"></asp:ListItem>
                                        <asp:ListItem Text="Maharashtra" Value="Maharashtra"></asp:ListItem>
                                        <asp:ListItem Text="Rajasthan" Value="Rajasthan"></asp:ListItem>
                                        <asp:ListItem Text="Delhi" Value="Delhi"></asp:ListItem>
                                        <asp:ListItem Text="Karnataka" Value="Karnataka"></asp:ListItem>
                                        <asp:ListItem Text="Uttar Pradesh" Value="Uttar Pradesh"></asp:ListItem>
                                        <asp:ListItem Text="West Bengal" Value="West Bengal"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <!-- City -->
                                <div class="col-lg-4 col-md-6">
                                    <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-select border-primary p-2">
                                        <asp:ListItem Text="Select City" Value=""></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <!-- Event Type -->
                                <div class="col-lg-4 col-md-6">
                                    <asp:DropDownList ID="ddlEventType" runat="server" CssClass="form-select border-primary p-2">
                                        <asp:ListItem Text="Select Event Type" Value=""></asp:ListItem>
                                        <asp:ListItem Text="Wedding" Value="Wedding"></asp:ListItem>
                                        <asp:ListItem Text="Corporate" Value="Corporate"></asp:ListItem>
                                        <asp:ListItem Text="Casual" Value="Casual"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <!-- Food Type -->
                                <div class="col-lg-4 col-md-6">
                                    <asp:DropDownList ID="ddlFoodType" runat="server" CssClass="form-select border-primary p-2" AutoPostBack="True" OnSelectedIndexChanged="ddlFoodType_SelectedIndexChanged">
                                        <asp:ListItem Text="Select Food Type" Value=""></asp:ListItem>
                                        <asp:ListItem Text="Punjabi" Value="Punjabi"></asp:ListItem>
                                        <asp:ListItem Text="Gujarati" Value="Gujarati"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <!-- No. of Tables -->
                                <div class="col-lg-4 col-md-6">
                                    <asp:TextBox ID="txtTables" runat="server" CssClass="form-control border-primary p-2 booking-tables" placeholder="No. of Tables" TextMode="Number"></asp:TextBox>
                                    <small class="text-muted d-block mt-1 ps-1">1 table seats up to 4 guests &middot; <span class="booking-guest-estimate">Estimated guests: 0</span></small>
                                </div>
                                <!-- Contact Number -->
                                <div class="col-lg-4 col-md-6">
                                    <asp:TextBox ID="txtContact" runat="server" CssClass="form-control border-primary p-2" placeholder="Your Contact No." TextMode="Phone"></asp:TextBox>
                                </div>
                                <!-- Event Date -->
                                <div class="col-lg-4 col-md-6">
                                    <asp:TextBox ID="txtDate" runat="server" CssClass="form-control border-primary p-2" TextMode="Date"></asp:TextBox>
                                </div>
                                <!-- Email -->
                                <div class="col-lg-4 col-md-6">
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control border-primary p-2" placeholder="Enter Your Email" TextMode="Email"></asp:TextBox>
                                </div>
                                <!-- Dishes -->
                                <div class="col-12">
                                    <h5 class="text-start mb-3">Select Dishes &amp; Quantity</h5>
                                    <p class="text-start text-muted mb-3">Choose a food type above to see its dishes.</p>
                                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered bg-white align-middle text-start">
                                        <Columns>
                                            <asp:TemplateField HeaderText="Photo">
                                                <ItemTemplate>
                                                    <asp:Image ID="Image1" runat="server" CssClass="rounded-circle dish-thumb" ImageUrl='<%# "~/MenuImages/" + Eval("Image") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Dish">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblName" runat="server" Text='<%# Eval("DishName") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Price (Rs.)">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("Price") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Quantity">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select border-primary" Width="90px">
                                                    <asp:ListItem Text="0" Value="0"></asp:ListItem>
                                                    <asp:ListItem Text="1" Value="1"></asp:ListItem>
                                                    <asp:ListItem Text="2" Value="2"></asp:ListItem>
                                                    <asp:ListItem Text="3" Value="3"></asp:ListItem>
                                                    <asp:ListItem Text="4" Value="4"></asp:ListItem>
                                                    <asp:ListItem Text="5" Value="5"></asp:ListItem>
                                                    <asp:ListItem Text="6" Value="6"></asp:ListItem>
                                                    <asp:ListItem Text="7" Value="7"></asp:ListItem>
                                                    <asp:ListItem Text="8" Value="8"></asp:ListItem>
                                                    <asp:ListItem Text="9" Value="9"></asp:ListItem>
                                                    <asp:ListItem Text="10" Value="10"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                                <!-- Submit Button -->
                                <div class="col-12 text-center">
                                    <asp:Button ID="Button1" runat="server" Text="Submit Now" CssClass="btn btn-primary px-5 py-3 rounded-pill" OnClick="Button1_Click" />
                                    <br />
                                    <asp:Label ID="Label1" runat="server" CssClass="d-block mt-3 fw-bold text-primary"></asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-1">
                        <img src="img/background-site.jpg" class="img-fluid h-100 w-100 rounded-end" style="object-fit: cover; opacity: 0.7;" alt="">
                    </div>
                </div>
            </div>
        </div>
        <!-- Book Us End -->

</asp:Content>
