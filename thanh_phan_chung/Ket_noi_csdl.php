<?php
$severname = "localhost";
$username = "root";
$password = "";
$database = "shop_giay";

$conn = mysqli_connect($severname,$username,$password,$database);

if (!$conn){
    die("kết nối thất bại " . mysqli_connect_error());

} else 
    echo"Kết nối thành công";
?>