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

extension OTelAttribute {
    #if Experimental
    /// `rabbitmq` namespace
    public enum rabbitmq {
        /// `rabbitmq.cluster` namespace
        public enum cluster {
            /// `rabbitmq.cluster.name` **UNSTABLE**: The RabbitMQ cluster name, obtained from the broker metadata exposed through the RabbitMQ client API.
            ///
            /// - Stability: development
            /// - Type: string
            /// - Example: `my-rabbitmq-cluster`
            ///
            /// RabbitMQ derives the default [cluster name](https://www.rabbitmq.com/docs/configure#cluster-name) from the first node in the cluster.
            public static let name = "rabbitmq.cluster.name"
        }

        /// `rabbitmq.destination` namespace
        public enum destination {
            /// `rabbitmq.destination.routing_key` **UNSTABLE**: RabbitMQ message routing key.
            ///
            /// - Stability: development
            /// - Type: string
            /// - Example: `myKey`
            public static let routingKey = "rabbitmq.destination.routing_key"
        }

        /// `rabbitmq.message` namespace
        public enum message {
            /// `rabbitmq.message.delivery_tag` **UNSTABLE**: RabbitMQ message delivery tag
            ///
            /// - Stability: development
            /// - Type: int
            /// - Example: `123`
            public static let deliveryTag = "rabbitmq.message.delivery_tag"
        }

        /// `rabbitmq.vhost` namespace
        public enum vhost {
            /// `rabbitmq.vhost.name` **UNSTABLE**: The name of the RabbitMQ virtual host that the messaging operation is scoped to.
            ///
            /// - Stability: development
            /// - Type: string
            /// - Examples:
            ///     - `/`
            ///     - `my-vhost`
            ///
            /// RabbitMQ [virtual hosts](https://www.rabbitmq.com/docs/vhosts) provide logical grouping and separation of resources (exchanges, queues, bindings) within a single broker or cluster.
            public static let name = "rabbitmq.vhost.name"
        }
    }
    #endif
}
