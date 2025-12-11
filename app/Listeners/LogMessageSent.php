<?php

namespace App\Listeners;

use Illuminate\Mail\Events\MessageSent;
use Illuminate\Support\Facades\Log;

class LogMessageSent
{
    /**
     * Handle the event.
     */
    public function handle(MessageSent $event): void
    {
        try {
            $to = [];
            $cc = [];
            $bcc = [];

            if (isset($event->message)) {
                // getTo/getCc/getBcc return arrays of Address objects in newer Symfony versions
                try {
                    foreach ($event->message->getTo() ?? [] as $addr) {
                        $to[] = (string) $addr;
                    }
                } catch (\Throwable $e) {
                    // ignore
                }

                try {
                    foreach ($event->message->getCc() ?? [] as $addr) {
                        $cc[] = (string) $addr;
                    }
                } catch (\Throwable $e) {
                    // ignore
                }

                try {
                    foreach ($event->message->getBcc() ?? [] as $addr) {
                        $bcc[] = (string) $addr;
                    }
                } catch (\Throwable $e) {
                    // ignore
                }

                // fallback: try event data
                if (empty($to) && isset($event->data['to'])) {
                    $to = is_array($event->data['to']) ? $event->data['to'] : [$event->data['to']];
                }
            }

            // capture raw headers for deeper debugging (may be large)
            $rawHeaders = null;
            try {
                $rawHeaders = method_exists($event->message, 'toString') ? $event->message->toString() : null;
            } catch (\Throwable $e) {
                $rawHeaders = null;
            }

            Log::info('Mail sent event', [
                'to' => $to,
                'cc' => $cc,
                'bcc' => $bcc,
                'subject' => method_exists($event->message, 'getSubject') ? $event->message->getSubject() : null,
                'raw' => $rawHeaders ? substr($rawHeaders, 0, 4000) : null,
            ]);
        } catch (\Exception $e) {
            Log::error('Error logging MessageSent', ['exception' => $e->getMessage()]);
        }
    }
}
