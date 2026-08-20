<?php


require_once dirname(dirname(__DIR__)) . '/mainfile.php';

// xoops_loadLanguage() 依賴 _LANGCODE，在 XOOPS header.php 執行前尚未定義
// 改用直接 require_once，確保語言常數在任何靜態方法被呼叫前就已就緒
if (!defined('_MD_JILLRECEIPT_STATUS0')) {
    require_once __DIR__ . '/language/tchinese_utf8/main.php';
}

require_once "interface.php";
