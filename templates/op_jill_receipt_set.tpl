<!--設定管理：模組設定與補助單位合併在同一頁-->
<ul class="nav nav-tabs my-3" id="set_tab" role="tablist">
    <li class="nav-item" role="presentation">
        <button class="nav-link active" id="tab_config" data-bs-toggle="tab" data-toggle="tab" data-bs-target="#pane_config" href="#pane_config" type="button" role="tab" aria-controls="pane_config" aria-selected="true">
            <i class="fa fa-cog" aria-hidden="true"></i> <{$smarty.const._MD_JILLRECEIPT_CONFIG}>
        </button>
    </li>
    <li class="nav-item" role="presentation">
        <button class="nav-link" id="tab_unit" data-bs-toggle="tab" data-toggle="tab" data-bs-target="#pane_unit" href="#pane_unit" type="button" role="tab" aria-controls="pane_unit" aria-selected="false">
            <i class="fa fa-list" aria-hidden="true"></i> <{$smarty.const._MD_JILLRECEIPT_UNIT_SET}>
        </button>
    </li>
</ul>

<div class="tab-content">
    <div class="tab-pane fade show active" id="pane_config" role="tabpanel" aria-labelledby="tab_config">
        <{include file="$xoops_rootpath/modules/$xoops_dirname/templates/op_jill_receipt_config.tpl"}>
    </div>
    <div class="tab-pane fade" id="pane_unit" role="tabpanel" aria-labelledby="tab_unit">
        <{include file="$xoops_rootpath/modules/$xoops_dirname/templates/op_jill_unit_index.tpl"}>
    </div>
</div>

<script>
// 存檔或從補助單位動作回來時，直接停在對應頁籤
(function(){
    var hash = window.location.hash;
    if (hash === '#pane_unit') {
        var trigger = document.getElementById('tab_unit');
        if (trigger && window.bootstrap && bootstrap.Tab) {
            new bootstrap.Tab(trigger).show();
        } else if (trigger && window.jQuery) {
            jQuery(trigger).tab('show');
        }
    }
})();
</script>
