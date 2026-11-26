<?php
namespace XoopsModules\Jill_receipt;

use Xmf\Request;
use XoopsModules\Tadtools\SweetAlert;
use XoopsModules\Tadtools\Utility;
use XoopsModules\Tadtools\BootstrapTable;
use XoopsModules\Tadtools\FancyBox;
use XoopsModules\Jill_receipt\Tools;
use XoopsModules\Tadtools\TadUpFiles;
use XoopsModules\Tadtools\FormValidator;
use XoopsModules\Tadtools\My97DatePicker;



class Jill_receipt
{
    // 過濾用變數的設定
    public static $filter_arr = [
        'int' => ['rsn','usn','amount','uid'],   //數字類的欄位
        'html' => [], //含網頁語法的欄位（所見即所得的內容）
        'text' => ['title'], //純大量文字欄位
        'json' => [], //內容為 json 格式的欄位
        'pass' => ['files'], //不予過濾的欄位
        'explode' => [],   //用分號隔開的欄位
    ];

    //列出所有 jill_receipt 資料 Jill_receipt::index()
    public static function index($where_arr = [], $other_arr = [], $view_cols = [], $order_arr = [], $amount = '')
    {
        global $xoopsTpl, $xoTheme;

        if ($amount) {
            list($all_jill_receipt, $total, $bar) = self::get_all($where_arr, $other_arr, $view_cols, $order_arr, null, null, 'read', $amount);
            $xoopsTpl->assign('bar', $bar);
            $xoopsTpl->assign('total', $total);
        } else {
            $all_jill_receipt = self::get_all($where_arr, $other_arr, $view_cols, $order_arr);
        }

        $xoopsTpl->assign('all_jill_receipt', $all_jill_receipt);
        Utility::test($all_jill_receipt, 'all_jill_receipt');

        //刪除確認的JS
        $SweetAlert   = new SweetAlert();
        $SweetAlert->render('jill_receipt_destroy_func', Tools::destroy_url("op=jill_receipt_destroy&rsn="), "rsn");
        
        BootstrapTable::render();

        $fancybox = new FancyBox('.fancybox_jill_receipt_rsn');
        $fancybox->render();
    }


    //取得 jill_receipt 所有資料陣列 Jill_receipt::get_all()
    public static function get_all($where_arr = [], $other_arr = [], $view_cols = [], $order_arr = [], $key_name = false, $get_value = '', $filter = 'read', $amount = '')
    {
        global $xoopsDB;

        $and_sql = Tools::get_and_where($where_arr);
        $view_col = Tools::get_view_col($view_cols);
        $order_sql = Tools::get_order($order_arr);
        $order = $amount ? '' : $order_sql;

        $sql = "SELECT {$view_col} FROM `" . $xoopsDB->prefix("jill_receipt") . "` WHERE 1 {$and_sql} {$order}";

        // Utility::getPageBar($原sql語法, 每頁顯示幾筆資料, 最多顯示幾個頁數選項);
        if ($amount) {
            $PageBar = Utility::getPageBar($sql, $amount, 10, '', '', $_SESSION['bootstrap'], 'g2p', $order_sql);
            $bar = $PageBar['bar'];
            $sql = $PageBar['sql'];
            $total = $PageBar['total'];
        }

        $result = $xoopsDB->query($sql) or Utility::web_error($sql);
        $data_arr = [];
        $i = 0;

        //對照表只取一次
        $account_arr = Tools::get_account_all();
        $unit_arr = Jill_unit::get_all([], [], [], [], 'usn');

        while ($data = $xoopsDB->fetchArray($result)) {

            //將 uid 編號轉換成使用者姓名（或帳號）
            $data['uid_name'] = Utility::get_name_by_uid($data['uid']);

            //代碼轉名稱
            $data['account_name'] = isset($account_arr[$data['account']]) ? $account_arr[$data['account']] : $data['account'];
            $data['unit'] = isset($unit_arr[$data['usn']]) ? $unit_arr[$data['usn']]['unit'] : '';
            $data['status_name'] = Tools::get_status_name($data['status']);
            $data['in_date'] = str_replace('0000-00-00', '', $data['in_date']);

            $data = Tools::filter_all_data($filter, $data, self::$filter_arr);

            foreach (self::$filter_arr['explode'] as $item) {
                $data[$item . '_arr'] = explode(';', $data[$item]);
            }

            // if (in_array('xxx', $other_arr) || in_array('all', $other_arr)) {
            //     $data['xxx'] = ooo::get_all();
            // }
            

            $new_key = $key_name ? $data[$key_name] : $i;
            $data_arr[$new_key] = $get_value ? $data[$get_value] : $data;
            $i++;
        }

        if ($amount) {
            return [$data_arr, $total, $bar];
        }else{
            return $data_arr;
        }
    }


    //以流水號秀出某筆 jill_receipt 資料內容 Jill_receipt::show()
    public static function show($where_arr = [], $other_arr = [], $mode = '')
    {
        global $xoopsTpl;

        if (empty($where_arr)) {
            redirect_header(XOOPS_URL . '/modules/jill_receipt/index.php', 3, _MD_JILLRECEIPT_NO_QUERY_CONDITION);
        }

        $all = self::get($where_arr, $other_arr);
        if (empty($all)) {
            redirect_header(XOOPS_URL . '/modules/jill_receipt/index.php', 3, _TAD_EMPTY);
        }

        //只有本人或管理員（含審核人）能看單筆內容
        if (!Tools::can('manager')) {
            Tools::chk('owner', (int) $all['uid']);
        }

        //將 uid 編號轉換成使用者姓名（或帳號）
        $uid_name = $all['uid_name'] = Utility::get_name_by_uid($all['uid']);
        $xoopsTpl->assign('uid_name', $uid_name);


        $SweetAlert   = new SweetAlert();
        $SweetAlert->render('jill_receipt_destroy_func', Tools::destroy_url("op=jill_receipt_destroy&rsn="), "rsn");

        if ($mode == "return") {
            return $all;
        } elseif ($mode == "assign_all") {
            $xoopsTpl->assign('jill_receipt', $all);
        } else {
            foreach ($all as $key => $value) {
                $xoopsTpl->assign($key, $value);
            }
        }
    }


    //以流水號取得某筆 jill_receipt 資料 Jill_receipt::get()
    public static function get($where_arr = [], $other_arr = [], $filter = 'read', $only_key = '')
    {
        global $xoopsDB;

        if (empty($where_arr)) {
            redirect_header(XOOPS_URL . '/modules/jill_receipt/index.php', 3, _MD_JILLRECEIPT_NO_QUERY_CONDITION);
        }

        $and_sql = Tools::get_and_where($where_arr);

        $sql = "SELECT * FROM `" . $xoopsDB->prefix("jill_receipt") . "` WHERE 1 $and_sql";
        $result = $xoopsDB->query($sql) or Utility::web_error($sql);
        $data = $xoopsDB->fetchArray($result);
        if (empty($data)) {
            return [];
        }

        //代碼轉名稱
        $account_arr = Tools::get_account_all();
        $data['account_name'] = isset($account_arr[$data['account']]) ? $account_arr[$data['account']] : $data['account'];
        $unit = $data['usn'] ? Jill_unit::get(['usn' => $data['usn']]) : [];
        $data['unit'] = isset($unit['unit']) ? $unit['unit'] : '';
        $data['status_name'] = Tools::get_status_name($data['status']);
        $data['in_date'] = str_replace('0000-00-00', '', $data['in_date']);

        $data = Tools::filter_all_data($filter, $data, self::$filter_arr);


        // if (in_array('xxx', $other_arr) || in_array('all', $other_arr)) {
        //     $data['xxx'] = ooo::get_all();
        // }

        foreach (self::$filter_arr['explode'] as $item) {
            $data[$item . '_arr'] = explode(';', $data[$item]);
        }

        if ($only_key) {
            return $data[$only_key];
        } else {
            return $data;
        }
    }


    //jill_receipt 編輯表單
    public static function create($rsn = '' )
    {
        global $xoopsTpl, $xoopsUser;
        Tools::chk('receipt');

        //抓取預設值
        $jill_receipt = (!empty($rsn)) ? self::get(['rsn' => $rsn], [], '') : [];

        //編輯既有資料時，只有本人或管理員可以改
        if (!empty($jill_receipt)) {
            Tools::chk('owner', (int) $jill_receipt['uid']);

            //一般使用者只有「尚未製單」才能編輯，管理員不受限
            if ($jill_receipt['status'] !== '0' && !Tools::can('admin')) {
                redirect_header(XOOPS_URL . '/modules/jill_receipt/index.php', 3, _MD_JILLRECEIPT_NOPERM);
            }
        }

        //預設值設定

        $def['rsn'] = $rsn;
        $def['create_date'] = date("Y-m-d H:i:s");
        $user_uid = $xoopsUser ? $xoopsUser->uid() : "";
        $def['uid'] = $user_uid;
        $def['in_date'] = '';
        $def['tax_id'] = '';
        $def['note'] = '';
        $def['account'] = '';
        $def['usn'] = '';
        $def['title'] = '';
        $def['amount'] = '';
        //新領據一律「尚未製單」，狀態只能由審核人在審核清單變更
        $def['status'] = '0';

        //下拉選單資料
        $xoopsTpl->assign('accountArr', Tools::get_account_all());
        $xoopsTpl->assign('all_jill_unit', Jill_unit::get_all([], [], [], ['sort' => 'asc']));

        if (empty($jill_receipt)) {
            $jill_receipt = $def;
        }

        foreach ($jill_receipt as $key => $value) {
            $xoopsTpl->assign($key, Tools::filter($key, $value, 'edit', self::$filter_arr));
        }

        $op = (!empty($rsn)) ? "jill_receipt_update" : "jill_receipt_store";
        $xoopsTpl->assign('next_op', $op);

        //套用formValidator驗證機制
        $formValidator = new FormValidator("#myForm", true);
        $formValidator->render();

        
        My97DatePicker::render();
    
        //加入Token安全機制
        Utility::token_form();
    }


    //新增資料到 jill_receipt Jill_receipt::store()
    public static function store($data_arr = [])
    {
        global $xoopsDB, $xoopsUser;
        Tools::chk('receipt');

        //Token 驗證由入口檔負責（見 index.php 的 jill_receipt_store）
        if (empty($data_arr)) {
            $data_arr = $_POST;
        }

        //只取申請人該填的四個欄位，其餘 POST 內容一律忽略
        $account = Tools::filter('account', $data_arr['account'] ?? '', 'write', self::$filter_arr);
        $usn = Tools::filter('usn', $data_arr['usn'] ?? 0, 'write', self::$filter_arr);
        $title = Tools::filter('title', $data_arr['title'] ?? '', 'write', self::$filter_arr);
        $amount = Tools::filter('amount', $data_arr['amount'] ?? 0, 'write', self::$filter_arr);

        $create_date = date("Y-m-d H:i:s",xoops_getUserTimestamp(time()));
        //取得使用者編號
        $uid = ($xoopsUser) ? $xoopsUser->uid() : 0;

        //in_date / tax_id / status / note 屬審核欄位，新增時一律留空、狀態為「尚未製單」
        $sql = "INSERT INTO `" . $xoopsDB->prefix("jill_receipt") . "` (
            `create_date`,
            `account`,
            `usn`,
            `title`,
            `amount`,
            `uid`,
            `in_date`,
            `tax_id`,
            `status`,
            `note`
        ) VALUES(
            '{$create_date}',
            '{$account}',
            '{$usn}',
            '{$title}',
            '{$amount}',
            '{$uid}',
            '0000-00-00',
            '',
            '0',
            ''
        )";
        $xoopsDB->queryF($sql) or Utility::web_error($sql);

        //取得最後新增資料的流水編號
        $rsn = $xoopsDB->getInsertId();
        
        return $rsn;
    }


    //更新 jill_receipt 某一筆資料 Jill_receipt::update()
    public static function update($where_arr=[], $data_arr = [])
    {
        global $xoopsDB, $xoopsUser;

        //只有本人或管理員可以改自己的領據內容
        if (!empty($where_arr['rsn'])) {
            $owner = self::get(['rsn' => $where_arr['rsn']], [], '');
            Tools::chk('owner', (int) ($owner['uid'] ?? 0));

            //一般使用者只有「尚未製單」才能更新，管理員不受限
            if (($owner['status'] ?? '0') !== '0' && !Tools::can('admin')) {
                redirect_header(XOOPS_URL . '/modules/jill_receipt/index.php', 3, _MD_JILLRECEIPT_NOPERM);
            }
        } else {
            Tools::chk('admin');
        }

        $and = Tools::get_and_where($where_arr);

        if (!empty($data_arr)) {
            $allowed_cols = ['create_date', 'uid', 'in_date', 'tax_id', 'note', 'account', 'usn', 'title', 'amount', 'status'];
            $data_arr     = array_intersect_key($data_arr, array_flip($allowed_cols));
            $col_arr      = [];

            foreach ($data_arr as $key => $value) {
                $value = Tools::filter($key, $value, 'write', self::$filter_arr);
                $col_arr[] = "`$key` = '{$value}'";
            }
            $update_cols = implode(', ', $col_arr);
            $sql = "UPDATE `" . $xoopsDB->prefix("jill_receipt") . "` SET
            $update_cols WHERE 1 $and";
        } else {
            //Token 驗證由入口檔負責（見 index.php 的 jill_receipt_update）
            //只取申請人該填的四個欄位，其餘 POST 內容一律忽略
            $account = Tools::filter('account', Request::getString('account', '', 'POST'), 'write', self::$filter_arr);
            $usn = Tools::filter('usn', Request::getInt('usn', 0, 'POST'), 'write', self::$filter_arr);
            $title = Tools::filter('title', Request::getText('title', '', 'POST'), 'write', self::$filter_arr);
            $amount = Tools::filter('amount', Request::getInt('amount', 0, 'POST'), 'write', self::$filter_arr);

            //只更新申請人自己填的欄位；create_date、uid 與審核欄位不動
            $sql = "UPDATE `" . $xoopsDB->prefix("jill_receipt") . "` SET
            `account` = '{$account}',
            `usn` = '{$usn}',
            `title` = '{$title}',
            `amount` = '{$amount}'
            WHERE 1 $and";
        }
        $xoopsDB->queryF($sql) or Utility::web_error($sql);
        
        return $where_arr['rsn'];
    }


    //刪除 jill_receipt 某筆資料資料 Jill_receipt::destroy()
    public static function destroy($rsn = '')
    {
        global $xoopsDB;

        $rsn = (int) $rsn;
        if(empty($rsn)) {
            return;
        }

        //只有本人或管理員可以刪
        $owner = self::get(['rsn' => $rsn], [], '');
        Tools::chk('owner', (int) ($owner['uid'] ?? 0));

        //一般使用者只有「尚未製單」才能刪除，管理員不受限
        if (($owner['status'] ?? '0') !== '0' && !Tools::can('admin')) {
            redirect_header(XOOPS_URL . '/modules/jill_receipt/index.php', 3, _MD_JILLRECEIPT_NOPERM);
        }

        $sql = "DELETE FROM `" . $xoopsDB->prefix("jill_receipt") . "`
        WHERE `rsn` = '{$rsn}'";
        $xoopsDB->queryF($sql) or Utility::web_error($sql);

    }


    //審核清單：列出指定狀態的所有領據，顯示審核欄位表單 Jill_receipt::check()
    public static function check($status = '0')
    {
        global $xoopsTpl;
        Tools::chk('manager');

        $status_arr = Tools::get_status_arr();
        $status = isset($status_arr[(string) $status]) ? (string) $status : '0';

        $xoopsTpl->assign('all_jill_receipt', self::get_all(['status' => $status], [], [], ['create_date' => 'desc']));
        $xoopsTpl->assign('statusArr', $status_arr);
        $xoopsTpl->assign('now_status', $status);

        //表單需要 token 和日期選擇器
        Utility::token_form();
        My97DatePicker::render();
        BootstrapTable::render();
    }


    /**
     * 審核清單表單儲存：一次更新四個審核欄位 Jill_receipt::save_check()
     */
    public static function save_check($rsn)
    {
        global $xoopsDB;
        Tools::chk('manager');

        $rsn = (int) $rsn;
        if (empty($rsn)) {
            return;
        }

        $in_date = Request::getString('in_date');
        $tax_id  = Request::getString('tax_id');
        $status  = Request::getString('status', '0');
        $note    = Request::getString('note');

        //日期格式驗證（允許空值）
        if ($in_date !== '' && !preg_match('/^\d{4}-\d{2}-\d{2}$/', $in_date)) {
            $in_date = '';
        }
        //狀態值域驗證
        $status_arr = Tools::get_status_arr();
        if (!isset($status_arr[(string) $status])) {
            $status = '0';
        }

        $sql = "UPDATE `" . $xoopsDB->prefix('jill_receipt') . "` SET
            `in_date`  = '" . $xoopsDB->escape($in_date) . "',
            `tax_id`   = '" . $xoopsDB->escape($tax_id) . "',
            `status`   = '" . $xoopsDB->escape($status) . "',
            `note`     = '" . $xoopsDB->escape($note) . "'
            WHERE `rsn` = '{$rsn}'";
        $xoopsDB->queryF($sql) or Utility::web_error($sql);
    }





}
