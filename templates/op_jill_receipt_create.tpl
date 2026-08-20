<!--套用formValidator驗證機制-->
<form action="<{$smarty.server.PHP_SELF}>" method="post" id="myForm" enctype="multipart/form-data">
    <div class="row">

        <!--入款帳戶-->
        <div class="col-md-6">
            <div class="form-floating mb-3">
                <select name="account" id="account" class="form-select validate[required]">
                    <option value=""><{$smarty.const._MD_JILLRECEIPT_ACCOUNTOPT}></option>
                    <{foreach from=$accountArr key=code item=account_name}>
                        <option value="<{$code}>" <{if $account == $code}>selected<{/if}>><{$account_name}></option>
                    <{/foreach}>
                </select>
                <label for="account"><{$smarty.const._MD_JILLRECEIPT_ACCOUNT}></label>
            </div>
        </div>

        <!--補助單位-->
        <div class="col-md-6">
            <div class="form-floating mb-3">
                <select name="usn" id="usn" class="form-select validate[required]">
                    <option value=""><{$smarty.const._MD_JILLRECEIPT_UNITOPT}></option>
                    <{foreach from=$all_jill_unit item=unit_data}>
                        <option value="<{$unit_data.usn}>" <{if $usn == $unit_data.usn}>selected<{/if}>><{$unit_data.unit}></option>
                    <{/foreach}>
                </select>
                <label for="usn"><{$smarty.const._MD_JILLRECEIPT_UNIT}></label>
            </div>
        </div>

        <!--補助事由-->
        <div class="col-md-12">
            <div class="form-floating mb-3">
                <textarea name="title" rows="8" id="title" class="form-control validate[required]" placeholder="<{$smarty.const._MD_JILLRECEIPT_TITLE}>"><{$title}></textarea>
                <label for="title"><{$smarty.const._MD_JILLRECEIPT_TITLE}></label>
            </div>
        </div>

        <!--金額-->
        <div class="col-md-12">
            <div class="form-floating mb-3">
                <input type="number" name="amount" id="amount" class="form-control validate[required, custom[integer]]" value="<{$amount}>" placeholder="<{$smarty.const._MD_JILLRECEIPT_AMOUNT}>">
                <label for="amount"><{$smarty.const._MD_JILLRECEIPT_AMOUNT}></label>
            </div>
        </div>
    </div>

    <!--收入日期、統一編號、是否製單、備註屬審核欄位，由審核人在審核清單填寫-->

    <div class="bar text-center my-3">
        <!--申請人員-->
        <input type="hidden" name="uid" value="<{$uid}>">
        <{$token_form|default:''}>
        <input type="hidden" name="op" value="<{$next_op|default:''}>">
        <input type="hidden" name="rsn" value="<{$rsn}>">

        <button type="submit" class="btn btn-primary"><i class="fa fa-floppy-disk" aria-hidden="true"></i> <{$smarty.const._TAD_SAVE}></button>
    </div>
</form>
