# 🩸 Blood Bank Management System

A desktop application for managing blood donors and blood stock in a blood bank.

> **Built as the final project for the CSE-2102 course**, using **Java Swing (JFrame)** in the **NetBeans IDE**, with **MySQL** as the database.

![Login screen](docs/screenshots/01-login.png)

---

## 📑 Table of Contents

- [About the Project](#-about-the-project)
- [Features](#-features)
- [Screenshots](#-screenshots)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Database Design](#-database-design)
- [Getting Started](#-getting-started)
- [Usage](#-usage)
- [Troubleshooting](#-troubleshooting)

---

## 📖 About the Project

Blood banks need a simple way to keep track of **who can donate** and **how much blood is available** for each blood group. This application provides a GUI for blood bank staff to:

- keep a register of blood donors with their personal and contact details,
- quickly find a donor by **blood group** or **location** in an emergency, and
- record blood units coming in (donations) and going out (issued to patients).

The UI is built with Java Swing `JFrame` forms designed in the NetBeans GUI Builder. All data is stored in a MySQL database and accessed through JDBC.

---

## ✨ Features

| Module | What it does |
|--------|--------------|
| 🔐 **Login** | Only an authorised user can open the system |
| ➕ **Add New Donor** | Register a donor; the next donor ID is generated automatically |
| ✏️ **Update Donor** | Look up a donor by ID and edit their details |
| 📋 **All Donor Details** | View every registered donor in a table (with print support) |
| 🗑️ **Delete Donor** | Look up a donor by ID and remove them |
| 🔎 **Search by Blood Group** | Live search of donors as you type a blood group |
| 📍 **Search by Location** | Live search of donors by city or address |
| 📈 **Stock Increase** | Add units to a blood group's stock |
| 📉 **Stock Decrease** | Remove units from a blood group's stock |
| 📊 **Stock Details** | View the current stock of all 8 blood groups |
| 🖨️ **Print** | Print any result table directly from the app |

---

## 📸 Screenshots

### Home Dashboard
All modules are reached from the menu bar: **Donor**, **Search Blood Donor**, **Stock**, **Delete Donor** and **Exit**.

![Home dashboard](docs/screenshots/02-home.png)

### Donor Management

| Add New Donor | Update Donor Details |
|:---:|:---:|
| ![Add new donor](docs/screenshots/03-add-donor.png) | ![Update donor](docs/screenshots/04-update-donor.png) |
| **All Donor Details** | **Delete Donor** |
| ![All donor details](docs/screenshots/05-all-donors.png) | ![Delete donor](docs/screenshots/10-delete-donor.png) |

### Search Blood Donor

| By Blood Group | By Location |
|:---:|:---:|
| ![Search by blood group](docs/screenshots/06-search-blood-group.png) | ![Search by location](docs/screenshots/07-search-location.png) |

### Blood Stock

| Stock Increase | Stock Details |
|:---:|:---:|
| ![Stock increase](docs/screenshots/09-stock-increase.png) | ![Stock details](docs/screenshots/08-stock-details.png) |

> The screenshots use the demo data from `database/sample-data.sql`.

---

## 🛠 Tech Stack

| Category | Technology |
|----------|------------|
| Language | Java (JDK 22+) |
| GUI | Java Swing (`JFrame`), NetBeans GUI Builder, `AbsoluteLayout` |
| IDE | Apache NetBeans |
| Database | MySQL 8.x |
| Connectivity | JDBC, MySQL Connector/J 9.1.0 |

---

## 📁 Project Structure

```
BloodBank/
├── src/
│   ├── login.java                      # Login screen (application entry point)
│   ├── home.java                       # Home dashboard with the menu bar
│   ├── addNewDoner.java                # Add a new donor
│   ├── updateDetailsDonor.java         # Update donor details
│   ├── allDonorDetails.java            # List all donors
│   ├── deleteDonor.java                # Delete a donor
│   ├── searchBloodDonorBloodGroup.java # Search donors by blood group
│   ├── searchBloodDonorLocation.java   # Search donors by city / address
│   ├── stockIncrease.java              # Increase blood stock
│   ├── stockDecrease.java              # Decrease blood stock
│   ├── stockDetails.java               # View blood stock
│   ├── Project/ConnectionProvider.java # MySQL JDBC connection
│   ├── net/proteanit/sql/DbUtils.java  # ResultSet → JTable model helper
│   ├── *.form                          # NetBeans GUI Builder form files
│   └── *.png                           # Icons and background images
├── database/
│   ├── schema.sql                      # Creates the database and tables
│   └── sample-data.sql                 # Optional demo donors and stock
├── docs/screenshots/                   # Images used in this README
├── lib/                                # Required JAR libraries
├── nbproject/                          # NetBeans project configuration
├── build.xml                           # NetBeans Ant build file
├── run.bat                             # Compile & run (Windows)
└── run.sh                              # Compile & run (macOS / Linux / Git Bash)
```

---

## 🗄 Database Design

Database name: **`bbms`**

**`donor`** table

| Column | Type | Description |
|--------|------|-------------|
| `donorId` | INT (PK) | Auto-generated donor ID |
| `name` | VARCHAR | Full name |
| `fatherName` | VARCHAR | Father's name |
| `motherName` | VARCHAR | Mother's name |
| `DOB` | VARCHAR | Date of birth |
| `MobileNo` | VARCHAR | Mobile number |
| `gender` | VARCHAR | Male / Female / Others |
| `email` | VARCHAR | Email address |
| `bloodGroup` | VARCHAR | A+, A-, B+, B-, O+, O-, AB+, AB- |
| `city` | VARCHAR | City |
| `address` | VARCHAR | Full address |

**`stock`** table

| Column | Type | Description |
|--------|------|-------------|
| `bloodGroup` | VARCHAR (PK) | One row per blood group |
| `units` | INT | Units currently available |

---

## 🚀 Getting Started

### Prerequisites

- **JDK 22 or newer**
- **MySQL 8.x** (installed locally, or run with Docker)
- **Apache NetBeans** (optional; the app can also be run from the command line)

### 1. Clone the repository

```bash
git clone <repository-url>
cd BloodBank
```

### 2. Set up the database

The application connects with these settings, defined in `src/Project/ConnectionProvider.java`:

```
URL:      jdbc:mysql://localhost:3306/bbms
User:     root
Password: 12345
```

If your MySQL username or password is different, update that file.

**Option A: Local MySQL**

```bash
mysql -u root -p < database/schema.sql
mysql -u root -p bbms < database/sample-data.sql   # optional demo data
```

**Option B: Docker**

```bash
docker run -d --name bbms-mysql -e MYSQL_ROOT_PASSWORD=12345 -p 3306:3306 mysql:8.4
# wait a few seconds for MySQL to start, then:
docker exec -i bbms-mysql mysql -uroot -p12345 < database/schema.sql
docker exec -i bbms-mysql mysql -uroot -p12345 bbms < database/sample-data.sql   # optional
```

### 3. Run the application

**From NetBeans**
1. `File → Open Project…` and select the `BloodBank` folder.
2. Press **Run Project (F6)**. The main class is `login`, and the libraries in `lib/` are already configured.

**From the command line**

```bash
# Windows
run.bat

# macOS / Linux / Git Bash
./run.sh
```

These scripts compile everything in `src/`, copy the images, and start the login screen.

---

## 🧭 Usage

1. **Log in** with the default credentials:

   | Username | Password |
   |----------|----------|
   | `labonya` | `halum` |

2. From the **Home** screen, use the menu bar:
   - **Donor** → Add New · Update Details · All Donor Details
   - **Search Blood Donor** → Location · Blood Group
   - **Stock** → Increase · Decrease · Details
   - **Delete Donor** → Delete Donor
   - **Exit** → Logout · Exit Application
3. To **add a donor**, fill in the form and press **Save**. The donor ID is filled in automatically.
4. To **update or delete** a donor, enter the donor ID, press **Search**, then **Update** or **Delete**.
5. To **search**, type a blood group (e.g. `O+`) or a location (e.g. `Rajshahi`). Results update as you type.
6. To **change stock**, choose a blood group, enter the number of units, and press **Update**.

---

## 🧩 Troubleshooting

| Problem | Solution |
|---------|----------|
| `NullPointerException` when opening a screen | The app couldn't connect to MySQL. Make sure MySQL is running on port 3306, the `bbms` database exists, and the username and password in `ConnectionProvider.java` are correct. |
| `Table 'bbms.donor' doesn't exist` | Run `database/schema.sql`. |
| Stock increase or decrease has no effect | The `stock` table needs one row per blood group. `schema.sql` inserts them. |
| Images or icons are missing | The `.png` files from `src/` must be on the classpath. `run.bat` and `run.sh` copy them for you. |
| NetBeans reports missing libraries | Open **Project Properties → Libraries** and make sure the JARs in `lib/` are listed. |

---

## 🎓 Acknowledgement

Developed as the final project for the **CSE-2102** course.
