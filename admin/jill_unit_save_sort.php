<?php
//補助單位拖曳排序：回傳純文字，故直接用 cp_header 而非 admin/header.php（後者會吐出整份後台 HTML）
use Xmf\Request;
use XoopsModules\Jill_receipt\Jill_unit;
use XoopsModules\Jill_receipt\Tools;

require_once dirname(dirname(dirname(__DIR__))) . '/include/cp_header.php';
require_once XOOPS_ROOT_PATH . '/modules/jill_receipt/preloads/autoloader.php';

header('HTTP/1.1 200 OK');
$xoopsLogger->activated = false;

Tools::get_session();
Jill_unit::save_sort(Request::getArray('tr'));

echo _TAD_SORTED . " (" . date("Y-m-d H:i:s") . ")";
