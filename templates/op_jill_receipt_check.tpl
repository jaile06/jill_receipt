<div class="mb-4">
    <h3 class="my-0 text-dark fw-bold mb-3">
        <i class="fa-solid fa-clipboard-check text-primary me-2" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_CHECK}>
    </h3>

    <!--依狀態切換清單-->
    <ul class="nav nav-pills my-3 gap-2" role="tablist">
        <{foreach from=$statusArr key=code item=status_name}>
            <li class="nav-item" role="presentation">
                <a class="nav-link rounded-pill px-3 py-2 <{if $now_status == $code}>active shadow-sm bg-primary text-white<{else}>bg-light text-dark border<{/if}>" href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_check&status=<{$code}>" role="tab" <{if $now_status == $code}>aria-selected="true"<{else}>aria-selected="false"<{/if}>>
                    <{if $code == '1'}>
                        <span class="badge bg-success text-white me-1">&bull;</span>
                    <{elseif $code == '2'}>
                        <span class="badge bg-dark text-white me-1">&bull;</span>
                    <{elseif $code == '3'}>
                        <span class="badge bg-danger text-white me-1">&bull;</span>
                    <{else}>
                        <span class="badge bg-warning text-dark me-1">&bull;</span>
                    <{/if}>
                    <{$status_name}>
                </a>
            </li>
        <{/foreach}>
    </ul>
</div>

<{if $all_jill_receipt|default:false}>

    <!--每列一個隱藏 form，input 用 form 屬性關聯（避免 form 嵌在 tr 裡的 HTML 問題）-->
    <{foreach from=$all_jill_receipt key=k item=data name=all_jill_receipt}>
        <form id="chk_<{$data.rsn}>" method="post" action="<{$xoops_url}>/modules/jill_receipt/index.php">
            <input type="hidden" name="op" value="jill_receipt_check_update">
            <input type="hidden" name="rsn" value="<{$data.rsn}>">
            <input type="hidden" name="status_tab" value="<{$now_status}>">
            <{$token_form|default:''}>
        </form>
    <{/foreach}>

    <div class="receipt-card p-3 mb-4 table-responsive">
        <table class="table table-sm table-receipt table-hover align-middle mb-0">
            <caption style="caption-side: top;" class="visually-hidden"><{$smarty.const._MD_JILLRECEIPT_CHECK}></caption>
            <thead>
                <tr>
                    <th scope="col" data-field="create_date" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_CREATE_DATE}></th>
                    <th scope="col" data-field="account" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_ACCOUNT}></th>
                    <th scope="col" data-field="unit" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_UNIT}></th>
                    <th scope="col" data-field="title" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_TITLE}></th>
                    <th scope="col" data-field="amount" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_AMOUNT}></th>
                    <th scope="col" data-field="uid" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPT_UID}></th>
                    <th scope="col" data-field="in_date" data-sortable="true" class="nowrap c text-center" style="min-width: 130px;"><{$smarty.const._MD_JILLRECEIPT_IN_DATE}></th>
                    <th scope="col" data-field="tax_id" data-sortable="true" class="nowrap c text-center" style="min-width: 120px;"><{$smarty.const._MD_JILLRECEIPT_TAX_ID}></th>
                    <th scope="col" data-field="status" data-sortable="true" class="nowrap c text-center" style="min-width: 120px;"><{$smarty.const._MD_JILLRECEIPT_STATUS}></th>
                    <th scope="col" data-field="note" data-sortable="true" class="nowrap c text-center" style="min-width: 140px;"><{$smarty.const._MD_JILLRECEIPT_NOTE}></th>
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

                        <!--審核欄位：用 form 屬性關聯到上方的隱藏 form-->
                        <td><input type="text" name="in_date" value="<{$data.in_date}>" class="form-control form-control-sm border-secondary text-dark" placeholder="<{$smarty.const._MD_JILLRECEIPT_DATE_PLACEHOLDER}>" aria-label="<{$smarty.const._MD_JILLRECEIPT_IN_DATE}>" onClick="WdatePicker({dateFmt:'yyyy-MM-dd'})" form="chk_<{$data.rsn}>"></td>
                        <td><input type="text" name="tax_id" value="<{$data.tax_id}>" class="form-control form-control-sm border-secondary font-monospace text-dark" placeholder="<{$smarty.const._MD_JILLRECEIPT_TAX_PLACEHOLDER}>" aria-label="<{$smarty.const._MD_JILLRECEIPT_TAX_ID}>" form="chk_<{$data.rsn}>"></td>
                        <td>
                            <select name="status" class="form-select form-select-sm border-secondary text-dark fw-semibold" aria-label="<{$smarty.const._MD_JILLRECEIPT_STATUS}>" form="chk_<{$data.rsn}>">
                                <{foreach from=$statusArr key=code item=sname}>
                                    <option value="<{$code}>" <{if $data.status == $code}>selected<{/if}>><{$sname}></option>
                                <{/foreach}>
                            </select>
                        </td>
                        <td><input type="text" name="note" value="<{$data.note}>" class="form-control form-control-sm border-secondary text-dark" placeholder="<{$smarty.const._MD_JILLRECEIPT_NOTE}>" aria-label="<{$smarty.const._MD_JILLRECEIPT_NOTE}>" form="chk_<{$data.rsn}>"></td>
                        <td class="text-center nowrap">
                            <button type="submit" form="chk_<{$data.rsn}>" class="btn btn-sm btn-primary shadow-sm" aria-label="<{$smarty.const._TAD_SAVE}>">
                                <i class="fa-solid fa-floppy-disk" aria-hidden="true"></i>
                            </button>
                        </td>
                    </tr>
                <{/foreach}>
            </tbody>
        </table>
    </div>
<{else}>
    <div class="receipt-card p-5 text-center my-4">
        <i class="fa-regular fa-circle-check fa-3x text-aaa-muted mb-3" aria-hidden="true"></i>
        <p class="fs-5 text-dark my-0"><{$smarty.const._TAD_EMPTY}></p>
    </div>
<{/if}>
