<?php
use XoopsModules\Jill_receipt\Jill_receipt;

if (!class_exists('XoopsModules\Jill_receipt\Jill_receipt')) {
    require XOOPS_ROOT_PATH . '/modules/jill_receipt/preloads/autoloader.php';
}

//區塊主函式 (jill_receipt_show)：列出已製單的領據
function jill_receipt_show($options)
{
    $amount = isset($options[0]) && (int) $options[0] ? (int) $options[0] : 10;

    $block['content'] = Jill_receipt::get_all(
        ['status' => '1'],
        [],
        [],
        ['create_date' => 'desc', 'after order' => "LIMIT {$amount}"]
    );

    return $block;
}

//區塊編輯函式 (jill_receipt_show_edit)
function jill_receipt_show_edit($options)
{
    $amount = isset($options[0]) ? (int) $options[0] : 10;

    return "
    <ol class='my-form'>
        <li>" . _MB_JILLRECEIPT_SHOW_AMOUNT . " <input type='text' name='options[0]' size='5' value='{$amount}'></li>
    </ol>
    ";
}
