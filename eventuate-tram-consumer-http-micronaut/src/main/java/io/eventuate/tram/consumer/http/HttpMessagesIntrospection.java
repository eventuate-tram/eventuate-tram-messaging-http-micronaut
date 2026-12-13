package io.eventuate.tram.consumer.http;

import io.eventuate.tram.consumer.http.common.HttpMessage;
import io.eventuate.tram.consumer.http.common.SubscribeRequest;
import io.micronaut.core.annotation.Introspected;

// Micronaut serializes and deserializes JSON through introspections. HttpMessage and SubscribeRequest are in
// eventuate-tram-messaging-http, which doesn't depend on Micronaut.
@Introspected(classes = {HttpMessage.class, SubscribeRequest.class})
public class HttpMessagesIntrospection {
}
