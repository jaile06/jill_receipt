<div class="receipt-card max-w-800 mx-auto overflow-hidden mb-4">
    <div class="receipt-header">
        <h3 class="my-0 text-dark fw-bold">
            <i class="fa-solid fa-pen-to-square text-primary me-2" aria-hidden="true"></i>
            <{if $rsn|default:false}><{$smarty.const._TAD_EDIT}><{else}><{$smarty.const._TAD_ADD}><{/if}> <{$smarty.const._MD_JILLRECEIPT_INDEX}>
        </h3>
    </div>

    <div class="p-4">
        <!--套用formValidator驗證機制-->
        <form action="<{$smarty.server.SCRIPT_NAME}>" method="post" id="myForm" enctype="multipart/form-data">
            <div class="row g-3">

                <!--入款帳戶-->
                <div class="col-md-6">
                    <div class="form-floating">
                        <select name="account" id="account" class="form-select validate[required]">
                            <option value=""><{$smarty.const._MD_JILLRECEIPT_ACCOUNTOPT}></option>
                            <{foreach from=$accountArr key=code item=account_name}>
                                <option value="<{$code}>" <{if $account == $code}>selected<{/if}>><{$account_name}></option>
                            <{/foreach}>
                        </select>
                        <label for="account"><i class="fa-solid fa-building-columns text-muted me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_ACCOUNT}></label>
                    </div>
                </div>

                <!--補助單位-->
                <div class="col-md-6">
                    <div class="form-floating">
                        <select name="usn" id="usn" class="form-select validate[required]">
                            <option value=""><{$smarty.const._MD_JILLRECEIPT_UNITOPT}></option>
                            <{foreach from=$all_jill_unit item=unit_data}>
                                <option value="<{$unit_data.usn}>" <{if $usn == $unit_data.usn}>selected<{/if}>><{$unit_data.unit}></option>
                            <{/foreach}>
                        </select>
                        <label for="usn"><i class="fa-solid fa-sitemap text-muted me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_UNIT}></label>
                    </div>
                </div>

                <!--補助事由-->
                <div class="col-md-12">
                    <div class="form-floating">
                        <textarea name="title" rows="8" id="title" style="height: 120px;" class="form-control validate[required]" placeholder="<{$smarty.const._MD_JILLRECEIPT_TITLE}>"><{$title}></textarea>
                        <label for="title"><i class="fa-solid fa-heading text-muted me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_TITLE}></label>
                    </div>
                </div>

                <!--金額-->
                <div class="col-md-12">
                    <div class="form-floating">
                        <input type="number" name="amount" id="amount" class="form-control validate[required, custom[integer]]" value="<{$amount}>" placeholder="<{$smarty.const._MD_JILLRECEIPT_AMOUNT}>">
                        <label for="amount"><i class="fa-solid fa-dollar-sign text-muted me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_AMOUNT}></label>
                    </div>
                </div>
            </div>

            <div class="text-center mt-4">
                <!--申請人員-->
                <input type="hidden" name="uid" value="<{$uid}>">
                <{$token_form|default:''}>
                <input type="hidden" name="op" value="<{$next_op|default:''}>">
                <input type="hidden" name="rsn" value="<{$rsn}>">

                <a href="<{$smarty.server.SCRIPT_NAME}>" class="btn btn-outline-secondary me-2">
                    <i class="fa-solid fa-arrow-left me-1" aria-hidden="true"></i> <{$smarty.const._TAD_BACK_PAGE}>
                </a>
                <button type="submit" class="btn btn-primary px-4 shadow-sm">
                    <i class="fa-solid fa-floppy-disk me-1" aria-hidden="true"></i> <{$smarty.const._TAD_SAVE}>
                </button>
            </div>
        </form>
    </div>
</div>
