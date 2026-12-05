-- ================================================================
--  CaterServ - database setup
-- ================================================================
--  The project already includes this database (App_Data\Database1.mdf).
--  Use this script only to make it again in a new, empty Database1.mdf:
--  Visual Studio > View > Server Explorer > right-click the database
--  > New Query, paste this whole file and click Execute.
--
--  It creates the 4 tables, the admin login and the 16 dishes.
--  Admin login on the website: admin@caterserv.com / admin123
-- ================================================================


-- Customers who register on the website
CREATE TABLE [dbo].[Register_tbl] (
    [Id]       INT           IDENTITY (1, 1) NOT NULL,
    [Name]     VARCHAR (100) NULL,
    [Email]    VARCHAR (100) NULL,
    [Mobile]   VARCHAR (50)  NULL,
    [Password] VARCHAR (100) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

-- Admin login
CREATE TABLE [dbo].[Admin_tbl] (
    [Id]       INT          IDENTITY (1, 1) NOT NULL,
    [Email]    VARCHAR (50) NULL,
    [Password] VARCHAR (50) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

-- Dishes (Home page, Menu page, booking form and Manage Menu)
CREATE TABLE [dbo].[Menu_tbl] (
    [Id]          INT           IDENTITY (1, 1) NOT NULL,
    [DishName]    VARCHAR (100) NULL,
    [FoodType]    VARCHAR (50)  NULL,
    [Description] VARCHAR (300) NULL,
    [Price]       INT           NULL,
    [Image]       VARCHAR (200) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

-- Booking tickets (ticket numbers start from 1)
CREATE TABLE [dbo].[Booking_tbl] (
    [Id]         INT            IDENTITY (1, 1) NOT NULL,
    [UserEmail]  VARCHAR (100)  NULL,
    [StateName]  VARCHAR (50)   NULL,
    [City]       VARCHAR (50)   NULL,
    [EventType]  VARCHAR (50)   NULL,
    [FoodType]   VARCHAR (50)   NULL,
    [NoOfTables] INT            NULL,
    [Mobile]     VARCHAR (20)   NULL,
    [EventDate]  VARCHAR (30)   NULL,
    [Email]      VARCHAR (100)  NULL,
    [Dishes]     VARCHAR (1000) NULL,
    [Total]      INT            NULL,
    [Status]     VARCHAR (20)   NULL,
    [EstTime]    VARCHAR (20)   NULL,
    [Note]       VARCHAR (200)  NULL,
    [BookDate]   VARCHAR (30)   NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);
GO


-- Admin login: admin@caterserv.com / admin123
INSERT INTO Admin_tbl (Email, Password) VALUES ('admin@caterserv.com', 'admin123');

-- 8 Punjabi dishes (the photos are in the MenuImages folder)
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Chole Bhature', 'Punjabi', 'Spiced chickpea curry served with fluffy, deep-fried bhature bread.', 160, 'Chole_Bhature.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Dal Makhani', 'Punjabi', 'Slow-cooked black lentils and kidney beans in a rich buttery tomato gravy.', 180, 'Dal_makhani.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Garlic Naan', 'Punjabi', 'Soft tandoor-baked flatbread brushed with garlic butter and fresh herbs.', 60, 'Garlic_Naan.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Kulcha', 'Punjabi', 'Stuffed leavened flatbread baked in the tandoor, best enjoyed piping hot.', 65, 'Kulcha.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Malai Lassi', 'Punjabi', 'Chilled, creamy yogurt drink topped with a layer of malai and pistachios.', 50, 'Malai_Lassi.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Missi Roti', 'Punjabi', 'Rustic gram-flour flatbread spiced with onions and coriander.', 30, 'Missi_Roti.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Paneer Butter Masala', 'Punjabi', 'Soft paneer cubes simmered in a velvety tomato-butter gravy.', 200, 'Paneer_Butter_Masala.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Paneer Tikka', 'Punjabi', 'Char-grilled marinated paneer cubes with a smoky tandoori finish.', 190, 'Paneer_Tikka.jpg');

-- 8 Gujarati dishes
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Bajri Na Vada', 'Gujarati', 'Crispy pearl-millet fritters spiced with sesame and green chilli.', 90, 'Bajri_Na_Vada.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Chilli Cheese Toast', 'Gujarati', 'Grilled bread loaded with melted cheese and spiced vegetables.', 90, 'Chilli_Cheese_Toast.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Chorafali', 'Gujarati', 'Crisp, paper-thin gram-flour snack dusted with tangy spice masala.', 70, 'Chorafali.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Dabeli', 'Gujarati', 'Sweet-and-spicy potato filling packed into a soft, toasted bun.', 100, 'Dabeli.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Dudhi Thepla', 'Gujarati', 'Soft bottle-gourd flatbread spiced with turmeric and fresh coriander.', 50, 'Dudhi_Thepla.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Instant Oats Rava Dhokla', 'Gujarati', 'Steamed, fluffy savory cake made from oats and semolina.', 120, 'Instant_Oats_Rava_Dhokla.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Phulka Roti', 'Gujarati', 'Soft, whole-wheat flatbread puffed fresh over an open flame.', 30, 'Phulka_Roti.jpg');
INSERT INTO Menu_tbl (DishName, FoodType, Description, Price, Image) VALUES ('Sandwich Dhokla', 'Gujarati', 'Layered steamed dhokla with a spiced green chutney filling.', 130, 'Sandwich_Dhokla.jpg');
