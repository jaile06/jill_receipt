<?php
use XoopsModules\Tadtools\Utility;
if (!class_exists('XoopsModules\Tadtools\Utility')) {
    require XOOPS_ROOT_PATH . '/modules/tadtools/preloads/autoloader.php';
}



function xoops_module_install_jill_receipt(&$module)
{

    Utility::mk_dir(XOOPS_ROOT_PATH . "/uploads/jill_receipt");
    Utility::mk_dir(XOOPS_ROOT_PATH . "/uploads/jill_receipt/file");
    Utility::mk_dir(XOOPS_ROOT_PATH . "/uploads/jill_receipt/image");
    Utility::mk_dir(XOOPS_ROOT_PATH . "/uploads/jill_receipt/image/.thumbs");

    return true;
}
