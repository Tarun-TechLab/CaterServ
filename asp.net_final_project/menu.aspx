<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="menu.aspx.cs" Inherits="asp.net_final_project.menu" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">

        


        <!-- Hero Start -->
        <div class="container-fluid bg-light py-4">
            <div class="container text-center">
                <h1 class="display-1 mb-0">Menu</h1>
            </div>
        </div>
        <!-- Hero End -->


        <!-- Menu Start -->
        <div class="container-fluid menu py-6">
            <div class="container">
                <div class="text-center">
                    <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Our Menu</small>
                    <h1 class="display-5 mb-5">Authentic Punjabi &amp; Gujarati Delicacies</h1>
                </div>
                <div class="tab-class text-center">
                    <ul class="nav nav-pills d-inline-flex justify-content-center mb-5">
                        <li class="nav-item p-2">
                            <a class="d-flex py-2 mx-2 border border-primary bg-white rounded-pill active" data-bs-toggle="pill" href="#tab-punjabi">
                                <span class="text-dark" style="width: 150px;">Punjabi</span>
                            </a>
                        </li>
                        <li class="nav-item p-2">
                            <a class="d-flex py-2 mx-2 border border-primary bg-white rounded-pill" data-bs-toggle="pill" href="#tab-gujarati">
                                <span class="text-dark" style="width: 150px;">Gujarati</span>
                            </a>
                        </li>
                    </ul>
                    <div class="tab-content">
                        <div id="tab-punjabi" class="tab-pane fade show active p-0">
                            <asp:DataList ID="DataList1" runat="server" RepeatColumns="2" RepeatDirection="Horizontal" Width="100%" CellPadding="12" ItemStyle-Width="50%" ItemStyle-VerticalAlign="Top">
                                <ItemTemplate>
                                    <div class="menu-item d-flex align-items-center">
                                        <asp:Image ID="Image1" runat="server" CssClass="flex-shrink-0 img-fluid rounded-circle dish-photo" ImageUrl='<%# "~/MenuImages/" + Eval("Image") %>' />
                                        <div class="w-100 d-flex flex-column text-start ps-4">
                                            <div class="d-flex justify-content-between border-bottom border-primary pb-2 mb-2">
                                                <h4><%# Eval("DishName") %></h4>
                                                <h4 class="text-primary">&#8377;<%# Eval("Price") %></h4>
                                            </div>
                                            <p class="mb-0"><%# Eval("Description") %></p>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:DataList>
                        </div>
                        <div id="tab-gujarati" class="tab-pane fade p-0">
                            <asp:DataList ID="DataList2" runat="server" RepeatColumns="2" RepeatDirection="Horizontal" Width="100%" CellPadding="12" ItemStyle-Width="50%" ItemStyle-VerticalAlign="Top">
                                <ItemTemplate>
                                    <div class="menu-item d-flex align-items-center">
                                        <asp:Image ID="Image1" runat="server" CssClass="flex-shrink-0 img-fluid rounded-circle dish-photo" ImageUrl='<%# "~/MenuImages/" + Eval("Image") %>' />
                                        <div class="w-100 d-flex flex-column text-start ps-4">
                                            <div class="d-flex justify-content-between border-bottom border-primary pb-2 mb-2">
                                                <h4><%# Eval("DishName") %></h4>
                                                <h4 class="text-primary">&#8377;<%# Eval("Price") %></h4>
                                            </div>
                                            <p class="mb-0"><%# Eval("Description") %></p>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:DataList>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Menu End -->

</asp:Content>