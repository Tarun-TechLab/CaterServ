<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="admin.aspx.cs" Inherits="asp.net_final_project.admin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">

        <!-- Hero Start -->
        <div class="container-fluid bg-light py-4">
            <div class="container text-center">
                <h1 class="display-1 mb-0">Admin Panel</h1>
            </div>
        </div>
        <!-- Hero End -->


        <!-- Admin Panel Start -->
        <div class="container-fluid py-6">
            <div class="container">
                <div class="text-center mb-5">
                    <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Admin Only</small>
                    <h1 class="display-5 mb-3">Bookings &amp; Users</h1>
                    <asp:Label ID="lblAdmin" runat="server" CssClass="d-block mb-3"></asp:Label>
                    <a href="adminmenu.aspx" class="btn btn-primary py-2 px-4 rounded-pill">Manage Menu</a>
                </div>

                <!-- Key figures -->
                <div class="row g-4 mb-5">
                    <div class="col-lg-3 col-md-4 col-6">
                        <div class="border border-primary rounded p-3 text-center h-100 bg-white">
                            <i class="fas fa-users fa-2x text-primary mb-2"></i>
                            <h2 class="text-primary mb-1"><asp:Label ID="lblUsers" runat="server" Text="0"></asp:Label></h2>
                            <small class="text-muted">Total Users</small>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-4 col-6">
                        <div class="border border-primary rounded p-3 text-center h-100 bg-white">
                            <i class="fas fa-clipboard-list fa-2x text-primary mb-2"></i>
                            <h2 class="text-primary mb-1"><asp:Label ID="lblBookings" runat="server" Text="0"></asp:Label></h2>
                            <small class="text-muted">Total Bookings</small>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-4 col-6">
                        <div class="border border-primary rounded p-3 text-center h-100 bg-white">
                            <i class="fas fa-hourglass-half fa-2x text-primary mb-2"></i>
                            <h2 class="text-primary mb-1"><asp:Label ID="lblPending" runat="server" Text="0"></asp:Label></h2>
                            <small class="text-muted">Pending</small>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-4 col-6">
                        <div class="border border-primary rounded p-3 text-center h-100 bg-white">
                            <i class="fas fa-spinner fa-2x text-primary mb-2"></i>
                            <h2 class="text-primary mb-1"><asp:Label ID="lblProcess" runat="server" Text="0"></asp:Label></h2>
                            <small class="text-muted">In Process</small>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-4 col-6">
                        <div class="border border-primary rounded p-3 text-center h-100 bg-white">
                            <i class="fas fa-check-circle fa-2x text-primary mb-2"></i>
                            <h2 class="text-primary mb-1"><asp:Label ID="lblConfirmed" runat="server" Text="0"></asp:Label></h2>
                            <small class="text-muted">Confirmed</small>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-4 col-6">
                        <div class="border border-primary rounded p-3 text-center h-100 bg-white">
                            <i class="fas fa-times-circle fa-2x text-primary mb-2"></i>
                            <h2 class="text-primary mb-1"><asp:Label ID="lblDenied" runat="server" Text="0"></asp:Label></h2>
                            <small class="text-muted">Denied</small>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-4 col-6">
                        <div class="border border-primary rounded p-3 text-center h-100 bg-white">
                            <i class="fas fa-rupee-sign fa-2x text-primary mb-2"></i>
                            <h2 class="text-primary mb-1"><asp:Label ID="lblRevenue" runat="server" Text="0"></asp:Label></h2>
                            <small class="text-muted">Confirmed Revenue (Rs.)</small>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-4 col-6">
                        <div class="border border-primary rounded p-3 text-center h-100 bg-white">
                            <i class="fas fa-utensils fa-2x text-primary mb-2"></i>
                            <h2 class="text-primary mb-1"><asp:Label ID="lblDishes" runat="server" Text="0"></asp:Label></h2>
                            <small class="text-muted">Dishes On Menu</small>
                        </div>
                    </div>
                </div>

                <!-- Update a ticket -->
                <div class="border border-primary rounded p-4 mb-4 bg-light">
                    <h5 class="mb-3">Update a Ticket</h5>
                    <div class="row g-3 align-items-end">
                        <div class="col-md-2">
                            <label class="form-label">Ticket</label>
                            <asp:Label ID="lblTicket" runat="server" CssClass="d-block fw-bold" Text="None selected"></asp:Label>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">Status</label>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select border-primary p-2">
                                <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                                <asp:ListItem Text="In Process" Value="In Process"></asp:ListItem>
                                <asp:ListItem Text="Confirmed" Value="Confirmed"></asp:ListItem>
                                <asp:ListItem Text="Denied" Value="Denied"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label">Est. time (minutes)</label>
                            <asp:TextBox ID="txtEstTime" runat="server" CssClass="form-control border-primary p-2" TextMode="Number"></asp:TextBox>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">Note for the customer</label>
                            <asp:TextBox ID="txtNote" runat="server" CssClass="form-control border-primary p-2"></asp:TextBox>
                        </div>
                        <div class="col-md-2">
                            <asp:Button ID="Button1" runat="server" Text="Update" CssClass="btn btn-primary w-100 py-2 rounded-pill" OnClick="Button1_Click" />
                        </div>
                    </div>
                    <asp:Label ID="Label1" runat="server" CssClass="d-block mt-3 fw-bold text-primary"></asp:Label>
                </div>

                <!-- Booking tickets -->
                <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
                    <h4 class="mb-0">Booking Tickets</h4>
                    <asp:DropDownList ID="ddlFilter" runat="server" CssClass="form-select border-primary p-2" Width="200px" AutoPostBack="True" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged">
                        <asp:ListItem Text="All Tickets" Value="All"></asp:ListItem>
                        <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                        <asp:ListItem Text="In Process" Value="In Process"></asp:ListItem>
                        <asp:ListItem Text="Confirmed" Value="Confirmed"></asp:ListItem>
                        <asp:ListItem Text="Denied" Value="Denied"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="table-responsive mb-4">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered bg-white align-middle" OnRowCommand="GridView1_RowCommand">
                        <Columns>
                            <asp:TemplateField HeaderText="Ticket No">
                                <ItemTemplate>
                                    <%# Eval("Id") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Customer">
                                <ItemTemplate>
                                    <%# Eval("UserEmail") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="State">
                                <ItemTemplate>
                                    <%# Eval("StateName") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="City">
                                <ItemTemplate>
                                    <%# Eval("City") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Event">
                                <ItemTemplate>
                                    <%# Eval("EventType") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Food">
                                <ItemTemplate>
                                    <%# Eval("FoodType") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Tables">
                                <ItemTemplate>
                                    <%# Eval("NoOfTables") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Guests">
                                <ItemTemplate>
                                    <%# Convert.ToInt32(Eval("NoOfTables")) * 4 %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Contact">
                                <ItemTemplate>
                                    <%# Eval("Mobile") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Event Date">
                                <ItemTemplate>
                                    <%# Eval("EventDate") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Dishes">
                                <ItemTemplate>
                                    <%# Eval("Dishes") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Total (Rs.)">
                                <ItemTemplate>
                                    <%# Eval("Total") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <%# Eval("Status") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Est. Time (min)">
                                <ItemTemplate>
                                    <%# Eval("EstTime") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Note">
                                <ItemTemplate>
                                    <%# Eval("Note") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Booked On">
                                <ItemTemplate>
                                    <%# Eval("BookDate") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:LinkButton ID="LinkButton1" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_edt">Edit</asp:LinkButton>
                                    <br />
                                    <asp:LinkButton ID="LinkButton2" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_app">Approve</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <hr class="my-5">

                <!-- Registered users -->
                <h4 class="mb-3">Registered Users</h4>
                <div class="table-responsive mb-4">
                    <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered bg-white align-middle">
                        <Columns>
                            <asp:TemplateField HeaderText="Name">
                                <ItemTemplate>
                                    <%# Eval("Name") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Email">
                                <ItemTemplate>
                                    <%# Eval("Email") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Mobile">
                                <ItemTemplate>
                                    <%# Eval("Mobile") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
        <!-- Admin Panel End -->

</asp:Content>