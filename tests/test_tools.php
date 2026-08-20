<?php
/**
 * 不需 XOOPS 環境的最小自我檢查：偏好設定解析與狀態對照
 * 執行：php tests/test_tools.php
 */
use XoopsModules\Jill_receipt\Tools;

require_once dirname(__DIR__) . '/class/Tools.php';

//語言常數（正式環境由 language/tchinese_utf8/main.php 提供）
define('_MD_JILLRECEIPT_STATUS0', '尚未製單');
define('_MD_JILLRECEIPT_STATUS1', '已製單');
define('_MD_JILLRECEIPT_STATUS2', '已領取');
define('_MD_JILLRECEIPT_STATUS3', '已作廢');

//模擬偏好設定
$GLOBALS['xoopsModuleConfig'] = [
    'account_set' => '94438=代收款專戶; 94756 = 午餐專戶 ;壞資料',
];

$accounts = Tools::get_account_all();
assert($accounts === ['94438' => '代收款專戶', '94756' => '午餐專戶'], '帳戶解析應去空白並略過沒有「=」的項目');

assert(Tools::get_status_name('2') === '已領取', '狀態 2 應為已領取');
assert(Tools::get_status_name('9') === '尚未製單', '未知狀態應退回預設值');
assert(Tools::get_status_name(1) === '已製單', '數字型別的狀態也要能對照');

assert(count(Tools::get_status_arr()) === 4, '狀態只有 enum 的四種');

echo "OK\n";
