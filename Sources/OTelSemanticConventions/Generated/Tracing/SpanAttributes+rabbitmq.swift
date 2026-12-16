//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift OTel open source project
//
// Copyright (c) 2025 the Swift OTel project authors
// Licensed under Apache License v2.0
//
// See LICENSE.txt for license information
//
// SPDX-License-Identifier: Apache-2.0
//
//===----------------------------------------------------------------------===//

// DO NOT EDIT. This file is generated automatically. See README for details.

#if Tracing

import Tracing

extension SpanAttributes {
    #if Experimental
    /// `rabbitmq` namespace
    public var rabbitmq: RabbitmqAttributes {
        get {
            .init(attributes: self)
        }
        set {
            self = newValue.attributes
        }
    }

    @dynamicMemberLookup
    public struct RabbitmqAttributes: SpanAttributeNamespace {
        public var attributes: Tracing.SpanAttributes

        public init(attributes: Tracing.SpanAttributes) {
            self.attributes = attributes
        }

        public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
            public init() {}
        }

        /// `rabbitmq.cluster` namespace
        public var cluster: ClusterAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct ClusterAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `rabbitmq.cluster.name` **UNSTABLE**: The RabbitMQ cluster name, obtained from the broker metadata exposed through the RabbitMQ client API.
                ///
                /// - Stability: development
                /// - Type: string
                /// - Example: `my-rabbitmq-cluster`
                ///
                /// RabbitMQ derives the default [cluster name](https://www.rabbitmq.com/docs/configure#cluster-name) from the first node in the cluster.
                public var name: SpanAttributeKey<String> { .init(name: OTelAttribute.rabbitmq.cluster.name) }
            }
        }

        /// `rabbitmq.destination` namespace
        public var destination: DestinationAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct DestinationAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `rabbitmq.destination.routing_key` **UNSTABLE**: RabbitMQ message routing key.
                ///
                /// - Stability: development
                /// - Type: string
                /// - Example: `myKey`
                public var routingKey: SpanAttributeKey<String> {
                    .init(name: OTelAttribute.rabbitmq.destination.routingKey)
                }
            }
        }

        /// `rabbitmq.message` namespace
        public var message: MessageAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct MessageAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `rabbitmq.message.delivery_tag` **UNSTABLE**: RabbitMQ message delivery tag
                ///
                /// - Stability: development
                /// - Type: int
                /// - Example: `123`
                public var deliveryTag: SpanAttributeKey<Int> {
                    .init(name: OTelAttribute.rabbitmq.message.deliveryTag)
                }
            }
        }

        /// `rabbitmq.vhost` namespace
        public var vhost: VhostAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct VhostAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `rabbitmq.vhost.name` **UNSTABLE**: The name of the RabbitMQ virtual host that the messaging operation is scoped to.
                ///
                /// - Stability: development
                /// - Type: string
                /// - Examples:
                ///     - `/`
                ///     - `my-vhost`
                ///
                /// RabbitMQ [virtual hosts](https://www.rabbitmq.com/docs/vhosts) provide logical grouping and separation of resources (exchanges, queues, bindings) within a single broker or cluster.
                public var name: SpanAttributeKey<String> { .init(name: OTelAttribute.rabbitmq.vhost.name) }
            }
        }
    }
    #endif
}

#endif
