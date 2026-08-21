<?php
use Xmf\Request;
use XoopsModules\Tadtools\FormValidator;
use XoopsModules\Jill_receipt\Tools;
use XoopsModules\Jill_receipt\Jill_receipt;
use XoopsModules\Tadtools\My97DatePicker;
use XoopsModules\Tadtools\Utility;
use XoopsModules\Tadtools\TadUpFiles;
use XoopsModules\Tadtools\SweetAlert;
use XoopsModules\Tadtools\BootstrapTable;
use XoopsModules\Tadtools\FancyBox;


/*-----------引入檔案區--------------*/
require_once __DIR__ . '/header.php';

//審核清單表單儲存：在進入 XOOPS 樣板引擎之前攔截（需 redirect）
if (Request::getString('op') === 'jill_receipt_check_update') {
    Utility::xoops_security_check(__FILE__, __LINE__);
    $rsn       = Request::getInt('rsn');
    $statusTab = Request::getString('status_tab', '0');
    Jill_receipt::save_check($rsn);
    header("location: index.php?op=jill_receipt_check&status={$statusTab}");
    exit;
}

$GLOBALS['xoopsOption']['template_main'] = 'jill_receipt_index.tpl';
require_once XOOPS_ROOT_PATH . '/header.php';

/*-----------變數過濾----------*/
$op = Request::getString('op');
$rsn = Request::getInt('rsn');
$status = Request::getString('status', '0');

//清單預設只看自己的領據；審核人／管理員可看全部
$my_where = Tools::can('manager') ? [] : ['uid' => ($xoopsUser ? $xoopsUser->uid() : 0)];


/*-----------執行動作判斷區----------*/
switch($op){
    
    //新增資料
    case 'jill_receipt_store':
        Utility::xoops_security_check(__FILE__, __LINE__);
        $rsn = Jill_receipt::store();
        header("location: index.php?rsn=$rsn");
        exit;

    //更新資料
    case 'jill_receipt_update':
        Utility::xoops_security_check(__FILE__, __LINE__);
        $where_arr['rsn'] = $rsn;
        Jill_receipt::update($where_arr);
        header("location: index.php?rsn=$rsn");
        exit;

    //新增用表單
    case 'jill_receipt_create':
        Jill_receipt::create();
        break;

    //修改用表單
    case 'jill_receipt_edit':
        Jill_receipt::create($rsn);
        $op = 'jill_receipt_create';
        break;

    //刪除資料
    case 'jill_receipt_destroy':
        Utility::xoops_security_check(__FILE__, __LINE__);
        Jill_receipt::destroy($rsn);
        header("location: index.php");
        exit;

    //列出所資料
    case 'jill_receipt_index':
        Jill_receipt::index($my_where, [], [], ['status' => 'asc', 'create_date' => 'desc'], 20);
        break;

    //審核清單（僅審核人／管理員）
    case 'jill_receipt_check':
        Jill_receipt::check($status);
        break;

    //顯示某筆資料
    case 'jill_receipt_show':
        $where_arr['rsn'] = $rsn;
        Jill_receipt::show($where_arr);
        break;

    //預設動作
    default:
        if(empty($rsn)) {
            Jill_receipt::index($my_where, [], [], ['status' => 'asc', 'create_date' => 'desc'], 20);
            $op = 'jill_receipt_index';
        }else{
            $where_arr['rsn'] = $rsn;
            Jill_receipt::show($where_arr);
            $op = 'jill_receipt_show';
        }
        break;
}

/*-----------秀出結果區--------------*/
$xoopsTpl->assign('toolbar' , Utility::toolbar_bootstrap($interface_menu, false, $interface_icon));
$xoopsTpl->assign('now_op', $op);
// 以模組版本號當快取索引：升版才換 URL，平時瀏覽器可正常快取
// （原本用 time()，每次請求 URL 都不同，等於永遠無法快取）
$css_ver = $xoopsModule ? $xoopsModule->getVar('version') : 0;
$xoTheme->addStylesheet("modules/jill_receipt/css/module.css?t={$css_ver}");
$xoTheme->addStylesheet("modules/tadtools/css/vtb.css?t={$css_ver}");
require_once XOOPS_ROOT_PATH . '/footer.php';

/*-----------功能函數區----------*/

