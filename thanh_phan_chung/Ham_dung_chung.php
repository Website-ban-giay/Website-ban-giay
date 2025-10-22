<?php

function LayDuLieu($sql){
    global $Ket_noi;
    $Ket_qua = $Ket_noi->query($sql);
    if ($Ket_qua && $Ket_qua->num_rows >0 ){
        return $Ket_qua->fetch_all(MYSQLI_ASSOC);
    }
    return [];
}


?>