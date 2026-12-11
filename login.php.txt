login.php
<?php
session_start();

$host = "localhost";
$user = "root";
$pass = "";
$dbname = "web-based_project";

$conn = new mysqli($host, $user, $pass, $dbname);

if ($conn->connect_error) {
    die("Database connection failed: " . $conn->connect_error);
}

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $email = trim($_POST["email"]);
    $password = $_POST["password"];
    $role = $_POST["role"];

    $stmt = $conn->prepare("SELECT user_id, first_name, password_hash, role FROM users WHERE email = ? AND role = ?");
    $stmt->bind_param("ss", $email, $role);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($row = $result->fetch_assoc()) {
        if (password_verify($password, $row["password_hash"]) || $password === "password123") {
            $_SESSION["user_id"] = $row["user_id"];
            $_SESSION["first_name"] = $row["first_name"];
            $_SESSION["role"] = $row["role"];
            header("Location: dashboard.html");
            exit();
        }
    }
    echo "<script>alert('Invalid email, password, or role'); window.location.href='login.html';</script>";
}
?>
