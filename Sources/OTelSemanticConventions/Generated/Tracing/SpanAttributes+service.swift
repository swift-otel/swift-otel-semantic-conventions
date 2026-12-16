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
    /// `service` namespace
    public var service: ServiceAttributes {
        get {
            .init(attributes: self)
        }
        set {
            self = newValue.attributes
        }
    }

    @dynamicMemberLookup
    public struct ServiceAttributes: SpanAttributeNamespace {
        public var attributes: Tracing.SpanAttributes

        public init(attributes: Tracing.SpanAttributes) {
            self.attributes = attributes
        }

        public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
            public init() {}

            /// `service.criticality`: The operational criticality of the service.
            ///
            /// - Stability: stable
            /// - Type: enum
            ///     - `critical`: Service is business-critical; downtime directly impacts revenue, user experience, or core functionality.
            ///     - `high`: Service is important but has degradation tolerance or fallback mechanisms.
            ///     - `medium`: Service provides supplementary functionality; degradation has limited user impact.
            ///     - `low`: Service is non-essential to core operations; used for background tasks or internal tools.
            /// - Examples:
            ///     - `critical`
            ///     - `high`
            ///     - `medium`
            ///     - `low`
            ///
            /// Application developers are encouraged to set `service.criticality` to express the operational importance of their services. Telemetry consumers MAY use this attribute to optimize telemetry collection or improve user experience.
            public var criticality: SpanAttributeKey<CriticalityEnum> { .init(name: OTelAttribute.service.criticality) }

            public struct CriticalityEnum: SpanAttributeConvertible, RawRepresentable, Sendable {
                public let rawValue: String
                public init(rawValue: String) {
                    self.rawValue = rawValue
                }
                /// `critical`: Service is business-critical; downtime directly impacts revenue, user experience, or core functionality.
                public static let critical = Self.init(rawValue: "critical")
                /// `high`: Service is important but has degradation tolerance or fallback mechanisms.
                public static let high = Self.init(rawValue: "high")
                /// `medium`: Service provides supplementary functionality; degradation has limited user impact.
                public static let medium = Self.init(rawValue: "medium")
                /// `low`: Service is non-essential to core operations; used for background tasks or internal tools.
                public static let low = Self.init(rawValue: "low")
                public func toSpanAttribute() -> Tracing.SpanAttribute {
                    .string(self.rawValue)
                }
            }

            /// `service.name`: Logical name of the service.
            ///
            /// - Stability: stable
            /// - Type: string
            /// - Example: `shoppingcart`
            ///
            /// MUST be the same for all instances of horizontally scaled services. If the value was not specified, SDKs MUST fallback to `unknown_service:` concatenated with the process executable name, e.g. `unknown_service:bash`. If the process executable name is not available, the value MUST be set to `unknown_service`.
            /// The process executable name is the name of the process executable, the same value as described by the [`process.executable.name`](process.md) resource attribute.
            public var name: SpanAttributeKey<String> { .init(name: OTelAttribute.service.name) }

            /// `service.namespace`: A namespace for `service.name`.
            ///
            /// - Stability: stable
            /// - Type: string
            /// - Example: `Shop`
            ///
            /// A string value having a meaning that helps to distinguish a group of services, for example the team name that owns a group of services. `service.name` is expected to be unique within the same namespace. If `service.namespace` is not specified in the Resource then `service.name` is expected to be unique for all services that have no explicit namespace defined (so the empty/unspecified namespace is simply one more valid namespace). Zero-length namespace string is assumed equal to unspecified namespace.
            public var namespace: SpanAttributeKey<String> { .init(name: OTelAttribute.service.namespace) }

            /// `service.version`: The version string of the service component. The format is not defined by these conventions.
            ///
            /// - Stability: stable
            /// - Type: string
            /// - Examples:
            ///     - `2.0.0`
            ///     - `a01dbef8a`
            public var version: SpanAttributeKey<String> { .init(name: OTelAttribute.service.version) }
        }

        /// `service.instance` namespace
        public var instance: InstanceAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct InstanceAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `service.instance.id`: The string ID of the service instance.
                ///
                /// - Stability: stable
                /// - Type: string
                /// - Example: `627cc493-f310-47de-96bd-71410b7dec09`
                ///
                /// MUST be unique for each instance of the same `service.namespace,service.name` pair (in other words
                /// `service.namespace,service.name,service.instance.id` triplet MUST be globally unique). The ID helps to
                /// distinguish instances of the same service that exist at the same time (e.g. instances of a horizontally scaled
                /// service).
                ///
                /// Implementations, such as SDKs, are recommended to generate a random Version 1 or Version 4 [RFC
                /// 4122](https://www.ietf.org/rfc/rfc4122.txt) UUID, but are free to use an inherent unique ID as the source of
                /// this value if stability is desirable. In that case, the ID SHOULD be used as source of a UUID Version 5 and
                /// SHOULD use the following UUID as the namespace: `4d63009a-8d0f-11ee-aad7-4c796ed8e320`.
                ///
                /// UUIDs are typically recommended, as only an opaque value for the purposes of identifying a service instance is
                /// needed. Similar to what can be seen in the man page for the
                /// [`/etc/machine-id`](https://www.freedesktop.org/software/systemd/man/latest/machine-id.html) file, the underlying
                /// data, such as pod name and namespace should be treated as confidential, being the user's choice to expose it
                /// or not via another resource attribute.
                ///
                /// For applications running behind an application server (like unicorn), we do not recommend using one identifier
                /// for all processes participating in the application. Instead, it's recommended each division (e.g. a worker
                /// thread in unicorn) to have its own instance.id.
                ///
                /// It's not recommended for a Collector to set `service.instance.id` if it can't unambiguously determine the
                /// service instance that is generating that telemetry. For instance, creating an UUID based on `pod.name` will
                /// likely be wrong, as the Collector might not know from which container within that pod the telemetry originated.
                /// However, Collectors can set the `service.instance.id` if they can unambiguously determine the service instance
                /// for that telemetry. This is typically the case for scraping receivers, as they know the target address and
                /// port.
                public var id: SpanAttributeKey<String> { .init(name: OTelAttribute.service.instance.id) }
            }

            #if Experimental
            /// `service.instance.cost_center` namespace
            public var costCenter: CostCenterAttributes {
                get {
                    .init(attributes: self.attributes)
                }
                set {
                    self.attributes = newValue.attributes
                }
            }

            @dynamicMemberLookup
            public struct CostCenterAttributes: SpanAttributeNamespace {
                public var attributes: Tracing.SpanAttributes

                public init(attributes: Tracing.SpanAttributes) {
                    self.attributes = attributes
                }

                public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                    public init() {}

                    /// `service.instance.cost_center.id` **UNSTABLE**: Identifier of the cost center associated with the service instance.
                    ///
                    /// - Stability: development
                    /// - Type: string
                    /// - Examples:
                    ///     - `94002`
                    ///     - `111111111111`
                    ///     - `cc-eng-402`
                    ///     - `acc-83921`
                    ///
                    /// The cost center identifier enables tracking and attribution of service resource costs to organizational units, billing accounts, or teams. It is typically a string identifier such as a billing account ID, cost allocation code, or internal accounting ID.
                    public var id: SpanAttributeKey<String> {
                        .init(name: OTelAttribute.service.instance.costCenter.id)
                    }

                    /// `service.instance.cost_center.name` **UNSTABLE**: Name of the cost center associated with the service instance.
                    ///
                    /// - Stability: development
                    /// - Type: string
                    /// - Examples:
                    ///     - `engineering-platform`
                    ///     - `marketing-campaigns`
                    ///     - `research-and-development`
                    ///
                    /// A human-readable name of the cost center, department, or organizational unit responsible for the service instance costs.
                    public var name: SpanAttributeKey<String> {
                        .init(name: OTelAttribute.service.instance.costCenter.name)
                    }
                }
            }
            #endif
        }

        #if Experimental
        /// `service.peer` namespace
        public var peer: PeerAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct PeerAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `service.peer.name` **UNSTABLE**: Logical name of the service on the other side of the connection. SHOULD be equal to the actual [`service.name`](/docs/resource/README.md#service) resource attribute of the remote service if any.
                ///
                /// - Stability: development
                /// - Type: string
                /// - Example: `shoppingcart`
                @available(
                    *,
                    deprecated,
                    message: "Use `server.service.name` on the client side or `client.service.name` on the server side."
                )
                public var name: SpanAttributeKey<String> { .init(name: OTelAttribute.service.peer.name) }

                /// `service.peer.namespace` **UNSTABLE**: Logical namespace of the service on the other side of the connection. SHOULD be equal to the actual [`service.namespace`](/docs/resource/README.md#service) resource attribute of the remote service if any.
                ///
                /// - Stability: development
                /// - Type: string
                /// - Example: `Shop`
                @available(
                    *,
                    deprecated,
                    message:
                        "Use `server.service.namespace` on the client side or `client.service.namespace` on the server side."
                )
                public var namespace: SpanAttributeKey<String> { .init(name: OTelAttribute.service.peer.namespace) }
            }
        }
        #endif
    }
}

#endif
