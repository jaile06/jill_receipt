<h3 class="my-3 text-center"><{$smarty.const._MD_JILLRECEIPT_MYLIST}></h3>

<{if $all_jill_receipt|default:false}>
    <table data-toggle="table" data-pagination="true" data-search="true" data-mobile-responsive="true" class="table table-sm table-striped table-hover align-middle">
        <caption style="caption-side: top;" class="visually-hidden"><{$smarty.const._MD_JILLRECEIPT_MYLIST}></caption>
        <thead>
            <tr>
                <th scope="col" data-field="create_date" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_CREATE_DATE}></th>
                <th scope="col" data-field="account" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_ACCOUNT}></th>
                <th scope="col" data-field="unit" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_UNIT}></th>
                <th scope="col" data-field="title" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_TITLE}></th>
                <th scope="col" data-field="amount" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_AMOUNT}></th>
                <th scope="col" data-field="uid" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_UID}></th>
                <th scope="col" data-field="in_date" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_IN_DATE}></th>
                <th scope="col" data-field="tax_id" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_TAX_ID}></th>
                <th scope="col" data-field="status" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_STATUS}></th>
                <th scope="col" data-field="note" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_NOTE}></th>
                <th scope="col" class="nowrap c text-center"><{$smarty.const._TAD_FUNCTION}></th>
            </tr>
        </thead>
        <tbody>
            <{foreach from=$all_jill_receipt key=k item=data name=all_jill_receipt}>
                <tr>
                    <td class="nowrap text-center"><{$data.create_date}></td>
                    <td><a href="<{$xoops_url}>/modules/jill_receipt/index.php?rsn=<{$data.rsn}>"><{$data.account_name}></a></td>
                    <td><{$data.unit}></td>
                    <td><{$data.title}></td>
                    <td class="text-end"><{$data.amount}></td>
                    <td class="text-center"><{$data.uid_name}></td>
                    <td class="nowrap text-center"><{$data.in_date}></td>
                    <td class="text-center"><{$data.tax_id}></td>
                    <td class="text-center"><{$data.status_name}></td>
                    <td><{$data.note}></td>
                    <td class="nowrap text-center">
                        <{if $smarty.session.jill_receipt_adm|default:false or ($data.uid == $xoops_userid and $data.status == '0')}>
                            <a href="javascript:jill_receipt_destroy_func(<{$data.rsn}>);" class="btn btn-sm btn-danger" aria-label="<{$smarty.const._TAD_DEL}>"><i class="fa fa-trash" aria-hidden="true"></i></a>
                            <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_edit&rsn=<{$data.rsn}>" class="btn btn-sm btn-warning" aria-label="<{$smarty.const._TAD_EDIT}>"><i class="fa fa-pencil" aria-hidden="true"></i></a>
                        <{/if}>
                    </td>
                </tr>
            <{/foreach}>
        </tbody>
    </table>

    <div class="bar"><{$bar|default:''}></div>
<{else}>
    <div class="alert alert-secondary text-center text-dark my-3">
        <p class="fs-5 fw-bold my-0"><{$smarty.const._TAD_EMPTY}></p>
    </div>
<{/if}>

<{if $smarty.session.jill_receipt_can_receipt|default:false}>
    <div class="text-end my-3">
        <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_create" class="btn btn-primary">
            <i class="fa fa-plus" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}>
        </a>
    </div>
<{else}>
    <div class="alert alert-secondary text-center text-dark my-3"><{$smarty.const._MD_JILLRECEIPT_GROUPERROR}></div>
<{/if}>
