<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="event.aspx.cs" Inherits="asp.net_final_project._event" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">

        


        <!-- Hero Start -->
        <div class="container-fluid bg-light py-4">
            <div class="container text-center">
                <h1 class="display-1 mb-0">Events</h1>
            </div>
        </div>
        <!-- Hero End -->


        <!-- Events Start -->
        <div class="container-fluid event py-6">
            <div class="container">
                <div class="text-center">
                    <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Latest Events</small>
                    <h1 class="display-5 mb-5">Our Social &amp; Professional Events Gallery</h1>
                </div>
                <div class="tab-class text-center">
                    <ul class="nav nav-pills d-inline-flex justify-content-center mb-5">
                        <li class="nav-item p-2">
                            <a class="d-flex mx-2 py-2 border border-primary bg-light rounded-pill active" data-bs-toggle="pill" href="#tab-1">
                                <span class="text-dark" style="width: 150px;">All Events</span>
                            </a>
                        </li>
                        <li class="nav-item p-2">
                            <a class="d-flex mx-2 py-2 border border-primary bg-light rounded-pill" data-bs-toggle="pill" href="#tab-2">
                                <span class="text-dark" style="width: 150px;">Wedding</span>
                            </a>
                        </li>
                        <li class="nav-item p-2">
                            <a class="d-flex mx-2 py-2 border border-primary bg-light rounded-pill" data-bs-toggle="pill" href="#tab-3">
                                <span class="text-dark" style="width: 150px;">Corporate</span>
                            </a>
                        </li>
                        <li class="nav-item p-2">
                            <a class="d-flex mx-2 py-2 border border-primary bg-light rounded-pill" data-bs-toggle="pill" href="#tab-4">
                                <span class="text-dark" style="width: 150px;">Casual</span>
                            </a>
                        </li>
                    </ul>
                    <div class="tab-content">
                        <div id="tab-1" class="tab-pane fade show p-0 active">
                            <div class="row g-4">
                                <div class="col-lg-12">
                                    <div class="row g-4">
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Wedding-01.jpg" alt="Wedding event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Wedding</h4>
                                                    <a href="img/events/Wedding-01.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Wedding-02.jpg" alt="Wedding event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Wedding</h4>
                                                    <a href="img/events/Wedding-02.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Wedding-03.jpg" alt="Wedding event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Wedding</h4>
                                                    <a href="img/events/Wedding-03.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Wedding-04.jpg" alt="Wedding event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Wedding</h4>
                                                    <a href="img/events/Wedding-04.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Corporate-01.jpg" alt="Corporate event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Corporate</h4>
                                                    <a href="img/events/Corporate-01.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Corporate-02.jpg" alt="Corporate event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Corporate</h4>
                                                    <a href="img/events/Corporate-02.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Corporate-03.jpg" alt="Corporate event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Corporate</h4>
                                                    <a href="img/events/Corporate-03.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Corporate-04.jpg" alt="Corporate event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Corporate</h4>
                                                    <a href="img/events/Corporate-04.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Corporate-05.jpg" alt="Corporate event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Corporate</h4>
                                                    <a href="img/events/Corporate-05.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-01.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-01.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-02.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-02.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-03.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-03.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-04.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-04.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-05.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-05.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-06.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-06.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-07.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-07.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-08.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-08.jpg" data-lightbox="event-all" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div id="tab-2" class="tab-pane fade show p-0">
                            <div class="row g-4">
                                <div class="col-lg-12">
                                    <div class="row g-4">
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Wedding-01.jpg" alt="Wedding event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Wedding</h4>
                                                    <a href="img/events/Wedding-01.jpg" data-lightbox="event-wedding" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Wedding-02.jpg" alt="Wedding event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Wedding</h4>
                                                    <a href="img/events/Wedding-02.jpg" data-lightbox="event-wedding" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Wedding-03.jpg" alt="Wedding event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Wedding</h4>
                                                    <a href="img/events/Wedding-03.jpg" data-lightbox="event-wedding" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Wedding-04.jpg" alt="Wedding event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Wedding</h4>
                                                    <a href="img/events/Wedding-04.jpg" data-lightbox="event-wedding" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div id="tab-3" class="tab-pane fade show p-0">
                            <div class="row g-4">
                                <div class="col-lg-12">
                                    <div class="row g-4">
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Corporate-01.jpg" alt="Corporate event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Corporate</h4>
                                                    <a href="img/events/Corporate-01.jpg" data-lightbox="event-corporate" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Corporate-02.jpg" alt="Corporate event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Corporate</h4>
                                                    <a href="img/events/Corporate-02.jpg" data-lightbox="event-corporate" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Corporate-03.jpg" alt="Corporate event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Corporate</h4>
                                                    <a href="img/events/Corporate-03.jpg" data-lightbox="event-corporate" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Corporate-04.jpg" alt="Corporate event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Corporate</h4>
                                                    <a href="img/events/Corporate-04.jpg" data-lightbox="event-corporate" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Corporate-05.jpg" alt="Corporate event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Corporate</h4>
                                                    <a href="img/events/Corporate-05.jpg" data-lightbox="event-corporate" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div id="tab-4" class="tab-pane fade show p-0">
                            <div class="row g-4">
                                <div class="col-lg-12">
                                    <div class="row g-4">
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-01.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-01.jpg" data-lightbox="event-casual" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-02.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-02.jpg" data-lightbox="event-casual" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-03.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-03.jpg" data-lightbox="event-casual" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-04.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-04.jpg" data-lightbox="event-casual" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-05.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-05.jpg" data-lightbox="event-casual" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-06.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-06.jpg" data-lightbox="event-casual" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-07.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-07.jpg" data-lightbox="event-casual" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-6 col-lg-3">
                                            <div class="event-img position-relative">
                                                <img class="img-fluid rounded w-100" src="img/events/Casual-08.jpg" alt="Casual event">
                                                <div class="event-overlay d-flex flex-column p-4">
                                                    <h4 class="me-auto">Casual</h4>
                                                    <a href="img/events/Casual-08.jpg" data-lightbox="event-casual" class="my-auto"><i class="fas fa-search-plus text-dark fa-2x"></i></a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Events End -->


        <!-- Event Types Start -->
        <div class="container-fluid bg-white py-6">
            <div class="container">
                <div class="text-center mb-4">
                    <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Types of Events</small>
                    <h1 class="display-5 mb-0">What We Cater</h1>
                </div>
                <div class="row g-5 align-items-center py-4">
                        <div class="col-lg-6">
                            <img src="img/events/Wedding-03.jpg" class="img-fluid rounded w-100" alt="Wedding event" style="max-height: 420px; object-fit: cover;">
                        </div>
                        <div class="col-lg-6">
                            <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Wedding</small>
                            <h1 class="display-6 mb-3">Wedding Events</h1>
                            <p class="mb-4">From the mehndi to the reception, we cater every function of a multi-day Indian wedding — a live Punjabi counter, a full Gujarati thali, and a menu that scales from an intimate 50 guests to a reception of 500 or more.</p>
                            <a href="re.aspx" class="btn btn-primary py-2 px-4 rounded-pill">Book a Wedding Event</a>
                        </div>
                </div>
                <div class="row g-5 align-items-center py-4">
                        <div class="col-lg-6">
                            <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Corporate</small>
                            <h1 class="display-6 mb-3">Corporate Events</h1>
                            <p class="mb-4">Conferences, product launches and office celebrations, catered on schedule and served without disrupting the agenda. A light Gujarati spread for a working lunch, or a full Punjabi dinner for an evening event.</p>
                            <a href="re.aspx" class="btn btn-primary py-2 px-4 rounded-pill">Book a Corporate Event</a>
                        </div>
                        <div class="col-lg-6">
                            <img src="img/events/Corporate-02.jpg" class="img-fluid rounded w-100" alt="Corporate event" style="max-height: 420px; object-fit: cover;">
                        </div>
                </div>
                <div class="row g-5 align-items-center py-4">
                        <div class="col-lg-6">
                            <img src="img/events/Casual-06.jpg" class="img-fluid rounded w-100" alt="Casual event" style="max-height: 420px; object-fit: cover;">
                        </div>
                        <div class="col-lg-6">
                            <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Casual</small>
                            <h1 class="display-6 mb-3">Casual Events</h1>
                            <p class="mb-4">Birthdays, house parties and family get-togethers, catered without the formality. A relaxed buffet or a handful of trays — comfort favourites from both menus, portioned for smaller groups.</p>
                            <a href="re.aspx" class="btn btn-primary py-2 px-4 rounded-pill">Book a Casual Event</a>
                        </div>
                </div>
            </div>
        </div>
        <!-- Event Types End -->


        

</asp:Content>
