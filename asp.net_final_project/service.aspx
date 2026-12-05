<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="service.aspx.cs" Inherits="asp.net_final_project.service" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">

        


        <!-- Hero Start -->
        <div class="container-fluid bg-light py-4">
            <div class="container text-center">
                <h1 class="display-1 mb-0">Services</h1>
            </div>
        </div>
        <!-- Hero End -->


        <!-- Service Start -->
        <div class="container-fluid service py-6">
            <div class="container">
                <div class="text-center">
                    <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Our Services</small>
                    <h1 class="display-5 mb-5">What We Offer</h1>
                </div>
                <div class="row g-4">
                    <div class="col-lg-3 col-md-6">
                        <div class="bg-light rounded service-item h-100">
                            <img src="img/events/Wedding-02.jpg" class="img-fluid rounded-top w-100 dish-photo-wide" alt="Wedding Services">
                            <div class="p-4 text-center">
                                <i class="fas fa-ring fa-3x text-primary mb-3"></i>
                                <h4 class="mb-3">Wedding Services</h4>
                                <p class="mb-4">A dedicated wedding menu spanning mehndi, sangeet and the reception — a live Punjabi counter alongside a full Gujarati thali.</p>
                                <a href="#wedding-services" class="btn btn-primary px-4 py-2 rounded-pill">Read More</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <div class="bg-light rounded service-item h-100">
                            <img src="img/events/Corporate-04.jpg" class="img-fluid rounded-top w-100 dish-photo-wide" alt="Corporate Catering">
                            <div class="p-4 text-center">
                                <i class="fas fa-briefcase fa-3x text-primary mb-3"></i>
                                <h4 class="mb-3">Corporate Catering</h4>
                                <p class="mb-4">On-time, professional catering for conferences, launches and office celebrations — from a working lunch to a formal dinner.</p>
                                <a href="#corporate-catering" class="btn btn-primary px-4 py-2 rounded-pill">Read More</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <div class="bg-light rounded service-item h-100">
                            <img src="img/events/Corporate-05.jpg" class="img-fluid rounded-top w-100 dish-photo-wide" alt="Sit-down Catering">
                            <div class="p-4 text-center">
                                <i class="fas fa-wheelchair fa-3x text-primary mb-3"></i>
                                <h4 class="mb-3">Sit-down Catering</h4>
                                <p class="mb-4">Formal, plated service for guests who are seated for the meal — waitstaff, courses, and a menu paced to the evening.</p>
                                <a href="#sit-down-catering" class="btn btn-primary px-4 py-2 rounded-pill">Read More</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <div class="bg-light rounded service-item h-100">
                            <img src="img/events/Casual-04.jpg" class="img-fluid rounded-top w-100 dish-photo-wide" alt="Buffet Catering">
                            <div class="p-4 text-center">
                                <i class="fas fa-utensils fa-3x text-primary mb-3"></i>
                                <h4 class="mb-3">Buffet Catering</h4>
                                <p class="mb-4">Self-serve stations with a wide spread of Punjabi and Gujarati dishes — flexible for casual parties and larger, informal gatherings.</p>
                                <a href="#buffet-catering" class="btn btn-primary px-4 py-2 rounded-pill">Read More</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Service End -->


        <!-- Service Details Start -->
        <div class="container-fluid bg-white py-6">
            <div class="container">
                <div class="text-center mb-4">
                    <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">In Detail</small>
                    <h1 class="display-5 mb-0">A Closer Look At Each Service</h1>
                </div>
                <div id="wedding-services" class="row g-5 align-items-center py-4">
                        <div class="col-lg-6">
                            <img src="img/events/Wedding-02.jpg" class="img-fluid rounded w-100" alt="Wedding Services" style="max-height: 420px; object-fit: cover;">
                        </div>
                        <div class="col-lg-6">
                            <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Wedding Services</small>
                            <h3 class="mb-3">A dedicated wedding menu spanning mehndi, sangeet and the reception — a live Punjabi counter alongside a full Gujarati thali.</h3>
                            <p class="mb-4">Our wedding catering is built around the scale and pace of a multi-day Indian wedding, where food has to keep coming across several functions and guest counts can run into the hundreds. We set up a live Punjabi counter serving fresh Garlic Naan, Paneer Tikka and Paneer Butter Masala, paired with a traditional Gujarati thali featuring Dhokla, Thepla and a proper sweet course. Every dish is vegetarian Punjabi or Gujarati, and portions scale from an intimate 50-guest mehndi to a reception of 500 or more. Live counters, plated service or a full buffet — the format is yours to choose.</p>
                            <a href="re.aspx" class="btn btn-primary py-2 px-4 rounded-pill">Book This Service</a>
                        </div>
                </div>
                <div id="corporate-catering" class="row g-5 align-items-center py-4">
                        <div class="col-lg-6">
                            <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Corporate Catering</small>
                            <h3 class="mb-3">On-time, professional catering for conferences, launches and office celebrations — from a working lunch to a formal dinner.</h3>
                            <p class="mb-4">Corporate events run on a schedule, and our catering is built to match it — food arrives hot, is laid out fast, and clears just as efficiently. For a working lunch or a tea break, we bring lighter Gujarati options like Chorafali, Dabeli and Sandwich Dhokla that are easy to eat between meetings. For a formal evening event, we shift to a full Punjabi spread with hot rotis and rich gravies, served buffet-style or plated. Discreet service and punctual delivery, with a menu suited to the tone of the event.</p>
                            <a href="re.aspx" class="btn btn-primary py-2 px-4 rounded-pill">Book This Service</a>
                        </div>
                        <div class="col-lg-6">
                            <img src="img/events/Corporate-04.jpg" class="img-fluid rounded w-100" alt="Corporate Catering" style="max-height: 420px; object-fit: cover;">
                        </div>
                </div>
                <div id="sit-down-catering" class="row g-5 align-items-center py-4">
                        <div class="col-lg-6">
                            <img src="img/events/Corporate-05.jpg" class="img-fluid rounded w-100" alt="Sit-down Catering" style="max-height: 420px; object-fit: cover;">
                        </div>
                        <div class="col-lg-6">
                            <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Sit-down Catering</small>
                            <h3 class="mb-3">Formal, plated service for guests who are seated for the meal — waitstaff, courses, and a menu paced to the evening.</h3>
                            <p class="mb-4">When guests are seated rather than serving themselves, both the food and the pacing need to be considered. Our sit-down service brings courses to the table in sequence — a starter such as Bajri Na Vada or Paneer Tikka, a main course built around Dal Makhani or Paneer Butter Masala with fresh rotis, and a proper dessert to close. Waitstaff manage the table and keep the evening moving without guests having to think about it. Popular for wedding receptions, formal anniversaries and smaller corporate dinners.</p>
                            <a href="re.aspx" class="btn btn-primary py-2 px-4 rounded-pill">Book This Service</a>
                        </div>
                </div>
                <div id="buffet-catering" class="row g-5 align-items-center py-4">
                        <div class="col-lg-6">
                            <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Buffet Catering</small>
                            <h3 class="mb-3">Self-serve stations with a wide spread of Punjabi and Gujarati dishes — flexible for casual parties and larger, informal gatherings.</h3>
                            <p class="mb-4">A buffet gives guests the freedom to choose what they want and come back for more, which makes it a natural fit for casual parties, birthdays and larger informal gatherings. We lay out a wide spread across both menus — Chole Bhature, Kulcha and Malai Lassi on the Punjabi side, Instant Oats Rava Dhokla, Dudhi Thepla and Chilli Cheese Toast on the Gujarati side — and replenish stations throughout the event so nothing runs low. A relaxed way to feed a crowd without the formality of table service.</p>
                            <a href="re.aspx" class="btn btn-primary py-2 px-4 rounded-pill">Book This Service</a>
                        </div>
                        <div class="col-lg-6">
                            <img src="img/events/Casual-04.jpg" class="img-fluid rounded w-100" alt="Buffet Catering" style="max-height: 420px; object-fit: cover;">
                        </div>
                </div>
            </div>
        </div>
        <!-- Service Details End -->


        <!-- Testimonial Start -->
        <div class="container-fluid py-6">
            <div class="container">
                <div class="text-center">
                    <small class="d-inline-block fw-bold text-dark text-uppercase bg-light border border-primary rounded-pill px-4 py-1 mb-3">Testimonial</small>
                    <h1 class="display-5 mb-5">What Our Customers says!</h1>
                </div>
                <div class="owl-carousel owl-theme testimonial-carousel testimonial-carousel-1 mb-4">
                    <div class="testimonial-item rounded bg-light">
                        <div class="d-flex mb-3">
                            <img src="img/testimonial-1.jpg" class="img-fluid rounded-circle flex-shrink-0" alt="">
                            <div class="position-absolute" style="top: 15px; right: 20px;">
                                <i class="fa fa-quote-right fa-2x"></i>
                            </div>
                            <div class="ps-3 my-auto">
                                <h4 class="mb-0">Person Name</h4>
                                <p class="m-0">Profession</p>
                            </div>
                        </div>
                        <div class="testimonial-content">
                            <div class="d-flex">
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                            </div>
                            <p class="fs-5 m-0 pt-3">Lorem ipsum dolor sit amet elit, sed do eiusmod tempor ut labore et dolore magna aliqua.</p>
                        </div>
                    </div>
                    <div class="testimonial-item rounded bg-light">
                        <div class="d-flex mb-3">
                            <img src="img/testimonial-2.jpg" class="img-fluid rounded-circle flex-shrink-0" alt="">
                            <div class="position-absolute" style="top: 15px; right: 20px;">
                                <i class="fa fa-quote-right fa-2x"></i>
                            </div>
                            <div class="ps-3 my-auto">
                                <h4 class="mb-0">Person Name</h4>
                                <p class="m-0">Profession</p>
                            </div>
                        </div>
                        <div class="testimonial-content">
                            <div class="d-flex">
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                            </div>
                            <p class="fs-5 m-0 pt-3">Lorem ipsum dolor sit amet elit, sed do eiusmod tempor ut labore et dolore magna aliqua.</p>
                        </div>
                    </div>
                    <div class="testimonial-item rounded bg-light">
                        <div class="d-flex mb-3">
                            <img src="img/testimonial-3.jpg" class="img-fluid rounded-circle flex-shrink-0" alt="">
                            <div class="position-absolute" style="top: 15px; right: 20px;">
                                <i class="fa fa-quote-right fa-2x"></i>
                            </div>
                            <div class="ps-3 my-auto">
                                <h4 class="mb-0">Person Name</h4>
                                <p class="m-0">Profession</p>
                            </div>
                        </div>
                        <div class="testimonial-content">
                            <div class="d-flex">
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                            </div>
                            <p class="fs-5 m-0 pt-3">Lorem ipsum dolor sit amet elit, sed do eiusmod tempor ut labore et dolore magna aliqua.</p>
                        </div>
                    </div>
                    <div class="testimonial-item rounded bg-light">
                        <div class="d-flex mb-3">
                            <img src="img/testimonial-4.jpg" class="img-fluid rounded-circle flex-shrink-0" alt="">
                            <div class="position-absolute" style="top: 15px; right: 20px;">
                                <i class="fa fa-quote-right fa-2x"></i>
                            </div>
                            <div class="ps-3 my-auto">
                                <h4 class="mb-0">Person Name</h4>
                                <p class="m-0">Profession</p>
                            </div>
                        </div>
                        <div class="testimonial-content">
                            <div class="d-flex">
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                            </div>
                            <p class="fs-5 m-0 pt-3">Lorem ipsum dolor sit amet elit, sed do eiusmod tempor ut labore et dolore magna aliqua.</p>
                        </div>
                    </div>
                </div>
                <div class="owl-carousel testimonial-carousel testimonial-carousel-2">
                    <div class="testimonial-item rounded bg-light">
                        <div class="d-flex mb-3">
                            <img src="img/testimonial-1.jpg" class="img-fluid rounded-circle flex-shrink-0" alt="">
                            <div class="position-absolute" style="top: 15px; right: 20px;">
                                <i class="fa fa-quote-right fa-2x"></i>
                            </div>
                            <div class="ps-3 my-auto">
                                <h4 class="mb-0">Person Name</h4>
                                <p class="m-0">Profession</p>
                            </div>
                        </div>
                        <div class="testimonial-content">
                            <div class="d-flex">
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                            </div>
                            <p class="fs-5 m-0 pt-3">Lorem ipsum dolor sit amet elit, sed do eiusmod tempor ut labore et dolore magna aliqua.</p>
                        </div>
                    </div>
                    <div class="testimonial-item rounded bg-light">
                        <div class="d-flex mb-3">
                            <img src="img/testimonial-2.jpg" class="img-fluid rounded-circle flex-shrink-0" alt="">
                            <div class="position-absolute" style="top: 15px; right: 20px;">
                                <i class="fa fa-quote-right fa-2x"></i>
                            </div>
                            <div class="ps-3 my-auto">
                                <h4 class="mb-0">Person Name</h4>
                                <p class="m-0">Profession</p>
                            </div>
                        </div>
                        <div class="testimonial-content">
                            <div class="d-flex">
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                            </div>
                            <p class="fs-5 m-0 pt-3">Lorem ipsum dolor sit amet elit, sed do eiusmod tempor ut labore et dolore magna aliqua.</p>
                        </div>
                    </div>
                    <div class="testimonial-item rounded bg-light">
                        <div class="d-flex mb-3">
                            <img src="img/testimonial-3.jpg" class="img-fluid rounded-circle flex-shrink-0" alt="">
                            <div class="position-absolute" style="top: 15px; right: 20px;">
                                <i class="fa fa-quote-right fa-2x"></i>
                            </div>
                            <div class="ps-3 my-auto">
                                <h4 class="mb-0">Person Name</h4>
                                <p class="m-0">Profession</p>
                            </div>
                        </div>
                        <div class="testimonial-content">
                            <div class="d-flex">
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                            </div>
                            <p class="fs-5 m-0 pt-3">Lorem ipsum dolor sit amet elit, sed do eiusmod tempor ut labore et dolore magna aliqua.</p>
                        </div>
                    </div>
                    <div class="testimonial-item rounded bg-light">
                        <div class="d-flex mb-3">
                            <img src="img/testimonial-4.jpg" class="img-fluid rounded-circle flex-shrink-0" alt="">
                            <div class="position-absolute" style="top: 15px; right: 20px;">
                                <i class="fa fa-quote-right fa-2x"></i>
                            </div>
                            <div class="ps-3 my-auto">
                                <h4 class="mb-0">Person Name</h4>
                                <p class="m-0">Profession</p>
                            </div>
                        </div>
                        <div class="testimonial-content">
                            <div class="d-flex">
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                                <i class="fas fa-star text-primary"></i>
                            </div>
                            <p class="fs-5 m-0 pt-3">Lorem ipsum dolor sit amet elit, sed do eiusmod tempor ut labore et dolore magna aliqua.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Testimonial End -->

</asp:Content>
