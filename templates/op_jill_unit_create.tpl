<div class="receipt-card max-w-800 mx-auto overflow-hidden mb-4">
    <div class="receipt-header">
        <h3 class="my-0 text-dark fw-bold">
            <i class="fa-solid fa-sitemap text-primary me-2" aria-hidden="true"></i>
            <{if $usn|default:false}><{$smarty.const._TAD_EDIT}><{else}><{$smarty.const._TAD_ADD}><{/if}> <{$smarty.const._MD_JILLRECEIPT_UNIT_SET}>
        </h3>
    </div>

    <div class="p-4">
        <!--套用formValidator驗證機制-->
        <form action="<{$smarty.server.SCRIPT_NAME}>" method="post" id="myForm" enctype="multipart/form-data">
            <div class="row g-3">

                <!--補助單位-->
                <div class="col-md-12">
                    <div class="form-floating">
                        <input type="text" name="unit" id="unit" class="form-control validate[required]" value="<{$unit}>" placeholder="<{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT}>">
                        <label for="unit"><i class="fa-solid fa-building text-muted me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT}></label>
                    </div>
                </div>

                <!--單位代碼-->
                <div class="col-md-12">
                    <div class="form-floating">
                        <input type="text" name="unit_code" id="unit_code" class="form-control validate[required, minSize[1], maxSize[255]]" value="<{$unit_code}>" placeholder="<{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT_CODE}>">
                        <label for="unit_code"><i class="fa-solid fa-barcode text-muted me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT_CODE}></label>
                    </div>
                </div>

                <!--排序-->
                <div class="col-md-6">
                    <div class="form-floating">
                        <input type="number" name="sort" id="sort" class="form-control" value="<{$sort}>" placeholder="<{$smarty.const._MD_JILLRECEIPTJILL_UNIT_SORT}>">
                        <label for="sort"><i class="fa-solid fa-arrow-down-1-9 text-muted me-1" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_SORT}></label>
                    </div>
                </div>
            </div>

            <div class="text-center mt-4">
                <!--補助單位編號-->
                <input type="hidden" name="usn" value="<{$usn}>">
                <{$token_form|default:''}>
                <input type="hidden" name="op" value="<{$next_op|default:''}>">

                <a href="<{$smarty.server.SCRIPT_NAME}>#pane_unit" class="btn btn-outline-secondary me-2">
                    <i class="fa-solid fa-arrow-left me-1" aria-hidden="true"></i> <{$smarty.const._TAD_BACK_PAGE}>
                </a>
                <button type="submit" class="btn btn-primary px-4 shadow-sm">
                    <i class="fa-solid fa-floppy-disk me-1" aria-hidden="true"></i> <{$smarty.const._TAD_SAVE}></button>
            </div>
        </form>
    </div>
</div>
