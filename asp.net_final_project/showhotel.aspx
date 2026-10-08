<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="showhotel.aspx.cs" Inherits="asp.net_final_project.showhotel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">

    <div class="container-fluid contact py-6 wow bounceInUp" data-wow-delay="0.1s">

        <div class="container">

            <div class="text-center">

                <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">
                    menu
                </small>

                <h1 class="display-5 mb-5">Our menu</h1>

            </div>


            <div class="row g-4">

                <asp:Repeater ID="Repeater1" runat="server">

                    <ItemTemplate>

                        <div class="col-lg-4 col-md-6">

                            <div class="border border-primary rounded p-3 bg-light">

                                <asp:Image ID="Image1"
                                    runat="server"
                                    ImageUrl='<%# "~/HotelImages/" + Eval("Image") %>'
                                    CssClass="img-fluid rounded w-100"
                                    Height="250px" />

                                <h4 class="mt-3">
                                    <%# Eval("HotelName") %>
                                </h4>

                                <p>
                                    <b>menu:</b>
                                    <%# Eval("OwnerName") %>
                                </p>

                                <p>
                                    <b>menu name</b>
                                    <%# Eval("HotelType") %>
                                </p>

                            </div>

                        </div>

                    </ItemTemplate>

                </asp:Repeater>

            </div>

        </div>

    </div>

</asp:Content>