<h3 class="text-center my-3"><{$account_name}></h3>

<div class="text-center my-3">
    <a href="<{$smarty.server.PHP_SELF}>" class="btn btn-sm btn-outline-secondary me-2" aria-label="<{$smarty.const._TAD_BACK_PAGE}>">
        <i class="fa-solid fa-turn-up fa-rotate-270" aria-hidden="true"></i> <{$smarty.const._TAD_BACK_PAGE}>
    </a>
    <{if $smarty.session.jill_receipt_adm|default:false or ($uid == $xoops_userid and $status == '0')}>
        <a href="javascript:jill_receipt_destroy_func(<{$rsn}>);" class="btn btn-sm btn-danger" aria-label="<{$smarty.const._TAD_DEL}>"><i class="fa fa-times" aria-hidden="true"></i> <{$smarty.const._TAD_DEL}></a>
        <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_edit&rsn=<{$rsn}>" class="btn btn-sm btn-warning" aria-label="<{$smarty.const._TAD_EDIT}>"><i class="fa fa-pencil" aria-hidden="true"></i> <{$smarty.const._TAD_EDIT}></a>
    <{/if}>
    <{if $smarty.session.jill_receipt_can_receipt|default:false}>
        <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_create" class="btn btn-sm btn-primary" aria-label="<{$smarty.const._TAD_ADD}>"><i class="fa fa-plus" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}></a>
    <{/if}>
</div>

<div class="text-center my-3">
    <div class="alert alert-secondary d-inline-block text-center py-1 px-4 mx-auto text-dark">
        <i class="fa fa-user" aria-hidden="true"></i> <{$uid_name}>
        <span class="ms-3"><i class="fa fa-calendar" aria-hidden="true"></i> <{$create_date}></span>
    </div>
</div>

<{if $title|default:false}>
    <div class="p-3 my-3 border rounded bg-light text-dark">
        <{$title}>
    </div>
<{/if}>

<table class="table table-bordered table-striped align-middle mt-3">
    <caption style="caption-side: top;" class="visually-hidden"><{$account_name}> <{$smarty.const._MD_JILLRECEIPT_MYLIST}></caption>
    <tbody>
        <tr>
            <th scope="row" class="w-25 bg-light text-dark"><{$smarty.const._MD_JILLRECEIPT_UNIT}></th>
            <td class="w-75"><{$unit}></td>
        </tr>
        <tr>
            <th scope="row" class="w-25 bg-light text-dark"><{$smarty.const._MD_JILLRECEIPT_AMOUNT}></th>
            <td class="w-75"><{$amount}></td>
        </tr>
        <tr>
            <th scope="row" class="w-25 bg-light text-dark"><{$smarty.const._MD_JILLRECEIPT_STATUS}></th>
            <td class="w-75"><{$status_name}></td>
        </tr>
        <tr>
            <th scope="row" class="w-25 bg-light text-dark"><{$smarty.const._MD_JILLRECEIPT_IN_DATE}></th>
            <td class="w-75"><{$in_date}></td>
        </tr>
        <tr>
            <th scope="row" class="w-25 bg-light text-dark"><{$smarty.const._MD_JILLRECEIPT_TAX_ID}></th>
            <td class="w-75"><{$tax_id}></td>
        </tr>
        <tr>
            <th scope="row" class="w-25 bg-light text-dark"><{$smarty.const._MD_JILLRECEIPT_NOTE}></th>
            <td class="w-75"><{$note}></td>
        </tr>
    </tbody>
</table>
