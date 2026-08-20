<h3 class="my text-center"><{$smarty.const._MD_JILLRECEIPT_CHECK}></h3>

<!--依狀態切換清單-->
<ul class="nav nav-tabs my-3">
    <{foreach from=$statusArr key=code item=status_name}>
        <li class="nav-item">
            <a class="nav-link <{if $now_status == $code}>active<{/if}>" href="<{$xoops_url}>/modules/jill_receipt/index.php?op=jill_receipt_check&status=<{$code}>"><{$status_name}></a>
        </li>
    <{/foreach}>
</ul>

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

                <!--以下四欄由審核人就地編輯，id 格式為「欄位:流水號」-->
                <td class="jq_in_date" id="in_date:<{$data.rsn}>"><{$data.in_date}></td>
                <td class="jq_tax_id" id="tax_id:<{$data.rsn}>"><{$data.tax_id}></td>
                <td class="jq_status" id="status:<{$data.rsn}>"><{$data.status_name}></td>
                <td class="jq_note" id="note:<{$data.rsn}>"><{$data.note}></td>
            </tr>
        <{/foreach}>
    </table>
<{else}>
    <div class="alert alert-warning text-center">
        <h3><{$smarty.const._TAD_EMPTY}></h3>
    </div>
<{/if}>
