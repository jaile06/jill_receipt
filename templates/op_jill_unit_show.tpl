<h3 class="my text-center">
    <a href="<{$smarty.server.PHP_SELF}>#pane_unit" class="text-black-50" data-bs-toggle="tooltip" title="<{$smarty.const._TAD_BACK_PAGE}>">
        <i class="fa-solid fa-turn-up fa-rotate-270"></i>
    </a>
    <{$unit}>
</h3>

<div class="text-center">
    <{if $smarty.session.jill_receipt_adm|default:false}>
        <a href="javascript:jill_unit_destroy_func(<{$usn}>);" class="btn btn-sm btn-danger" data-bs-toggle="tooltip" title="<{$smarty.const._TAD_DEL}>"><i class="fa fa-times" aria-hidden="true"></i></a>
        <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_edit&usn=<{$usn}>" class="btn btn-sm btn-warning" data-bs-toggle="tooltip" title="<{$smarty.const._TAD_EDIT}>"><i class="fa fa-pencil" aria-hidden="true"></i> <{$smarty.const._TAD_EDIT}></a>
        <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_create" class="btn btn-sm btn-primary" data-bs-toggle="tooltip" title="<{$smarty.const._TAD_ADD}>"><i class="fa fa-plus" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}></a>
    <{/if}>
</div>



<div class="vtb mt-3">
<!--單位代碼-->
<ul>
    <li class="w2 vtitle"><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT_CODE}></li>
    <li class="w8"><{$unit_code}></li>
</ul>
</div>
