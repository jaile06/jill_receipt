<div class="card">
    <ul class="list-group list-group-flush">
        <{foreach from=$block.content item=data}>
            <li class="list-group-item d-flex justify-content-between align-items-center">
                <a href="<{$xoops_url}>/modules/jill_receipt/index.php?rsn=<{$data.rsn}>" class="text-decoration-none text-dark"><{$data.title}></a>
                <span class="badge bg-secondary rounded-pill text-white"><{$data.uid_name}></span>
            </li>
        <{/foreach}>
    </ul>
</div>
