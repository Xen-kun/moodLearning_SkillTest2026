<?php

header("Content-Type: application/json");

$url = "https://time.now/developer/api/timezone/Asia/Manila";

$response = file_get_contents($url);
echo $response;

?>