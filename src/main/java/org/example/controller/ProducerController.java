package org.example.controller;

import org.apache.kafka.clients.producer.KafkaProducer;
import org.apache.kafka.clients.producer.ProducerRecord;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Properties;

@RestController
@RequestMapping("/producer")
public class ProducerController {
    private static final String TOPIC_NAME = "testy";
    private final KafkaProducer<String, String> kafkaProducer;

    public ProducerController(@Value("${spring.kafka.bootstrap-servers}")
                              String bootstrapServers) {
        Properties props = new Properties();

        props.put("bootstrap.servers", bootstrapServers);
        props.put("key.serializer", "org.apache.kafka.common.serialization.StringSerializer");
        props.put("value.serializer", "org.apache.kafka.common.serialization.StringSerializer");
        this.kafkaProducer = new KafkaProducer<>(props);

    }
    @PostMapping("/event")
    public void sendEventToKafka(@RequestBody String eventData){
        ProducerRecord<String, String> record=new ProducerRecord<>(TOPIC_NAME, "userEvent", eventData);
        kafkaProducer.send(record, ((metadata, exception) -> {
            if(exception!=null){
                System.out.println("Error sending to kafka: "+exception.getMessage());
            }
            else{
                System.out.println("Message sent to Kafka, offset: " + metadata.offset());
            }
        }));
    }
    @PostMapping("/event2")
    public void sendSecondEventToKafka(@RequestBody String eventData){
        ProducerRecord<String, String> record=new ProducerRecord<>(TOPIC_NAME, "userEvent", eventData);
        kafkaProducer.send(record, ((metadata, exception) -> {
            if(exception!=null){
                System.out.println("Error sending to kafka: "+exception.getMessage());
            }
            else{
                System.out.println("Message sent to Kafka, offset: " + metadata.offset());
            }
        }));
    }

}
