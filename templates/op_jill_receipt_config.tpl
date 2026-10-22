<form action="<{$smarty.server.SCRIPT_NAME}>" method="post" id="myForm">
    <div class="receipt-card max-w-800 overflow-hidden mb-4">
        <div class="receipt-header">
            <h4 class="my-0 text-dark fw-bold fs-5">
                <i class="fa-solid fa-gear text-primary me-2" aria-hidden="true"></i> <{$smarty.const._MD_JILLRECEIPT_CONFIG}>
            </h4>
        </div>
        <div class="p-4">

            <!--入款帳戶-->
            <div class="mb-4">
                <label class="form-label fw-bold text-dark" for="account_set">
                    <i class="fa-solid fa-building-columns text-primary me-1" aria-hidden="true"></i><{$smarty.const._MI_JILLRECEIPT_ACCOUNT_SET}>
                </label>
                <!--placeholder 不可放預設值：validationEngine 的 required 會把「值 == placeholder」當成空白-->
                <textarea name="account_set" id="account_set" rows="3" class="form-control validate[required] border-secondary text-dark" placeholder="<{$smarty.const._MI_JILLRECEIPT_ACCOUNT_SET}>"><{$account_set|escape:'htmlall':'UTF-8'}></textarea>
                <div class="form-text mt-1 text-aaa-muted"><i class="fa-regular fa-circle-question me-1" aria-hidden="true"></i><{$smarty.const._MI_JILLRECEIPT_ACCOUNT_SET_DESC}></div>
            </div>

            <hr class="my-4 text-dark">

            <!--填報群組-->
            <fieldset class="mb-4">
                <legend class="form-label fw-bold d-block text-dark fs-6">
                    <i class="fa-solid fa-users text-primary me-1" aria-hidden="true"></i><{$smarty.const._MI_JILLRECEIPT_RECEIPT_GROUP}>
                </legend>
                <div class="d-flex flex-wrap gap-3 mt-2 p-3 bg-light rounded border border-secondary-subtle">
                    <{foreach from=$groupArr key=gid item=group_name}>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" name="receipt_group[]" value="<{$gid}>" id="receipt_group_<{$gid}>" <{if $receipt_group[$gid]|default:false}>checked<{/if}>>
                            <label class="form-check-label user-select-none text-dark fw-medium" for="receipt_group_<{$gid}>"><{$group_name}></label>
                        </div>
                    <{/foreach}>
                </div>
                <div class="form-text mt-1 text-aaa-muted"><i class="fa-regular fa-circle-question me-1" aria-hidden="true"></i><{$smarty.const._MI_JILLRECEIPT_RECEIPT_GROUP_DESC}></div>
            </fieldset>

            <hr class="my-4 text-dark">

            <!--審核人 Email-->
            <div class="mb-4">
                <label class="form-label fw-bold text-dark" for="receipt_manager">
                    <i class="fa-solid fa-envelope-circle-check text-primary me-1" aria-hidden="true"></i><{$smarty.const._MI_JILLRECEIPT_RECEIPT_MANAGER}>
                </label>
                <input type="text" name="receipt_manager" id="receipt_manager" class="form-control border-secondary text-dark" value="<{$receipt_manager|escape:'htmlall':'UTF-8'}>" placeholder="<{$smarty.const._MI_JILLRECEIPT_RECEIPT_MANAGER}>">
                <div class="form-text mt-1 text-aaa-muted"><i class="fa-regular fa-circle-question me-1" aria-hidden="true"></i><{$smarty.const._MI_JILLRECEIPT_RECEIPT_MANAGER_DESC}></div>
            </div>

            <!--送出-->
            <div class="text-center mt-4 pt-2">
                <{$token_form|default:''}>
                <input type="hidden" name="op" value="save_config">
                <button type="submit" class="btn btn-primary px-4 shadow-sm">
                    <i class="fa-solid fa-floppy-disk me-1" aria-hidden="true"></i> <{$smarty.const._TAD_SAVE}>
                </button>
            </div>
        </div>
    </div>
</form>

<script>
// 送出前清洗：去掉句尾分隔符與多餘空白，避免存進一堆空項目
document.getElementById('myForm').addEventListener('submit', function(){
    ['account_set', 'receipt_manager'].forEach(function(id){
        var el = document.getElementById(id);
        if (!el) { return; }
        el.value = el.value.replace(/[;,\s]+$/, '')
            .split(';')
            .map(function(s){ return s.trim(); })
            .filter(function(s){ return s !== ''; })
            .join(';');
    });
});
</script>
