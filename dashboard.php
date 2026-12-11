dashboard.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - CorpProject Manager</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <nav class="navbar">
        <a href="index.html" class="logo"><span>CorpProject</span> Manager</a>
        <div class="nav-buttons">
            <a href="index.html" class="btn-outline">Logout</a>
        </div>
    </nav>

    <div class="dashboard-container">
        <h2>Role-Based Dashboard</h2>
        <div class="role-tabs">
            <button class="active">Administrator</button>
            <button>Project Manager</button>
            <button>Employee</button>
        </div>

        <div class="dash-grid">
            <div class="dash-card">
                <h3>System Overview</h3>
                <p><strong>Active Projects:</strong> 24</p>
                <p><strong>Total Users:</strong> 156</p>
                <p><strong>Storage Used:</strong> 45%</p>
                <p><strong>System Health:</strong> Excellent</p>
            </div>
            <div class="dash-card">
                <h3>User Management</h3>
                <p><strong>Admins:</strong> 8</p>
                <p><strong>Managers:</strong> 24</p>
                <p><strong>Employees:</strong> 124</p>
            </div>
            <div class="dash-card">
                <h3>Performance Reports</h3>
                <p><strong>Productivity:</strong> +12%</p>
                <p><strong>On-time Delivery:</strong> 87%</p>
                <p><strong>Budget Adherence:</strong> 94%</p>
            </div>
        </div>
    </div>
</body>
</html>
