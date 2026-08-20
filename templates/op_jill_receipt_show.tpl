<h3 class="my text-center">
    <a href="<{$smarty.server.PHP_SELF}>" class="text-black-50" data-bs-toggle="tooltip" title="<{$smarty.const._TAD_BACK_PAGE}>">
        <i class="fa-solid fa-turn-up fa-rotate-270"></i>
    </a>
    <{$account_name}>
</h3>

<div class="text-center">
    <{if $smarty.session.jill_receipt_adm|default:false or $uid == $xoops_userid}>
        <a href="javascript:jill_receipt_destroy_func(<{$rsn}>);" class="btn btn-sm btn-danger" data-bs-toggle="tooltip" title="<{$smarty.const._TAD_DEL}>"><i class="fa fa-times" aria-hidden="true"></i></a>
        <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_edit&rsn=<{$rsn}>" class="btn btn-sm btn-warning" data-bs-toggle="tooltip" title="<{$smarty.const._TAD_EDIT}>"><i class="fa fa-pencil" aria-hidden="true"></i> <{$smarty.const._TAD_EDIT}></a>
    <{/if}>
    <{if $smarty.session.jill_receipt_can_receipt|default:false}>
        <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_create" class="btn btn-sm btn-primary" data-bs-toggle="tooltip" title="<{$smarty.const._TAD_ADD}>"><i class="fa fa-plus" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}></a>
    <{/if}>
</div>
<div class="text-center">
    <div class="alert alert-warning d-inline-block text-center py-1 px-4 my-3 mx-auto">
        <i class="fa fa-user"></i> <{$uid_name}>
        <i class="fa fa-calendar"></i> <{$create_date}>
    </div>
</div>


<{if $title|default:false}>
    <div class="my-border">
        <{$title}>
    </div>
<{/if}>


<div class="vtb mt-3">
<!--補助單位-->
<ul>
    <li class="w2 vtitle"><{$smarty.const._MD_JILLRECEIPT_UNIT}></li>
    <li class="w8"><{$unit}></li>
</ul>

<!--金額-->
<ul>
    <li class="w2 vtitle"><{$smarty.const._MD_JILLRECEIPT_AMOUNT}></li>
    <li class="w8"><{$amount}></li>
</ul>

<!--是否製單-->
<ul>
    <li class="w2 vtitle"><{$smarty.const._MD_JILLRECEIPT_STATUS}></li>
    <li class="w8"><{$status_name}></li>
</ul>

<!--收入日期-->
<ul>
    <li class="w2 vtitle"><{$smarty.const._MD_JILLRECEIPT_IN_DATE}></li>
    <li class="w8"><{$in_date}></li>
</ul>

<!--統一編號-->
<ul>
    <li class="w2 vtitle"><{$smarty.const._MD_JILLRECEIPT_TAX_ID}></li>
    <li class="w8"><{$tax_id}></li>
</ul>

<!--備註-->
<ul>
    <li class="w2 vtitle"><{$smarty.const._MD_JILLRECEIPT_NOTE}></li>
    <li class="w8"><{$note}></li>
</ul>
</div>
