<?php


function xoops_module_uninstall_jill_receipt($module)
{
    global $xoopsDB;
    $date = date("Ymd");

    rename(XOOPS_ROOT_PATH . "/uploads/jill_receipt", XOOPS_ROOT_PATH . "/uploads/jill_receipt_bak_{$date}");

    return true;
}
