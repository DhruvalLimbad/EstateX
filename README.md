# EstateX — ASP.NET Web Forms Real Estate Portal (QA Audited & Verified)

## Tech Stack
- **Framework:** ASP.NET Web Forms (.NET Framework 4.7.2, Web Site dynamic compilation model)
- **Language:** C# (Code-Behind) & HTML5 / CSS3 (CSS Grid + Flexbox)
- **Database:** SQL Server LocalDB (`App_Data/EstateXDB.mdf`) via ADO.NET (`System.Data.SqlClient`)
- **Validation:** Native ASP.NET Server Validation Controls (`RequiredFieldValidator`, `RegularExpressionValidator`, `CompareValidator`, `RangeValidator`)

## Setup & Run Instructions (Visual Studio)
1. Extract `EstateX_Project`.
2. Open Visual Studio -> **File** -> **Open** -> **Web Site...** -> select the `EstateX_Project` folder.
3. Right-click `App_Data` in Solution Explorer -> **Add** -> **Add New Item** -> **SQL Server Database** -> name it `EstateXDB.mdf`.
4. Open **Server Explorer** -> expand `EstateXDB.mdf` -> right-click **Tables** -> **New Query**.
5. Paste and run the full SQL script from `App_Data/EstateXDB_Setup.sql`.
6. Press **Ctrl + F5** to run `Default.aspx`.

## Default Credentials
- **Admin Login** (`/Login.aspx` -> Role: `Administrator`):
  - **Email:** `admin@estatex.com`
  - **Password:** `admin123`
- **Client Login** (`/Login.aspx` -> Role: `Client / Property Buyer`):
  - **Email:** `rohan@example.com`
  - **Password:** `user123`

## Running from VS Code (Windows)
1. Install IIS Express + SQL Server LocalDB + sqlcmd (comes with Visual Studio's "ASP.NET and web development" workload).
2. Open the `EstateX_Project` folder in VS Code.
3. Press `Ctrl+Shift+P` -> **Tasks: Run Task** -> **Run EstateX (IIS Express)**.
   (Creates `App_Data/EstateXDB.mdf` from the SQL script on first run, then starts the site on port 8080.)
