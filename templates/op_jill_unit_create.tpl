

<!--套用formValidator驗證機制-->
<form action="<{$smarty.server.PHP_SELF}>" method="post" id="myForm" enctype="multipart/form-data">
    <div class="row">

        <!--補助單位-->
        <div class="col-md-12">
            <div class="form-floating mb-3">
                <input type="text" name="unit" id="unit" class="form-control validate[required]" value="<{$unit}>" placeholder="<{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT}>">
                <label for="unit"><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT}></label>
            </div>
        </div>

        <!--單位代碼-->
        <div class="col-md-12">
            <div class="form-floating mb-3">
                <input type="text" name="unit_code" id="unit_code" class="form-control validate[required, minSize[1], maxSize[255]]" value="<{$unit_code}>" placeholder="<{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT_CODE}>">
                <label for="unit_code"><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT_CODE}></label>
            </div>
        </div>

        <!--排序-->
        <div class="col-md-6">
            <div class="form-floating mb-3">
                <input type="text" name="sort" id="sort" class="form-control " value="<{$sort}>" placeholder="<{$smarty.const._MD_JILLRECEIPTJILL_UNIT_SORT}>">
                <label for="sort"><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_SORT}></label>
            </div>
        </div>
    </div>

    <div class="bar text-center">
        
        <!--補助單位編號-->
        <input type='hidden' name="usn" value="<{$usn}>">
        <{$token_form|default:''}>
        <input type="hidden" name="op" value="<{$next_op|default:''}>">
        <input type="hidden" name="usn" value="<{$usn}>">
    
        <button type="submit" class="btn btn-primary"><i class="fa fa-floppy-disk" aria-hidden="true"></i> <{$smarty.const._TAD_SAVE}></button>
    </div>
</form>
