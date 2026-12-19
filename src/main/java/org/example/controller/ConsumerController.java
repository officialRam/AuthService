//
//package org.example.controller;
//
//import io.micrometer.core.instrument.Counter;
//import io.micrometer.core.instrument.MeterRegistry;
//import org.springframework.kafka.annotation.KafkaListener;
//import org.springframework.stereotype.Service;
//
//@Service
//public class ConsumerController {
//
//    private final Counter kafkaEventsCounter;
//
//    public ConsumerController(MeterRegistry registry) {
//        kafkaEventsCounter = registry.counter(
//                "kafka_events_received"
//        );
//    }
//
//    @KafkaListener(topics = "testy")
//    public void listen(String eventData) {
//        System.out.println("Received event: " + eventData);
//        kafkaEventsCounter.increment();
//    }
//}
