<?php
$host = "localhost";
$user = "u878253593_root";
$pass = "R@0t@4214#";
$dbname = "u878253593_auto_insight";

$conn = new mysqli($host, $user, $pass, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>