<div class="receipt-card max-w-800 mx-auto overflow-hidden mb-4">
    <div class="receipt-header d-flex justify-content-between align-items-center flex-wrap gap-2">
        <h3 class="my-0 text-dark fw-bold">
            <i class="fa-solid fa-file-invoice text-primary me-2" aria-hidden="true"></i><{$account_name}>
        </h3>
        <div class="d-flex align-items-center gap-2">
            <a href="<{$smarty.server.SCRIPT_NAME}>" class="btn btn-sm btn-outline-dark" aria-label="<{$smarty.const._TAD_BACK_PAGE}>">
                <i class="fa-solid fa-arrow-left me-1" aria-hidden="true"></i> <{$smarty.const._TAD_BACK_PAGE}>
            </a>
            <{if $smarty.session.jill_receipt_adm|default:false or ($uid == $xoops_userid and $status == '0')}>
                <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_edit&rsn=<{$rsn}>" class="btn btn-sm btn-outline-dark" aria-label="<{$smarty.const._TAD_EDIT}>">
                    <i class="fa fa-pencil me-1" aria-hidden="true"></i> <{$smarty.const._TAD_EDIT}>
                </a>
                <a href="javascript:jill_receipt_destroy_func(<{$rsn}>);" class="btn btn-sm btn-outline-danger" aria-label="<{$smarty.const._TAD_DEL}>">
                    <i class="fa fa-trash me-1" aria-hidden="true"></i> <{$smarty.const._TAD_DEL}>
                </a>
            <{/if}>
            <{if $smarty.session.jill_receipt_can_receipt|default:false}>
                <a href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_create" class="btn btn-sm btn-primary shadow-sm" aria-label="<{$smarty.const._TAD_ADD}>">
                    <i class="fa fa-plus me-1" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}>
                </a>
            <{/if}>
        </div>
    </div>

    <div class="p-4">
        <!-- 填報者與日期資訊條 -->
        <div class="d-flex align-items-center flex-wrap gap-3 py-2 px-3 mb-4 bg-light rounded text-dark border">
            <div><i class="fa-solid fa-user-tie text-primary me-1" aria-hidden="true"></i><span class="fw-bold text-dark"><{$uid_name}></span></div>
            <div class="text-dark" aria-hidden="true">|</div>
            <div><i class="fa-regular fa-clock text-primary me-1" aria-hidden="true"></i><span class="text-dark"><{$create_date}></span></div>
            <div class="ms-auto">
                <{if $status == '1'}>
                    <span class="badge bg-success text-white px-3 py-2 fs-6"><i class="fa fa-check-circle me-1" aria-hidden="true"></i><{$status_name}></span>
                <{elseif $status == '2'}>
                    <span class="badge bg-dark text-white px-3 py-2 fs-6"><i class="fa fa-hand-holding-dollar me-1" aria-hidden="true"></i><{$status_name}></span>
                <{elseif $status == '3'}>
                    <span class="badge bg-danger text-white px-3 py-2 fs-6"><i class="fa fa-ban me-1" aria-hidden="true"></i><{$status_name}></span>
                <{else}>
                    <span class="badge bg-warning text-dark border px-3 py-2 fs-6"><i class="fa fa-clock me-1" aria-hidden="true"></i><{$status_name}></span>
                <{/if}>
            </div>
        </div>

        <!-- 補助事由 -->
        <{if $title|default:false}>
            <div class="mb-4">
                <label class="info-label mb-2 d-block text-dark fw-bold"><i class="fa-solid fa-heading text-primary me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_TITLE}></label>
                <div class="p-3 bg-light rounded border text-dark fs-5 fw-medium">
                    <{$title}>
                </div>
            </div>
        <{/if}>

        <!-- 領據詳細資料表 -->
        <table class="table table-bordered table-receipt align-middle mt-3">
            <caption style="caption-side: top;" class="visually-hidden"><{$account_name}> <{$smarty.const._MD_JILLRECEIPT_MYLIST}></caption>
            <tbody>
                <tr>
                    <th scope="row" class="w-25 bg-light text-dark fw-bold"><i class="fa-solid fa-sitemap text-dark me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_UNIT}></th>
                    <td class="w-75"><span class="badge bg-light text-dark border fs-6"><{$unit}></span></td>
                </tr>
                <tr>
                    <th scope="row" class="w-25 bg-light text-dark fw-bold"><i class="fa-solid fa-dollar-sign text-dark me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_AMOUNT}></th>
                    <td class="w-75"><span class="receipt-amount fs-4">$<{$amount|number_format:0}></span></td>
                </tr>
                <tr>
                    <th scope="row" class="w-25 bg-light text-dark fw-bold"><i class="fa-regular fa-calendar-check text-dark me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_IN_DATE}></th>
                    <td class="w-75 text-dark"><{$in_date|default:'-'}></td>
                </tr>
                <tr>
                    <th scope="row" class="w-25 bg-light text-dark fw-bold"><i class="fa-solid fa-hashtag text-dark me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_TAX_ID}></th>
                    <td class="w-75 font-monospace text-dark"><{$tax_id|default:'-'}></td>
                </tr>
                <tr>
                    <th scope="row" class="w-25 bg-light text-dark fw-bold"><i class="fa-regular fa-note-sticky text-dark me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_NOTE}></th>
                    <td class="w-75 text-dark"><{$note|default:'-'}></td>
                </tr>
            </tbody>
        </table>
    </div>
</div>
