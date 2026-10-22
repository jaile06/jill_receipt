<?php
use Xmf\Request;
use XoopsModules\Tadtools\FormValidator;
use XoopsModules\Jill_receipt\Tools;
use XoopsModules\Jill_receipt\Jill_unit;
use XoopsModules\Tadtools\Utility;
use XoopsModules\Tadtools\TadUpFiles;
use XoopsModules\Tadtools\SweetAlert;
use XoopsModules\Tadtools\BootstrapTable;
use XoopsModules\Tadtools\FancyBox;


/*-----------引入檔案區--------------*/
require_once __DIR__ . '/header.php';
xoops_loadLanguage('modinfo', 'jill_receipt');
$GLOBALS['xoopsOption']['template_main'] = 'jill_receipt_set.tpl';
require_once XOOPS_ROOT_PATH . '/header.php';

//補助單位設定僅限模組管理員
Tools::chk('admin');

/*-----------變數過濾----------*/
$op = Request::getString('op');
$usn = Request::getInt('usn');


/*-----------執行動作判斷區----------*/
switch($op){
    
    //儲存模組設定
    case 'save_config':
        Utility::xoops_security_check(__FILE__, __LINE__);
        Tools::save_config();
        redirect_header('set.php', 2, _MD_JILLRECEIPT_SAVE_OK);
        exit;

    //新增資料
    case 'jill_unit_store':
        Utility::xoops_security_check(__FILE__, __LINE__);
        $usn = Jill_unit::store();
        header("location: set.php?usn=$usn");
        exit;

    //更新資料
    case 'jill_unit_update':
        Utility::xoops_security_check(__FILE__, __LINE__);
        $where_arr['usn'] = $usn;
        Jill_unit::update($where_arr);
        header("location: set.php?usn=$usn");
        exit;

    //新增用表單
    case 'jill_unit_create':
        Jill_unit::create();
        break;

    //修改用表單
    case 'jill_unit_edit':
        Jill_unit::create($usn);
        $op = 'jill_unit_create';
        break;

    //刪除資料
    case 'jill_unit_destroy':
        Utility::xoops_security_check(__FILE__, __LINE__);
        Jill_unit::destroy($usn);
        header("location: set.php#pane_unit");
        exit;

    //補助單位清單（單獨顯示，一般走預設的整合頁）
    case 'jill_unit_index':
        $where_arr = [];
        Jill_unit::index($where_arr, [], [], ['sort' => 'asc']);
        break;

    //顯示某筆資料
    case 'jill_unit_show':
        $where_arr['usn'] = $usn;
        Jill_unit::show($where_arr);
        break;

    //預設動作：模組設定與補助單位清單合併成同一個設定介面
    default:
        if(empty($usn)) {
            Tools::config_form();
            Jill_unit::index([], [], [], ['sort' => 'asc']);
            $op = 'jill_receipt_set';
        }else{
            $where_arr['usn'] = $usn;
            Jill_unit::show($where_arr);
            $op = 'jill_unit_show';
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

