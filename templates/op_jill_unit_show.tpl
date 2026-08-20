<div class="receipt-card max-w-800 mx-auto overflow-hidden mb-4">
    <div class="receipt-header d-flex justify-content-between align-items-center flex-wrap gap-2">
        <h3 class="my-0 text-dark fw-bold">
            <i class="fa-solid fa-sitemap text-primary me-2" aria-hidden="true"></i><{$unit}>
        </h3>
        <div class="d-flex align-items-center gap-2">
            <a href="<{$smarty.server.PHP_SELF}>#pane_unit" class="btn btn-sm btn-outline-secondary" aria-label="<{$smarty.const._TAD_BACK_PAGE}>">
                <i class="fa-solid fa-arrow-left me-1" aria-hidden="true"></i> <{$smarty.const._TAD_BACK_PAGE}>
            </a>
            <{if $smarty.session.jill_receipt_adm|default:false}>
                <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_edit&usn=<{$usn}>" class="btn btn-sm btn-outline-warning text-dark" aria-label="<{$smarty.const._TAD_EDIT}>">
                    <i class="fa fa-pencil me-1" aria-hidden="true"></i> <{$smarty.const._TAD_EDIT}>
                </a>
                <a href="javascript:jill_unit_destroy_func(<{$usn}>);" class="btn btn-sm btn-outline-danger" aria-label="<{$smarty.const._TAD_DEL}>">
                    <i class="fa fa-trash me-1" aria-hidden="true"></i> <{$smarty.const._TAD_DEL}>
                </a>
                <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_create" class="btn btn-sm btn-primary shadow-sm" aria-label="<{$smarty.const._TAD_ADD}>">
                    <i class="fa fa-plus me-1" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}>
                </a>
            <{/if}>
        </div>
    </div>

    <div class="p-4">
        <table class="table table-bordered table-receipt align-middle mt-2">
            <caption style="caption-side: top;" class="visually-hidden"><{$unit}> <{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT}></caption>
            <tbody>
                <tr>
                    <th scope="row" class="w-25 bg-light text-dark fw-semibold"><i class="fa-solid fa-barcode text-muted me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT_CODE}></th>
                    <td class="w-75 font-monospace fs-5"><{$unit_code}></td>
                </tr>
            </tbody>
        </table>
    </div>
</div>
