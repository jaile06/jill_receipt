<?php
//後台沒有獨立畫面，補助單位維護一律走前台的 set.php
require_once dirname(dirname(dirname(__DIR__))) . '/include/cp_header.php';

$_SESSION['jill_receipt_adm'] = true;
header('location: ' . XOOPS_URL . '/modules/jill_receipt/set.php');
exit;
