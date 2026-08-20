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

    <table data-toggle="table" data-pagination="true" data-search="true" data-mobile-responsive="true" class="table table-sm table-striped table-hover">
        <thead>
            <tr>
            <!--補助單位-->
            <th data-field="unit" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT}></th>
            <!--單位代碼-->
            <th data-field="unit_code" data-sortable="true" class="nowrap c"><{$smarty.const._MD_JILLRECEIPTJILL_UNIT_UNIT_CODE}></th>
                <{if $smarty.session.jill_receipt_adm|default:false}>
                    <th><{$smarty.const._TAD_FUNCTION}></th>
                <{/if}>
            </tr>
        </thead>
        <{foreach from=$all_jill_unit key=k item=data name=all_jill_unit}>
            <tr>
            <!--補助單位-->
            <td><a href="<{$xoops_url}>/modules/jill_receipt/set.php?usn=<{$data.usn}>"><{$data.unit}></a></td>

            <!--單位代碼-->
            <td><{$data.unit_code}></td>

                <{if $smarty.session.jill_receipt_adm|default:false}>
                    <td>
                        <a href="javascript:jill_unit_destroy_func(<{$data.usn}>);" class="btn btn-sm btn-danger" title="<{$smarty.const._TAD_DEL}>"><i class="fa fa-trash"></i></a>
                        <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_edit&usn=<{$data.usn}>" class="btn btn-sm btn-warning" title="<{$smarty.const._TAD_EDIT}>"><i class="fa fa-pencil"></i></a>
                        <i class="fa fa-sort" aria-hidden="true" title="$tad_sortable"></i>
                    </td>
                <{/if}>
            </tr>
        <{/foreach}>
    </table>

    <{if $smarty.session.jill_receipt_adm|default:false}>
        <div class="text-end my-3">
            <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_create" class="btn btn-info">
                <i class="fa fa-plus"></i> <{$smarty.const._TAD_ADD}>
            </a>
        </div>
    <{/if}>

    <div class="bar"><{$bar|default:''}></div>
<{else}>
    <div class="alert alert-warning text-center">
        <{if $smarty.session.jill_receipt_adm|default:false}>
            <a href="<{$xoops_url}>/modules/jill_receipt/set.php?op=jill_unit_create" class="btn btn-info">
                <i class="fa fa-plus"></i> <{$smarty.const._TAD_ADD}>
            </a>
        <{else}>
            <h3><{$smarty.const._TAD_EMPTY}></h3>
        <{/if}>
    </div>
<{/if}>
