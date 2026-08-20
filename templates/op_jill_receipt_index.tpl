<div class="d-flex justify-content-between align-items-center mb-4">
    <h3 class="my-0 text-dark fw-bold">
        <i class="fa-solid fa-file-invoice-dollar text-primary me-2" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_MYLIST}>
    </h3>
    <{if $smarty.session.jill_receipt_can_receipt|default:false}>
        <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_create" class="btn btn-primary shadow-sm">
            <i class="fa fa-plus me-1" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}>
        </a>
    <{/if}>
</div>

<{if $all_jill_receipt|default:false}>
    <div class="receipt-card p-3 mb-4">
        <table data-toggle="table" data-pagination="true" data-search="true" data-mobile-responsive="true" class="table table-sm table-receipt table-hover align-middle mb-0">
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
                        <td class="nowrap text-center text-aaa-muted"><{$data.create_date}></td>
                        <td><a href="<{$xoops_url}>/modules/jill_receipt/index.php?rsn=<{$data.rsn}>" class="fw-semibold text-primary text-decoration-none"><{$data.account_name}></a></td>
                        <td><span class="badge bg-light text-dark border"><{$data.unit}></span></td>
                        <td class="text-dark"><{$data.title}></td>
                        <td class="text-end nowrap"><span class="receipt-amount"><{$data.amount|number_format:0}></span></td>
                        <td class="text-center nowrap text-dark"><i class="fa fa-user-circle text-dark me-1" aria-hidden="true"></i><{$data.uid_name}></td>
                        <td class="nowrap text-center text-dark"><{$data.in_date}></td>
                        <td class="text-center font-monospace text-dark"><{$data.tax_id}></td>
                        <td class="text-center nowrap">
                            <{if $data.status == '1'}>
                                <span class="badge bg-success text-white px-2 py-1"><i class="fa fa-check-circle me-1" aria-hidden="true"></i><{$data.status_name}></span>
                            <{elseif $data.status == '2'}>
                                <span class="badge bg-dark text-white px-2 py-1"><i class="fa fa-hand-holding-dollar me-1" aria-hidden="true"></i><{$data.status_name}></span>
                            <{elseif $data.status == '3'}>
                                <span class="badge bg-danger text-white px-2 py-1"><i class="fa fa-ban me-1" aria-hidden="true"></i><{$data.status_name}></span>
                            <{else}>
                                <span class="badge bg-warning text-dark border px-2 py-1"><i class="fa fa-clock me-1" aria-hidden="true"></i><{$data.status_name}></span>
                            <{/if}>
                        </td>
                        <td class="text-dark"><{$data.note}></td>
                        <td class="nowrap text-center">
                            <{if $smarty.session.jill_receipt_adm|default:false or ($data.uid == $xoops_userid and $data.status == '0')}>
                                <div class="btn-group btn-group-sm" role="group">
                                    <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_edit&rsn=<{$data.rsn}>" class="btn btn-outline-dark" aria-label="<{$smarty.const._TAD_EDIT}>"><i class="fa fa-pencil text-dark" aria-hidden="true"></i></a>
                                    <a href="javascript:jill_receipt_destroy_func(<{$data.rsn}>);" class="btn btn-outline-danger" aria-label="<{$smarty.const._TAD_DEL}>"><i class="fa fa-trash" aria-hidden="true"></i></a>
                                </div>
                            <{/if}>
                        </td>
                    </tr>
                <{/foreach}>
            </tbody>
        </table>
    </div>

    <div class="bar"><{$bar|default:''}></div>
<{else}>
    <div class="receipt-card p-5 text-center my-4">
        <i class="fa-regular fa-folder-open fa-3x text-aaa-muted mb-3" aria-hidden="true"></i>
        <p class="fs-5 text-dark my-0"><{$smarty.const._TAD_EMPTY}></p>
    </div>
<{/if}>
