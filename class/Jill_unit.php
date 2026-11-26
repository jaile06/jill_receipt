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



class Jill_unit
{
    // 過濾用變數的設定
    public static $filter_arr = [
        'int' => ['usn','sort'],   //數字類的欄位
        'html' => [], //含網頁語法的欄位（所見即所得的內容）
        'text' => [], //純大量文字欄位
        'json' => [], //內容為 json 格式的欄位
        'pass' => ['files'], //不予過濾的欄位
        'explode' => [],   //用分號隔開的欄位
    ];

    //列出所有 jill_unit 資料 Jill_unit::index()
    public static function index($where_arr = [], $other_arr = [], $view_cols = [], $order_arr = [], $amount = '')
    {
        global $xoopsTpl, $xoTheme;

        if ($amount) {
            list($all_jill_unit, $total, $bar) = self::get_all($where_arr, $other_arr, $view_cols, $order_arr, null, null, 'read', $amount);
            $xoopsTpl->assign('bar', $bar);
            $xoopsTpl->assign('total', $total);
        } else {
            $all_jill_unit = self::get_all($where_arr, $other_arr, $view_cols, $order_arr);
        }

        $xoopsTpl->assign('all_jill_unit', $all_jill_unit);
        Utility::test($all_jill_unit, 'all_jill_unit');

        //刪除確認的JS
        $SweetAlert   = new SweetAlert();
        $SweetAlert->render('jill_unit_destroy_func', Tools::destroy_url("op=jill_unit_destroy&usn="), "usn");
        
        Utility::get_jquery(true);
        BootstrapTable::render();

        $fancybox = new FancyBox('.fancybox_jill_unit_usn');
        $fancybox->render();
    }


    //取得 jill_unit 所有資料陣列 Jill_unit::get_all()
    public static function get_all($where_arr = [], $other_arr = [], $view_cols = [], $order_arr = [], $key_name = false, $get_value = '', $filter = 'read', $amount = '')
    {
        global $xoopsDB;

        $and_sql = Tools::get_and_where($where_arr);
        $view_col = Tools::get_view_col($view_cols);
        $order_sql = Tools::get_order($order_arr);
        $order = $amount ? '' : $order_sql;

        $sql = "SELECT {$view_col} FROM `" . $xoopsDB->prefix("jill_unit") . "` WHERE 1 {$and_sql} {$order}";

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
        
        while ($data = $xoopsDB->fetchArray($result)) {
            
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


    //以流水號秀出某筆 jill_unit 資料內容 Jill_unit::show()
    public static function show($where_arr = [], $other_arr = [], $mode = '')
    {
        global $xoopsTpl;

        if (empty($where_arr)) {
            redirect_header(XOOPS_URL . '/modules/jill_receipt/set.php', 3, _MD_JILLRECEIPT_NO_QUERY_CONDITION);
        }

        $all = self::get($where_arr, $other_arr);
        if (empty($all)) {
            return false;
        }

        $SweetAlert   = new SweetAlert();
        $SweetAlert->render('jill_unit_destroy_func', Tools::destroy_url("op=jill_unit_destroy&usn="), "usn");

        if ($mode == "return") {
            return $all;
        } elseif ($mode == "assign_all") {
            $xoopsTpl->assign('jill_unit', $all);
        } else {
            foreach ($all as $key => $value) {
                $xoopsTpl->assign($key, $value);
            }
        }
    }


    //以流水號取得某筆 jill_unit 資料 Jill_unit::get()
    public static function get($where_arr = [], $other_arr = [], $filter = 'read', $only_key = '')
    {
        global $xoopsDB;

        if (empty($where_arr)) {
            redirect_header(XOOPS_URL . '/modules/jill_receipt/set.php', 3, _MD_JILLRECEIPT_NO_QUERY_CONDITION);
        }

        $and_sql = Tools::get_and_where($where_arr);

        $sql = "SELECT * FROM `" . $xoopsDB->prefix("jill_unit") . "` WHERE 1 $and_sql";
        $result = $xoopsDB->query($sql) or Utility::web_error($sql);
        $data = $xoopsDB->fetchArray($result);
        if (empty($data)) {
            return [];
        }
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


    //jill_unit 編輯表單
    public static function create($usn = '' )
    {
        global $xoopsTpl, $xoopsUser;
        Tools::chk('admin');

        //抓取預設值
        $jill_unit = (!empty($usn)) ? self::get(['usn' => $usn], [], '') : [];

        //預設值設定
        
        $def['usn'] = $usn;
        $def['sort'] = self::max_sort();

        if (empty($jill_unit)) {
            $jill_unit = $def;
        }

        foreach ($jill_unit as $key => $value) {
            $xoopsTpl->assign($key, Tools::filter($key, $value, 'edit', self::$filter_arr));
        }

        $op = (!empty($usn)) ? "jill_unit_update" : "jill_unit_store";
        $xoopsTpl->assign('next_op', $op);

        //套用formValidator驗證機制
        $formValidator = new FormValidator("#myForm", true);
        $formValidator->render();

        
    
        //加入Token安全機制
        Utility::token_form();
    }


    //新增資料到 jill_unit Jill_unit::store()
    public static function store($data_arr = [])
    {
        global $xoopsDB, $xoopsUser;
        Tools::chk('admin');

        //Token 驗證由入口檔負責（見 set.php 的 jill_unit_store）
        if (empty($data_arr)) {
            $data_arr = $_POST;
        }

        $unit = Tools::filter('unit', $data_arr['unit'] ?? '', 'write', self::$filter_arr);
        $unit_code = Tools::filter('unit_code', $data_arr['unit_code'] ?? '', 'write', self::$filter_arr);
        $sort = Tools::filter('sort', $data_arr['sort'] ?? 0, 'write', self::$filter_arr);

        

        $sql = "INSERT INTO `" . $xoopsDB->prefix("jill_unit") . "` (
            `unit`, 
            `unit_code`, 
            `sort`
        ) VALUES(
            '{$unit}', 
            '{$unit_code}', 
            '{$sort}'
        )";
        $xoopsDB->queryF($sql) or Utility::web_error($sql);

        //取得最後新增資料的流水編號
        $usn = $xoopsDB->getInsertId();
        
        return $usn;
    }


    //更新 jill_unit 某一筆資料 Jill_unit::update()
    public static function update($where_arr=[], $data_arr = [])
    {
        global $xoopsDB, $xoopsUser;
        Tools::chk('admin');

        $and = Tools::get_and_where($where_arr);

        if (!empty($data_arr)) {
            $allowed_cols = ['unit', 'unit_code', 'is_enable', 'sort'];
            $data_arr     = array_intersect_key($data_arr, array_flip($allowed_cols));
            $col_arr      = [];

            foreach ($data_arr as $key => $value) {
                $value = Tools::filter($key, $value, 'write', self::$filter_arr);
                $col_arr[] = "`$key` = '{$value}'";
            }
            $update_cols = implode(', ', $col_arr);
            $sql = "UPDATE `" . $xoopsDB->prefix("jill_unit") . "` SET
            $update_cols WHERE 1 $and";
        } else {
            //Token 驗證由入口檔負責（見 set.php 的 jill_unit_update）
            $unit = Tools::filter('unit', Request::getString('unit', '', 'POST'), 'write', self::$filter_arr);
            $unit_code = Tools::filter('unit_code', Request::getString('unit_code', '', 'POST'), 'write', self::$filter_arr);
            $sort = Tools::filter('sort', Request::getInt('sort', 0, 'POST'), 'write', self::$filter_arr);
            

            $sql = "UPDATE `" . $xoopsDB->prefix("jill_unit") . "` SET 
            `unit` = '{$unit}', 
            `unit_code` = '{$unit_code}', 
            `sort` = '{$sort}'
            WHERE 1 $and";
        }
        $xoopsDB->queryF($sql) or Utility::web_error($sql);
        
        return $where_arr['usn'];
    }


    //刪除 jill_unit 某筆資料資料 Jill_unit::destroy()
    public static function destroy($usn = '')
    {
        global $xoopsDB;
        Tools::chk('admin');

        $usn = (int) $usn;
        if(empty($usn)) {
            return;
        }

        $sql = "DELETE FROM `" . $xoopsDB->prefix("jill_unit") . "`
        WHERE `usn` = '{$usn}'";
        $xoopsDB->queryF($sql) or Utility::web_error($sql);

    }




    //依拖曳結果重寫排序 Jill_unit::save_sort()
    public static function save_sort($primary_key_arr = [])
    {
        global $xoopsDB;
        Tools::chk('admin');

        $sort = 1;
        foreach ((array) $primary_key_arr as $primary_keys) {
            list($usn) = explode('-', $primary_keys);
            $usn = (int) $usn;
            if (empty($usn)) {
                continue;
            }

            $sql = "UPDATE `" . $xoopsDB->prefix("jill_unit") . "` SET `sort` = '{$sort}' WHERE `usn` = '{$usn}'";
            $xoopsDB->queryF($sql) or Utility::web_error($sql);
            $sort++;
        }
    }


    //自動取得 jill_unit 的最新排序 Jill_unit::get_max()
    public static function max_sort()
    {
        global $xoopsDB;
        $sql = "select max(`sort`) from `" . $xoopsDB->prefix("jill_unit") . "`";
        $result = $xoopsDB->query($sql) or Utility::web_error($sql);
        list($sort) = $xoopsDB->fetchRow($result);
        return ++$sort;
    }

}
