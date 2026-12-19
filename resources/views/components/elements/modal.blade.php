<form class="modal fade" id="{{ $id }}" enctype="multipart/form-data" method="POST" action="{{ $action }}" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
    aria-hidden="true">
    @method($method)
    @csrf
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel">{{ $title }}</h5>
                <button class="close" type="button" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">×</span>
                </button>
            </div>
            <div class="modal-body">{{ $slot }}</div>
            <div class="modal-footer">
                @if ($textButton == null)
                @else
                <button class="btn btn-secondary" type="button" data-dismiss="modal">Cancel</button>
                <button class="btn btn-primary" type="submit">{{ $textButton }}</button>
                @endif
            </div>
        </div>
    </div>
</form>