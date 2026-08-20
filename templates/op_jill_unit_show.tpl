<h3 class="text-center my-3"><{$unit}></h3>

<div class="text-center my-3">
    <a href="<{$smarty.server.PHP_SELF}>#pane_unit" class="btn btn-sm btn-outline-secondary me-2" aria-label="<{$smarty.const._TAD_BACK_PAGE}>">
        <i class="fa-solid fa-turn-up fa-rotate-270" aria-hidden="true"></i> <{$smarty.const._TAD_BACK_PAGE}>
    </a>
    <{if $smarty.session.jill_receipt_adm|default:false}>
        <a href="javascript:jill_unit_destroy_func(<{$usn}>);" class="btn btn-sm btn-danger" aria-label="<{$smarty.const._TAD_DEL}>"><i class="fa fa-times" aria-hidden="true"></i> <{$smarty.const._TAD_DEL}></a>
        <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_edit&usn=<{$usn}>" class="btn btn-sm btn-warning" aria-label="<{$smarty.const._TAD_EDIT}>"><i class="fa fa-pencil" aria-hidden="true"></i> <{$smarty.const._TAD_EDIT}></a>
        <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_create" class="btn btn-sm btn-primary" aria-label="<{$smarty.const._TAD_ADD}>"><i class="fa fa-plus" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}></a>
    <{/if}>
</div>

<table class="table table-bordered table-striped align-middle mt-3">
    <caption style="caption-side: top;" class="visually-hidden"><{$unit}> <{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT}></caption>
    <tbody>
        <tr>
            <th scope="row" class="w-25 bg-light text-dark"><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT_CODE}></th>
            <td class="w-75"><{$unit_code}></td>
        </tr>
    </tbody>
</table>
