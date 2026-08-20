<?php
//審核清單的 jEditable 就地編輯端點：id 格式為「欄位:流水號」
use Xmf\Request;
use XoopsModules\Jill_receipt\Jill_receipt;

require_once __DIR__ . '/header.php';

$value = Request::getString('value');
$id = Request::getString('id');
list($col, $rsn) = array_pad(explode(':', $id, 2), 2, '');

//權限與欄位白名單都在 save_col() 裡把關
$result = Jill_receipt::save_col($col, $rsn, $value);
if (false === $result) {
    header('HTTP/1.1 400 Bad Request');
    die(_MD_JILLRECEIPT_ILLEGAL);
}

echo $result;
