<?php
$may_chu = "localhost";
$nguoi_dung = "root";
$mat_khau = "";
$co_so_du_lieu = "shop_giay";

$Ket_noi = mysqli_connect($may_chu,$nguoi_dung,$mat_khau,$co_so_du_lieu);

if (!$Ket_noi){
    die("kết nối thất bại " . mysqli_connect_error());

} else {echo"Kết nối thành công";};


?>
