<?php


require_once dirname(dirname(__DIR__)) . '/mainfile.php';

// 確保語言常數在 Tools 任何靜態方法被呼叫前就已定義
// PHP 8+ 未定義常數會直接拋 Error，不能依賴 XOOPS 延遲載入
xoops_loadLanguage('main', 'jill_receipt');

require_once "interface.php";
