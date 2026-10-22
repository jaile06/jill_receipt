<{if $all_jill_unit|default:false}>
    <{if $smarty.session.jill_receipt_adm|default:false}>
        <script type="text/javascript">
            $(document).ready(function(){
                $("#jill_unit_sort").sortable({ opacity: 0.6, cursor: "move", update: function() {
                    var order = $(this).sortable("serialize");
                    $.post("<{$xoops_url}>/modules/jill_receipt/admin/jill_unit_save_sort.php", order + "&op=update_jill_unit_sort", function(msg){
                        $("#jill_unit_save_msg").html(msg);
                    });
                }
                });
            });
        </script>
    <{/if}>

    <div id="jill_unit_save_msg"></div>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 class="my-0 text-dark fw-bold fs-5">
            <i class="fa-solid fa-sitemap text-primary me-2" aria-hidden="true"></i><{$smarty.const._MD_JILLRECEIPT_UNIT_SET}>
        </h4>
        <{if $smarty.session.jill_receipt_adm|default:false}>
            <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_create" class="btn btn-primary btn-sm shadow-sm">
                <i class="fa fa-plus me-1" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}>
            </a>
        <{/if}>
    </div>

    <div class="receipt-card p-3 mb-4">
        <table data-toggle="table" data-pagination="true" data-search="true" data-mobile-responsive="true" class="table table-sm table-receipt table-hover align-middle mb-0">
            <caption style="caption-side: top;" class="visually-hidden"><{$smarty.const._MD_JILLRECEIPT_UNIT_SET}></caption>
            <thead>
                <tr>
                    <!--補助單位-->
                    <th scope="col" data-field="unit" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT}></th>
                    <!--單位代碼-->
                    <th scope="col" data-field="unit_code" data-sortable="true" class="nowrap c text-center"><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT_CODE}></th>
                    <{if $smarty.session.jill_receipt_adm|default:false}>
                        <th scope="col" class="nowrap c text-center" style="width: 140px;"><{$smarty.const._TAD_FUNCTION}></th>
                    <{/if}>
                </tr>
            </thead>
            <tbody id="jill_unit_sort">
                <{foreach from=$all_jill_unit key=k item=data name=all_jill_unit}>
                    <tr id="tr_<{$data.usn}>">
                        <!--補助單位-->
                        <td><a href="<{$xoops_url}>/modules/jill_receipt/set.php?usn=<{$data.usn}>" class="fw-semibold text-primary text-decoration-none"><{$data.unit}></a></td>

                        <!--單位代碼-->
                        <td class="text-center font-monospace text-dark"><{$data.unit_code}></td>

                        <{if $smarty.session.jill_receipt_adm|default:false}>
                            <td class="text-center nowrap">
                                <div class="btn-group btn-group-sm" role="group">
                                    <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_edit&usn=<{$data.usn}>" class="btn btn-outline-dark" aria-label="<{$smarty.const._TAD_EDIT}>"><i class="fa fa-pencil" aria-hidden="true"></i></a>
                                    <a href="javascript:jill_unit_destroy_func(<{$data.usn}>);" class="btn btn-outline-danger" aria-label="<{$smarty.const._TAD_DEL}>"><i class="fa fa-trash" aria-hidden="true"></i></a>
                                    <button type="button" class="btn btn-outline-dark" style="cursor: move;" aria-label="<{$smarty.const._TAD_DRAG_SORT|default:'拖曳排序'}>"><i class="fa fa-sort" aria-hidden="true"></i></button>
                                </div>
                            </td>
                        <{/if}>
                    </tr>
                <{/foreach}>
            </tbody>
        </table>
    </div>

    <div class="bar"><{$bar|default:''}></div>
<{else}>
    <div class="receipt-card p-5 text-center my-4">
        <i class="fa-regular fa-folder-open fa-3x text-aaa-muted mb-3" aria-hidden="true"></i>
        <{if $smarty.session.jill_receipt_adm|default:false}>
            <p class="fs-5 text-dark my-2"><{$smarty.const._TAD_EMPTY}></p>
            <div class="my-3">
                <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_create" class="btn btn-primary shadow-sm">
                    <i class="fa fa-plus me-1" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}>
                </a>
            </div>
        <{else}>
            <p class="fs-5 text-dark my-0"><{$smarty.const._TAD_EMPTY}></p>
        <{/if}>
    </div>
<{/if}>
