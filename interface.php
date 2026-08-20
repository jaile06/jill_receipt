<?php

use XoopsModules\Jill_receipt\Tools;
if (!class_exists('XoopsModules\Jill_receipt\Tools')) {
    require XOOPS_ROOT_PATH . '/modules/jill_receipt/preloads/autoloader.php';
}

Tools::get_session();
$interface_menu[_MD_JILLRECEIPT_INDEX] = "index.php";
$interface_icon[_MD_JILLRECEIPT_INDEX] = "fa-file-invoice-dollar";

//審核清單只給審核人／管理員
if (Tools::can('manager')) {
    $interface_menu[_MD_JILLRECEIPT_CHECK] = "index.php?op=jill_receipt_check";
    $interface_icon[_MD_JILLRECEIPT_CHECK] = "fa-clipboard-check";
}

//設定管理（模組設定＋補助單位，同一頁分頁籤）只給模組管理員
if (Tools::can('admin')) {
    $interface_menu[_MD_JILLRECEIPT_SET] = "set.php";
    $interface_icon[_MD_JILLRECEIPT_SET] = "fa-sliders";
}
