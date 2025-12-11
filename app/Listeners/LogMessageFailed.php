<?php

namespace App\Listeners;

use Illuminate\Support\Facades\Log;

class LogMessageFailed
{
    /**
     * Handle the event.
     */
    public function handle($event): void
    {
        try {
            $to = $event->data['to'] ?? null;
                $to = $event->data['to'] ?? null;
                $exception = $event->data['exception'] ?? null;

                // try to extract more from event->message
                $toList = [];
                if (isset($event->message)) {
                    try {
                        foreach ($event->message->getTo() ?? [] as $addr) {
                            $toList[] = (string) $addr;
                        }
                    } catch (\Throwable $e) {
                        // ignore
                    }
                }

                $raw = null;
                try {
                    $raw = method_exists($event->message, 'toString') ? $event->message->toString() : null;
                } catch (\Throwable $e) {
                    $raw = null;
                }

                Log::error('Mail failed', [
                    'to' => $to ?? $toList,
                    'exception' => $exception ? (string) $exception : null,
                    'raw' => $raw ? substr($raw, 0, 4000) : null,
                ]);
        } catch (\Exception $e) {
            Log::error('Error logging MessageFailed', ['exception' => $e->getMessage()]);
        }
    }
}
