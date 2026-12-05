<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="profile.aspx.cs" Inherits="asp.net_final_project.profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">

        <!-- Hero Start -->
        <div class="container-fluid bg-light py-4">
            <div class="container text-center">
                <h1 class="display-1 mb-0">My Profile</h1>
            </div>
        </div>
        <!-- Hero End -->


        <!-- Profile Start -->
        <div class="container-fluid py-6">
            <div class="container">
                <div class="row g-4">
                    <div class="col-lg-3">
                        <div class="border border-primary rounded p-4 text-center mb-4">
                            <i class="fas fa-user-circle fa-4x text-primary mb-3"></i>
                            <h4 class="mb-1"><asp:Label ID="lblName" runat="server"></asp:Label></h4>
                            <p class="mb-1"><asp:Label ID="lblEmail" runat="server"></asp:Label></p>
                            <p class="mb-3"><asp:Label ID="lblMobile" runat="server"></asp:Label></p>
                            <p class="mb-3">Tickets so far: <asp:Label ID="lblTickets" runat="server" CssClass="fw-bold text-primary" Text="0"></asp:Label></p>
                            <a href="re.aspx" class="btn btn-primary py-2 px-4 rounded-pill">Book Now</a>
                        </div>
                    </div>
                    <div class="col-lg-9">
                        <h4 class="mb-4">Your Tickets</h4>
                        <div class="table-responsive">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered bg-white align-middle">
                                <Columns>
                                    <asp:TemplateField HeaderText="Ticket No">
                                        <ItemTemplate>
                                            <%# Eval("Id") %>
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
                                    <asp:TemplateField HeaderText="Booked On">
                                        <ItemTemplate>
                                            <%# Eval("BookDate") %>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                        <asp:Label ID="Label1" runat="server" CssClass="d-block mt-3 text-muted"></asp:Label>
                    </div>
                </div>
            </div>
        </div>
        <!-- Profile End -->

</asp:Content>