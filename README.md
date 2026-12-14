# CaterServ

CaterServ is a catering website for Punjabi and Gujarati food, built with **ASP.NET Web Forms (C#)** and **SQL Server LocalDB**. Customers browse the menu, book catering for an event and follow their booking, while the admin confirms bookings and keeps the menu up to date.

Made by [Tarun Sinha](https://github.com/Tarun-TechLab), [Yash Harsoda](https://github.com/yash5006) and [Aman Multani](https://github.com/amultani317-droid).

![CaterServ home page](screenshots/home.png)

## Features

**Visitors** can open the Home, About, Services, Events (photo gallery), Menu, Blog, Team, Testimonial and Contact pages without logging in.

**Customers** can:

- register with their name, email, mobile number and password (an email can only be registered once)
- log in and book catering by choosing a state and city, the event type (Wedding, Corporate or Casual), the food type, the number of tables (4 guests each), the event date and the dishes with their quantities; the total is worked out automatically
- follow every booking in **My Profile**, with its status, the estimated time and the admin's note

**The admin** logs in on the same login page and can:

- see a dashboard with the number of users, bookings, dishes and tickets in each status, and the confirmed revenue
- filter the booking tickets by status (Pending, In Process, Confirmed, Denied)
- update a ticket's status, estimated time and note, or approve it in one click
- see the list of registered users
- add, edit and delete dishes with their photos in **Manage Menu**

## How it works

```mermaid
flowchart LR
    V[Visitor] -->|Register| R[(Register_tbl)]
    V -->|Login| L{Login page}
    L -->|found in Admin_tbl| A[Admin Panel]
    L -->|found in Register_tbl| C[Customer]
    C -->|Book an event| B[(Booking_tbl<br/>status: Pending)]
    A -->|Status, time, note| B
    B -->|Shown in| P[My Profile]
    A -->|Add, edit, delete dishes| M[(Menu_tbl)]
    M -->|Dishes shown on| D[Home, Menu, Booking]
```

- **One master page.** `Site1.Master` holds the navigation bar and footer. Every other page is a Web Form (`.aspx`) with its C# code-behind (`.aspx.cs`).
- **Database access.** The pages use ADO.NET (`SqlConnection`, `SqlDataAdapter`, `DataSet`, `SqlCommand`). The connection string is named `y` in `Web.config` and points to `App_Data\Database1.mdf`.
- **Login and sessions.** The login page checks `Admin_tbl` first and then `Register_tbl`, and saves `Session["admin"]` or `Session["Email"]`. The admin pages and the customer pages check their session and send anyone else to the login page. The navigation bar changes after login: Register/Login, My Profile/Logout or Admin Panel/Logout.
- **Bookings.** A booking is saved in `Booking_tbl` with the status Pending. The admin changes it to In Process, Confirmed or Denied, adds an estimated time and a note, and the customer sees the update in My Profile.

### Database tables

| Table | What it stores |
| --- | --- |
| `Register_tbl` | Customers: name, email, mobile number, password |
| `Admin_tbl` | The admin login |
| `Menu_tbl` | Dishes: name, food type (Punjabi or Gujarati), description, price, photo file name |
| `Booking_tbl` | Booking tickets: event details, dishes, total, status, estimated time, note, booking date |

## Screenshots

### Customer pages

| Register | Login |
| --- | --- |
| ![Register](screenshots/register.png) | ![Login](screenshots/login.png) |

| Menu | Booking: event details |
| --- | --- |
| ![Menu](screenshots/menu.png) | ![Booking: event details](screenshots/booking-event-details.png) |

| Booking: choosing dishes | My Profile |
| --- | --- |
| ![Booking: choosing dishes](screenshots/booking.png) | ![My Profile](screenshots/my-profile.png) |

### Admin pages

| Admin Panel: dashboard | Admin Panel: updating a ticket |
| --- | --- |
| ![Admin Panel: dashboard](screenshots/admin-panel.png) | ![Admin Panel: updating a ticket](screenshots/admin-tickets.png) |

| Admin Panel: filtering tickets by status | Admin Panel: registered users |
| --- | --- |
| ![Admin Panel: filtering tickets by status](screenshots/admin-ticket-filter.png) | ![Admin Panel: registered users](screenshots/admin-users.png) |

| Manage Menu: dish form | Manage Menu: dishes on the menu |
| --- | --- |
| ![Manage Menu: dish form](screenshots/manage-menu-form.png) | ![Manage Menu: dishes on the menu](screenshots/manage-menu.png) |

### Information pages

| About | Services |
| --- | --- |
| ![About](screenshots/about.png) | ![Services](screenshots/services.png) |

| Services: what we offer | Events |
| --- | --- |
| ![Services: what we offer](screenshots/services-offer.png) | ![Events](screenshots/events.png) |

| Events: photo gallery | Contact |
| --- | --- |
| ![Events: photo gallery](screenshots/events-gallery.png) | ![Contact](screenshots/contact.png) |

| Contact: form and details | Footer |
| --- | --- |
| ![Contact: form and details](screenshots/contact-form.png) | ![Footer](screenshots/footer.png) |

The navigation bar before login:

![Navigation bar](screenshots/navbar.png)

Phone numbers and personal email addresses are blurred in the screenshots.

## Run it on your computer

You need Windows and **Visual Studio 2022** with the **ASP.NET and web development** workload, which includes .NET Framework 4.7.2 and SQL Server Express LocalDB.

1. Clone the repository and open `asp.net_final_project.sln` in Visual Studio.
2. Choose **Build > Rebuild Solution** (this restores the NuGet packages), then run the site with IIS Express.
3. Log in as the admin with `admin@caterserv.com` / `admin123`, or register a customer account to make a booking.

The database is already in `App_Data\Database1.mdf`: the four tables, the admin login and the 16 dishes, with no customers or bookings. It opens automatically when the site runs and needs SQL Server 2019 LocalDB or newer, which comes with Visual Studio 2022.

If the database doesn't open, make a new one with the script. In Solution Explorer, delete `Database1.mdf` from `App_Data`, then right-click `App_Data`, choose **Add > New Item > SQL Server Database** and name it `Database1.mdf`. Open **View > Server Explorer**, right-click the new database, choose **New Query**, paste the contents of [`database/CaterServ_tables.sql`](database/CaterServ_tables.sql) and click **Execute**.

The pages load jQuery, Bootstrap's JavaScript, the fonts and the icons from the internet, so keep the computer online while using the site.

## Project structure

```
asp.net_final_project.sln
asp.net_final_project/
    Site1.Master            master page: navigation bar, footer, login state
    index.aspx, menu.aspx   home and menu pages (dishes from Menu_tbl)
    register.aspx           customer registration
    login.aspx              login for the admin and customers
    re.aspx                 event booking
    profile.aspx            My Profile: customer details and tickets
    admin.aspx              admin dashboard and booking tickets
    adminmenu.aspx          Manage Menu: add, edit and delete dishes
    about.aspx, service.aspx, event.aspx, blog.aspx,
    team.aspx, testimonial.aspx, contact.aspx    information pages
    MenuImages/             dish photos
    css/, js/, lib/, img/, scss/                 styles, scripts and images
    App_Data/               Database1.mdf: tables, admin login and dishes
database/
    CaterServ_tables.sql    script that makes the same database from scratch
screenshots/                screenshots of every page, used in this README
```

## Notes

This is a college project. Passwords are stored as plain text and the SQL queries are built by joining strings, so it is not meant to be used as a live website.

## Team

A BCA group project at RK University. The project was approved and submitted in December 2026.

| Member | GitHub | Worked on |
| --- | --- | --- |
| Tarun Sinha | [@Tarun-TechLab](https://github.com/Tarun-TechLab) | Backend, customer side: login state in the master page (navigation bar and logout), Register, Login, Event Booking and My Profile |
| Yash Harsoda | [@yash5006](https://github.com/yash5006) | Backend, admin side and database: the four tables, the dishes on the Home and Menu pages, the Admin Panel and Manage Menu |
| Aman Multani | [@amultani317-droid](https://github.com/amultani317-droid) | Frontend: the master page layout, the style sheet, the design of all pages, and the About, Services, Events, Blog, Team, Testimonial and Contact pages |

## Credits

The page design is based on the free CaterServ template by [HTML Codex](https://htmlcodex.com), licensed under [Creative Commons Attribution 4.0](https://creativecommons.org/licenses/by/4.0/).
