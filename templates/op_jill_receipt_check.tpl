<h3 class="my-3 text-center"><{$smarty.const._MD_JILLRECEIPT_CHECK}></h3>

<!--依狀態切換清單-->
<ul class="nav nav-tabs my-3" role="tablist">
    <{foreach from=$statusArr key=code item=status_name}>
        <li class="nav-item" role="presentation">
            <a class="nav-link <{if $now_status == $code}>active<{/if}>" href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_check&status=<{$code}>" role="tab" <{if $now_status == $code}>aria-selected="true"<{else}>aria-selected="false"<{/if}>><{$status_name}></a>
        </li>
    <{/foreach}>
</ul>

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

    <table class="table table-sm table-striped table-hover align-middle">
        <caption style="caption-side: top;" class="visually-hidden"><{$smarty.const._MD_JILLRECEIPT_CHECK}></caption>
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

                    <!--審核欄位：用 form 屬性關聯到上方的隱藏 form-->
                    <td><input type="text" name="in_date" value="<{$data.in_date}>" class="form-control form-control-sm" placeholder="<{$smarty.const._MD_JILLRECEIPT_DATE_PLACEHOLDER}>" aria-label="<{$smarty.const._MD_JILLRECEIPT_IN_DATE}>" onClick="WdatePicker({dateFmt:'yyyy-MM-dd'})" form="chk_<{$data.rsn}>"></td>
                    <td><input type="text" name="tax_id" value="<{$data.tax_id}>" class="form-control form-control-sm" placeholder="<{$smarty.const._MD_JILLRECEIPT_TAX_PLACEHOLDER}>" aria-label="<{$smarty.const._MD_JILLRECEIPT_TAX_ID}>" form="chk_<{$data.rsn}>"></td>
                    <td>
                        <select name="status" class="form-select form-select-sm" aria-label="<{$smarty.const._MD_JILLRECEIPT_STATUS}>" form="chk_<{$data.rsn}>">
                            <{foreach from=$statusArr key=code item=sname}>
                                <option value="<{$code}>" <{if $data.status == $code}>selected<{/if}>><{$sname}></option>
                            <{/foreach}>
                        </select>
                    </td>
                    <td><input type="text" name="note" value="<{$data.note}>" class="form-control form-control-sm" aria-label="<{$smarty.const._MD_JILLRECEIPT_NOTE}>" form="chk_<{$data.rsn}>"></td>
                    <td class="text-center"><button type="submit" form="chk_<{$data.rsn}>" class="btn btn-sm btn-primary" aria-label="<{$smarty.const._TAD_SAVE}>"><i class="fa fa-save" aria-hidden="true"></i></button></td>
                </tr>
            <{/foreach}>
        </tbody>
    </table>
<{else}>
    <div class="alert alert-secondary text-center text-dark my-3">
        <p class="fs-5 fw-bold my-0"><{$smarty.const._TAD_EMPTY}></p>
    </div>
<{/if}>
