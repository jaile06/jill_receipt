<h3 class="my text-center"><{$smarty.const._MD_JILLRECEIPT_MYLIST}></h3>

<{if $all_jill_receipt|default:false}>
    <table data-toggle="table" data-pagination="true" data-search="true" data-mobile-responsive="true" class="table table-sm table-striped table-hover">
        <thead>
            <tr>
                <th data-field="create_date" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPT_CREATE_DATE}></th>
                <th data-field="account" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPT_ACCOUNT}></th>
                <th data-field="unit" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPT_UNIT}></th>
                <th data-field="title" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPT_TITLE}></th>
                <th data-field="amount" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPT_AMOUNT}></th>
                <th data-field="uid" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPT_UID}></th>
                <th data-field="in_date" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPT_IN_DATE}></th>
                <th data-field="tax_id" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPT_TAX_ID}></th>
                <th data-field="status" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPT_STATUS}></th>
                <th data-field="note" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPT_NOTE}></th>
                <th><{$smarty.const._TAD_FUNCTION}></th>
            </tr>
        </thead>
        <{foreach from=$all_jill_receipt key=k item=data name=all_jill_receipt}>
            <tr>
                <td class="nowrap"><{$data.create_date}></td>
                <td><a href="<{$xoops_url}>/modules/jill_receipt/index.php?rsn=<{$data.rsn}>"><{$data.account_name}></a></td>
                <td><{$data.unit}></td>
                <td><{$data.title}></td>
                <td class="text-end"><{$data.amount}></td>
                <td><{$data.uid_name}></td>
                <td class="nowrap"><{$data.in_date}></td>
                <td><{$data.tax_id}></td>
                <td><{$data.status_name}></td>
                <td><{$data.note}></td>
                <td class="nowrap">
                    <{if $smarty.session.jill_receipt_adm|default:false or $data.uid == $xoops_userid}>
                        <a href="javascript:jill_receipt_destroy_func(<{$data.rsn}>);" class="btn btn-sm btn-danger" title="<{$smarty.const._TAD_DEL}>"><i class="fa fa-trash"></i></a>
                        <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_edit&rsn=<{$data.rsn}>" class="btn btn-sm btn-warning" title="<{$smarty.const._TAD_EDIT}>"><i class="fa fa-pencil"></i></a>
                    <{/if}>
                </td>
            </tr>
        <{/foreach}>
    </table>

    <div class="bar"><{$bar|default:''}></div>
<{else}>
    <div class="alert alert-warning text-center">
        <h3><{$smarty.const._TAD_EMPTY}></h3>
    </div>
<{/if}>

<{if $smarty.session.jill_receipt_can_receipt|default:false}>
    <div class="text-end my-3">
        <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_create" class="btn btn-info">
            <i class="fa fa-plus"></i> <{$smarty.const._TAD_ADD}>
        </a>
    </div>
<{else}>
    <div class="alert alert-info text-center"><{$smarty.const._MD_JILLRECEIPT_GROUPERROR}></div>
<{/if}>
