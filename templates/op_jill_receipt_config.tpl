<!--模組設定表單（前台版的後台偏好設定）-->
<div class="container py-1">
<form action="<{$smarty.server.PHP_SELF|escape}>" method="post" id="myForm">
    <div class="card">
        <div class="card-header fw-bold fs-5">
            <i class="fa fa-cog" aria-hidden="true"></i> <{$smarty.const._MD_JILLRECEIPT_CONFIG}>
        </div>
        <div class="card-body">

            <!--入款帳戶-->
            <div class="mb-1">
                <label class="form-label fw-bold" for="account_set"><{$smarty.const._MI_JILLRECEIPT_ACCOUNT_SET}></label>
                <!--placeholder 不可放預設值：validationEngine 的 required 會把「值 == placeholder」當成空白-->
                <textarea name="account_set" id="account_set" rows="3" class="form-control validate[required]" placeholder="<{$smarty.const._MI_JILLRECEIPT_ACCOUNT_SET}>"><{$account_set|escape:'htmlall':'UTF-8'}></textarea>
            </div>
            <div class="form-text mb-3"><{$smarty.const._MI_JILLRECEIPT_ACCOUNT_SET_DESC}></div>

            <hr>

            <!--填報群組-->
            <div class="mb-1">
                <span class="form-label fw-bold d-block"><{$smarty.const._MI_JILLRECEIPT_RECEIPT_GROUP}></span>
                <div class="d-flex flex-wrap gap-3 mt-2">
                    <{foreach from=$groupArr key=gid item=group_name}>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" name="receipt_group[]" value="<{$gid}>" id="receipt_group_<{$gid}>" <{if $receipt_group[$gid]|default:false}>checked<{/if}>>
                            <label class="form-check-label" for="receipt_group_<{$gid}>"><{$group_name}></label>
                        </div>
                    <{/foreach}>
                </div>
            </div>
            <div class="form-text mb-3"><{$smarty.const._MI_JILLRECEIPT_RECEIPT_GROUP_DESC}></div>

            <hr>

            <!--審核人 Email-->
            <div class="form-floating mb-1">
                <input type="text" name="receipt_manager" id="receipt_manager" class="form-control" value="<{$receipt_manager|escape:'htmlall':'UTF-8'}>" placeholder="<{$smarty.const._MI_JILLRECEIPT_RECEIPT_MANAGER}>">
                <label for="receipt_manager"><{$smarty.const._MI_JILLRECEIPT_RECEIPT_MANAGER}></label>
            </div>
            <div class="form-text mb-3"><{$smarty.const._MI_JILLRECEIPT_RECEIPT_MANAGER_DESC}></div>

            <!--送出-->
            <div class="bar text-center my-3">
                <{$token_form|default:''}>
                <input type="hidden" name="op" value="save_config">
                <button type="submit" class="btn btn-primary"><i class="fa fa-floppy-disk" aria-hidden="true"></i> <{$smarty.const._TAD_SAVE}></button>
            </div>
        </div>
    </div>
</form>
</div>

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
