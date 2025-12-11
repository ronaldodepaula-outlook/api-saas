<?php

namespace App\Providers;

use Illuminate\Auth\Events\Registered;
use Illuminate\Auth\Listeners\SendEmailVerificationNotification;
// Use fully-qualified event class names in the listener map to avoid static analysis issues
use App\Listeners\LogMessageSent;
use App\Listeners\LogMessageFailed;
use Illuminate\Foundation\Support\Providers\EventServiceProvider as ServiceProvider;
use Illuminate\Support\Facades\Event;

class EventServiceProvider extends ServiceProvider
{
    /**
     * The event to listener mappings for the application.
     *
     * @var array<class-string, array<int, class-string>>
     */
    protected $listen = [
        Registered::class => [
            SendEmailVerificationNotification::class,
        ],
        '\\Illuminate\\Mail\\Events\\MessageSent' => [
            'App\\Listeners\\LogMessageSent',
        ],
        '\\Illuminate\\Mail\\Events\\MessageFailed' => [
            'App\\Listeners\\LogMessageFailed',
        ],
    ];

    /**
     * Register any events for your application.
     */
    public function boot(): void
    {
        //
    }

    /**
     * Determine if events and listeners should be automatically discovered.
     */
    public function shouldDiscoverEvents(): bool
    {
        return false;
    }
}
