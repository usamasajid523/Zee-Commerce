@extends($activeTemplate . 'layouts.frontend')
@section('content')
    @php
        $banned = getContent('banned.content', true);
    @endphp
    <div class="maintenance-page flex-column justify-content-center">
        <div class="container">
            <div class="row justify-content-center align-items-center">
                <div class="col-lg-8 text-center">
                    <div class="row justify-content-center">
                        <div class="col-xl-10">
                            <h3 class="text--danger mb-2">{{ __(@$banned->data_values->heading) }}</h3>
                        </div>
                        <div class="col-sm-6 col-8 col-lg-12">
                            <img src="{{ frontendImage('banned', @$banned->data_values->image, '360x370') }}" alt="@lang('image')" class="img-fluid mx-auto mb-5">
                        </div>
                    </div>
                    <p class="text-center mx-auto mb-4">{{ __($user->ban_reason) }} </p>
                    <a href="{{ route('user.logout') }}" class="btn btn--base"> @lang('Logout') </a>
                </div>
            </div>
        </div>
    </div>
@endsection

@push('style')
    <style>
        .maintenance-page {
            display: grid;
            place-content: center;
            width: 100vw;
            height: 100vh;
        }

        .maintenance-icon {
            width: 60px;
            height: 60px;
            display: grid;
            place-items: center;
            aspect-ratio: 1;
            border-radius: 50%;
            background: #fff;
            font-size: 26px;
            color: #e73d3e;
        }
    </style>
@endpush
