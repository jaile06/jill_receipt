<!--設定管理：模組設定與補助單位合併在同一頁-->
<div class="mb-4">
    <h3 class="my-0 text-dark fw-bold mb-3">
        <i class="fa-solid fa-sliders text-primary me-2" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_SET}>
    </h3>

    <ul class="nav nav-pills my-3 gap-2" id="set_tab" role="tablist">
        <li class="nav-item" role="presentation">
            <button class="nav-link rounded-pill px-4 py-2 active" id="tab_config" data-bs-toggle="tab" data-toggle="tab" data-bs-target="#pane_config" href="#pane_config" type="button" role="tab" aria-controls="pane_config" aria-selected="true">
                <i class="fa-solid fa-gear me-1" aria-hidden="true"></i> <{$smarty.const._MD_JILLRECEIPT_CONFIG}>
            </button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link rounded-pill px-4 py-2" id="tab_unit" data-bs-toggle="tab" data-toggle="tab" data-bs-target="#pane_unit" href="#pane_unit" type="button" role="tab" aria-controls="pane_unit" aria-selected="false">
                <i class="fa-solid fa-sitemap me-1" aria-hidden="true"></i> <{$smarty.const._MD_JILLRECEIPT_UNIT_SET}>
            </button>
        </li>
    </ul>
</div>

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
