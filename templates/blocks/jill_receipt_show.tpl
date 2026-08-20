<div class="card">
    <ul class="list-group list-group-flush">
        <{foreach from=$block.content item=data}>
            <li class="list-group-item">
                <a href="<{$xoops_url}>/modules/jill_receipt/index.php?rsn=<{$data.rsn}>"><{$data.title}></a>
                <small class="text-muted"><{$data.uid_name}></small>
            </li>
        <{/foreach}>
    </ul>
</div>
