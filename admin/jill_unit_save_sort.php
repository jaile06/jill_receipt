<?php
//補助單位拖曳排序：回傳純文字，故直接用 cp_header 而非 admin/header.php（後者會吐出整份後台 HTML）
use Xmf\Request;
use XoopsModules\Jill_receipt\Jill_unit;
use XoopsModules\Jill_receipt\Tools;

require_once dirname(dirname(dirname(__DIR__))) . '/include/cp_header.php';
require_once XOOPS_ROOT_PATH . '/modules/jill_receipt/preloads/autoloader.php';

//cp_header 只載入本模組的 language/*/admin.php，不會載 main.php，也不會載 tadtools 的 main。
//但最後一行的 _TAD_SORTED 與權限不足時的 _MD_JILLRECEIPT_NOPERM 都在那兩份裡，
//PHP 8 遇到未定義常數是 fatal，少了這兩行排序永遠回傳錯誤頁。
xoops_loadLanguage('main', 'jill_receipt');
xoops_loadLanguage('main', 'tadtools');

header('HTTP/1.1 200 OK');
$xoopsLogger->activated = false;

Tools::get_session();
Jill_unit::save_sort(Request::getArray('tr'));

echo _TAD_SORTED . " (" . date("Y-m-d H:i:s") . ")";
