<?php
namespace XoopsModules\Jill_receipt;

use Xmf\Request;
use XoopsModules\Tadtools\Wcag;



/**
 * Class Tools
 */
class Tools
{
    // 變數過濾
    public static function filter($key, $value, $mode = "read", $filter_arr = [])
    {
        global $xoopsDB;
        $myts = \MyTextSanitizer::getInstance();

        if (isset($filter_arr['pass']) && in_array($key, $filter_arr['pass'])) {
            return $value;
        }

        if ($mode == 'write' && in_array($key, $filter_arr['json'])) {
            $value = json_encode($value, 256);
        }

        if (is_array($value)) {
            foreach ($value as $k => $v) {
                if (isset($filter_arr['json']) and is_array($filter_arr['json']) and in_array($key, $filter_arr['json'])) {
                    $v = self::filter($k, $v, $mode, $filter_arr);
                } else {
                    $v = self::filter($key, $v, $mode, $filter_arr);
                }
                $value[$k] = $v;
            }
        } else {
            if (isset($filter_arr['int']) && in_array($key, $filter_arr['int'], true)) {
                $value = (int) $value;
            } elseif (isset($filter_arr['html']) && in_array($key, $filter_arr['html'], true)) {
                if ($mode == 'edit') {
                    $value = $myts->htmlSpecialChars($value);
                } else {
                    $value = ($mode == 'write') ? $xoopsDB->escape(Wcag::amend(trim($value))) : $myts->displayTarea($value, 1, 1, 1, 1, 0);
                }
            } elseif (isset($filter_arr['text']) && in_array($key, $filter_arr['text'], true)) {
                if ($mode == 'edit') {
                    $value = $myts->htmlSpecialChars($value);
                } else {
                    $value = ($mode == 'write') ? $xoopsDB->escape(trim($value)) : $myts->displayTarea($value, 0, 0, 0, 1, 1);
                }
            } elseif (isset($filter_arr['json']) && in_array($key, $filter_arr['json'], true)) {

                if ($mode == 'write') {
                    $value = $xoopsDB->escape(trim($value));
                } else {
                    $value = json_decode($value, true);
                    foreach ($value as $k => $v) {
                        $value[$k] = self::filter($k, $v, $mode);
                    }
                }

            } elseif (!isset($filter_arr['pass']) || !in_array($key, $filter_arr['pass'], true)) {
                if ($mode == 'edit') {
                    $value = $myts->htmlSpecialChars($value);
                } else {
                    $value = ($mode == 'write') ? $xoopsDB->escape(trim($value)) : $myts->htmlSpecialChars($value);
                }
            }
        }

        return $value;
    }


    // 取得資料庫條件
    public static function get_and_where($where_arr = '', $prefix = '')
    {
        global $xoopsDB;
        if (is_array($where_arr)) {
            $and_where_arr = '';
            foreach ($where_arr as $col => $value) {
                if (!is_string($col)) {
                    continue; // 避免非字串 key 的 SQL 注入
                }
                $and_where_arr .= " and {$prefix}`{$col}` = '" . $xoopsDB->escape($value) . "'";
            }
        } else {
            $and_where_arr = $where_arr;
        }
        return $and_where_arr;
    }

    /**
     * 刪除用的 GET 連結：自帶一次性 token，且不使用 $_SERVER['PHP_SELF']
     * PHP_SELF 會夾帶 path-info（index.php/'+alert(1)+'），而 SweetAlert 是把網址原樣
     * 塞進 JS 字串，等於反射型 XSS。
     * SCRIPT_NAME 由伺服器決定、不含 path-info，是同樣好用但安全的來源。
     */
    public static function destroy_url(string $query): string
    {
        $token = $GLOBALS['xoopsSecurity']->createToken();
        return htmlspecialchars($_SERVER['SCRIPT_NAME'], ENT_QUOTES) . "?XOOPS_TOKEN_REQUEST={$token}&{$query}";
    }

    // 取得資料庫顯示欄位
    public static function get_view_col($view_cols = [], $prefix = '')
    {
        if (empty($view_cols)) {
            $view_col = $prefix . '*';
        } elseif (is_array($view_cols)) {
            $view_col = $prefix . '`' . implode("`, `{$prefix}", $view_cols) . '`';
        } else {
            $view_col = $view_cols;
        }
        return $view_col;
    }

    // 取得資料庫排序條件
    public static function get_order($order_arr = [], $prefix = '')
    {
        $before_sql = $order_sql = $after_sql = '';
        $before_items = $order_items = $after_items = [];
        if ($order_arr) {
            foreach ($order_arr as $col => $asc) {
                if ($col === 'before order') {
                    $before_items[] = $asc;
                } elseif ($col === 'after order') {
                    $after_items[] = $asc;
                } elseif (!is_string($col) or empty($col)) {
                    $order_items[] = $asc;
                } else {
                    $order_items[] = "{$prefix}`{$col}` $asc";
                }
            }

            $before_sql = empty($before_items) ? '' : implode(',', $before_items);
            $order_sql = empty($order_items) ? '' : "ORDER BY " . implode(',', $order_items);
            $after_sql = empty($after_items) ? '' : implode(',', $after_items);
        }
        return "$before_sql $order_sql $after_sql";
    }

    // 過濾所有資料
    public static function filter_all_data($filter, $data, $filter_arr)
    {
        if ($filter) {
            foreach ($data as $key => $value) {
                $data[$key] = self::filter($key, $value, $filter, $filter_arr);
            }
        }
        return $data;
    }

    /**
     * 權限判斷的唯一入口。管理員一律放行，其餘依 $what 判定：
     *   admin   模組管理員（讀 session，由 get_session() 寫入）
     *   receipt 可填報：所屬群組在偏好設定 receipt_group 中
     *   manager 可審核：email 在偏好設定 receipt_manager 中
     *   owner   資料擁有者本人（需傳 $owner_uid）
     */
    public static function can(string $what = 'admin', int $owner_uid = 0): bool
    {
        global $xoopsUser;

        //管理員一律放行
        if (isset($xoopsUser) && is_object($xoopsUser) && $xoopsUser->isAdmin()) {
            return true;
        }
        if (!$xoopsUser) {
            return false;
        }

        switch ($what) {
            case 'receipt':
                return (bool) array_intersect($xoopsUser->groups(), (array) self::config('receipt_group'));

            case 'manager':
                //偏好設定容易夾雜空白，先去掉；空白項目一併濾掉，避免空 email 誤判
                $managers = array_filter(explode(';', str_replace(' ', '', (string) self::config('receipt_manager'))));
                $email = (string) $xoopsUser->email();
                return $email !== '' && in_array($email, $managers, true);

            case 'owner':
                return $owner_uid > 0 && (int) $xoopsUser->uid() === $owner_uid;

            default:
                //admin 已在上面判定過
                return false;
        }
    }

    /**
     * 權限守門的唯一入口：沒過就 redirect，$mode = 'return' 則改回傳 false
     *
     * @param string $what      同 can()
     * @param int    $owner_uid 資料擁有者 uid（$what = 'owner' 時使用）
     */
    public static function chk(string $what = 'admin', int $owner_uid = 0, string $mode = ''): bool
    {
        if (self::can($what, $owner_uid)) {
            return true;
        }
        if ($mode === 'return') {
            return false;
        }

        $msg = ($what === 'receipt') ? _MD_JILLRECEIPT_GROUPERROR : _MD_JILLRECEIPT_NOPERM;
        redirect_header(XOOPS_URL . '/modules/jill_receipt/index.php', 3, $msg);
    }

    /**
     * 取得本模組偏好設定值
     * 在模組頁面直接讀 $xoopsModuleConfig；區塊或他模組情境則自行載入
     */
    public static function config(string $name, bool $force_reload = false)
    {
        global $xoopsModuleConfig;
        if (!$force_reload && isset($xoopsModuleConfig[$name])) {
            return $xoopsModuleConfig[$name];
        }

        static $cfg = null;
        if ($cfg === null || $force_reload) {
            $module = \XoopsModule::getByDirname('jill_receipt');
            $cfg = $module ? \xoops_gethandler('config')->getConfigList($module->getVar('mid')) : [];
        }
        return isset($cfg[$name]) ? $cfg[$name] : null;
    }

    //入款帳戶：偏好設定 account_set 的「代碼=名稱;代碼=名稱」字串
    public static function get_account_all(): array
    {
        $accounts = [];
        foreach (explode(';', (string) self::config('account_set')) as $account) {
            if (false === strpos($account, '=')) {
                continue;
            }
            list($code, $name) = explode('=', $account, 2);
            $accounts[trim($code)] = trim($name);
        }
        return $accounts;
    }

    //製單狀態對照表（對應 jill_receipt.status 的 enum('0','1','2','3')）
    public static function get_status_arr(): array
    {
        return [
            '0' => _MD_JILLRECEIPT_STATUS0,
            '1' => _MD_JILLRECEIPT_STATUS1,
            '2' => _MD_JILLRECEIPT_STATUS2,
            '3' => _MD_JILLRECEIPT_STATUS3,
        ];
    }

    public static function get_status_name($status): string
    {
        $status_arr = self::get_status_arr();
        return isset($status_arr[(string) $status]) ? $status_arr[(string) $status] : _MD_JILLRECEIPT_STATUS0;
    }

    /**
     * 寫入模組偏好設定（等同後台「模組設定」，但在前台改）
     * 交給 setConfValueForInput() 依 valuetype 處理序列化，陣列型（group_multi）才會存對
     */
    public static function set_module_config($name, $value)
    {
        $module = \XoopsModule::getByDirname('jill_receipt');
        if (!is_object($module)) {
            return false;
        }

        $config_handler = \xoops_getHandler('config');
        $criteria = new \CriteriaCompo();
        $criteria->add(new \Criteria('conf_modid', (int) $module->getVar('mid')));
        $criteria->add(new \Criteria('conf_name', $name));
        $configs = $config_handler->getConfigs($criteria);
        if (empty($configs)) {
            return false;
        }

        $config = $configs[0];
        $config->setConfValueForInput($value);
        return $config_handler->insertConfig($config);
    }

    //模組設定表單（前台版的後台偏好設定）
    public static function config_form()
    {
        global $xoopsTpl;
        self::chk('admin');

        $xoopsTpl->assign('account_set', (string) self::config('account_set'));
        $xoopsTpl->assign('receipt_manager', (string) self::config('receipt_manager'));
        //轉成 [gid => true] 供樣板直接判斷是否勾選
        $checked = [];
        foreach ((array) self::config('receipt_group') as $gid) {
            $checked[(int) $gid] = true;
        }
        $xoopsTpl->assign('receipt_group', $checked);

        //可選群組清單
        $member_handler = \xoops_getHandler('member');
        $xoopsTpl->assign('groupArr', $member_handler->getGroupList());

        //套用formValidator驗證機制
        $formValidator = new \XoopsModules\Tadtools\FormValidator("#myForm", true);
        $formValidator->render();

        //加入Token安全機制
        \XoopsModules\Tadtools\Utility::token_form();
    }

    //儲存模組設定
    public static function save_config()
    {
        self::chk('admin');

        //入款帳戶：去掉句尾分號與空項目，只留「代碼=名稱」格式的項目
        $account_items = [];
        foreach (explode(';', Request::getString('account_set')) as $item) {
            $item = trim($item);
            if ($item !== '' && false !== strpos($item, '=')) {
                list($code, $name) = explode('=', $item, 2);
                $account_items[] = trim($code) . '=' . trim($name);
            }
        }
        $account_set = implode(';', $account_items);

        //管理人 email：分號隔開，去空白與空項目
        $manager_items = array_filter(array_map('trim', explode(';', Request::getString('receipt_manager'))));
        $receipt_manager = implode(';', $manager_items);

        //填報群組：group_multi 是陣列型
        $receipt_group = array_values(array_filter(array_map('intval', Request::getArray('receipt_group'))));

        self::set_module_config('account_set', $account_set);
        self::set_module_config('receipt_manager', $receipt_manager);
        self::set_module_config('receipt_group', $receipt_group);
        self::config('', true); // 更新後強制重置快取
    }

    //取得session
    public static function get_session()
    {
        global $xoopsUser;

        //判斷是否對該模組有管理權限
        //每次請求重算，不快取在 session：快取會讓登入前算出的 false（或降權前的 true）延續整個 session
        $_SESSION['jill_receipt_adm'] = isset($xoopsUser) && \is_object($xoopsUser) ? $xoopsUser->isAdmin() : false;

        //供樣板判斷用，同樣每次請求重算
        $_SESSION['jill_receipt_can_receipt'] = self::can('receipt');
        $_SESSION['jill_receipt_can_manager'] = self::can('manager');

        if (!isset($_SESSION['now_user'])) {
            $_SESSION['now_user'] = ($xoopsUser) ? $xoopsUser->toArray() : [];
        }

        if ($_SESSION['now_user']) {
            if (!isset($_SESSION['SchoolCode'])) {
                if (isset($_REQUEST['SchoolCode']) && $_REQUEST['SchoolCode']) {
                    $_SESSION['SchoolCode'] = Request::getString('SchoolCode');
                } else {
                    $_SESSION['SchoolCode'] = ($xoopsUser) ? $xoopsUser->user_intrest() : false;
                }
            }
        }
    }
}
