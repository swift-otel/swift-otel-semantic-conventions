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
    /// `network` namespace
    public var network: NetworkAttributes {
        get {
            .init(attributes: self)
        }
        set {
            self = newValue.attributes
        }
    }

    @dynamicMemberLookup
    public struct NetworkAttributes: SpanAttributeNamespace {
        public var attributes: Tracing.SpanAttributes

        public init(attributes: Tracing.SpanAttributes) {
            self.attributes = attributes
        }

        public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
            public init() {}

            /// `network.transport`: [OSI transport layer](https://wikipedia.org/wiki/Transport_layer), [IANA protocol number](https://www.iana.org/assignments/protocol-numbers) keyword for IP packets, or [inter-process communication method](https://wikipedia.org/wiki/Inter-process_communication).
            ///
            /// - Stability: stable
            /// - Type: enum
            ///     - `icmp`: ICMP (IANA protocol 1)
            ///     - `igmp`: IGMP (IANA protocol 2)
            ///     - `ipv4`: IPv4 encapsulation / IP-in-IP (IANA protocol 4).
            ///     - `tcp`: TCP (IANA protocol 6)
            ///     - `udp`: UDP (IANA protocol 17)
            ///     - `dccp`: DCCP (IANA protocol 33)
            ///     - `ipv6`: IPv6 encapsulation (IANA protocol 41).
            ///     - `gre`: GRE (IANA protocol 47)
            ///     - `esp`: IPsec ESP (IANA protocol 50)
            ///     - `ah`: IPsec AH (IANA protocol 51)
            ///     - `ipv6-icmp`: ICMPv6 (IANA protocol 58, keyword IPv6-ICMP)
            ///     - `eigrp`: EIGRP (IANA protocol 88)
            ///     - `ospfigp`: OSPF (IANA protocol 89, keyword OSPFIGP)
            ///     - `pim`: PIM (IANA protocol 103)
            ///     - `vrrp`: VRRP (IANA protocol 112)
            ///     - `sctp`: SCTP (IANA protocol 132)
            ///     - `pipe`: Named or anonymous pipe. Not IANA protocol 131 (Private IP Encapsulation within IP).
            ///     - `unix`: UNIX domain socket
            ///     - `quic`: QUIC transport protocol. Not an IANA protocol number; QUIC typically runs over UDP.
            /// - Examples:
            ///     - `tcp`
            ///     - `udp`
            ///     - `icmp`
            ///
            /// The value SHOULD be normalized to lowercase.
            ///
            /// For IP packets, well-known values are IANA protocol-number
            /// keywords, lowercased
            /// ([Assigned Internet Protocol Numbers](https://www.iana.org/assignments/protocol-numbers))
            /// from the IPv4 `Protocol` or IPv6 `Next Header` field. `ipv4` and
            /// `ipv6` mean IP-in-IP encapsulation, not `network.type`. `pipe`,
            /// `unix`, and `quic` are not IANA protocol numbers.
            ///
            /// Consider always setting the transport when setting a port number, since
            /// a port number is ambiguous without knowing the transport. For example
            /// different processes could be listening on TCP port 12345 and UDP port 12345.
            ///
            /// If the instrumentation unwraps IP-in-IP, GRE, or ESP, it SHOULD set
            /// `network.transport` to the inner protocol. Otherwise it MAY emit
            /// `ipv4`, `ipv6`, `gre`, or `esp`.
            public var transport: SpanAttributeKey<TransportEnum> { .init(name: OTelAttribute.network.transport) }

            public struct TransportEnum: SpanAttributeConvertible, RawRepresentable, Sendable {
                public let rawValue: String
                public init(rawValue: String) {
                    self.rawValue = rawValue
                }
                /// `tcp`: TCP (IANA protocol 6)
                public static let tcp = Self.init(rawValue: "tcp")
                /// `udp`: UDP (IANA protocol 17)
                public static let udp = Self.init(rawValue: "udp")
                /// `pipe`: Named or anonymous pipe. Not IANA protocol 131 (Private IP Encapsulation within IP).
                public static let pipe = Self.init(rawValue: "pipe")
                /// `unix`: UNIX domain socket
                public static let unix = Self.init(rawValue: "unix")
                /// `quic`: QUIC transport protocol. Not an IANA protocol number; QUIC typically runs over UDP.
                public static let quic = Self.init(rawValue: "quic")
                public func toSpanAttribute() -> Tracing.SpanAttribute {
                    .string(self.rawValue)
                }
            }

            /// `network.type`: [EtherType](https://wikipedia.org/wiki/EtherType) of the observed frame, or [OSI network layer](https://wikipedia.org/wiki/Network_layer) / non-OSI equivalent for non-Ethernet networks.
            ///
            /// - Stability: stable
            /// - Type: enum
            ///     - `ipv4`: IPv4 (EtherType 0x0800)
            ///     - `arp`: Address Resolution Protocol (ARP). EtherType 0x0806.
            ///     - `ethernet`: Transparent Ethernet Bridging. EtherType 0x6558.
            ///     - `vlan`: IEEE 802.1Q Customer VLAN Tag (C-Tag). EtherType 0x8100.
            ///     - `ipv6`: IPv6 (EtherType 0x86DD)
            ///     - `qinq`: IEEE 802.1ad / 802.1Q Service VLAN Tag (S-Tag). EtherType 0x88A8.
            ///     - `macsec`: IEEE 802.1AE MACsec. EtherType 0x88E5.
            ///     - `pbb`: Provider Backbone Bridging instance tag. EtherType 0x88E7.
            ///     - `mvrp`: Multiple VLAN Registration Protocol (MVRP). EtherType 0x88F5.
            ///     - `fcoe`: Fibre Channel over Ethernet (FCoE). EtherType 0x8906.
            ///     - `roce`: RDMA over Converged Ethernet (RoCE). EtherType 0x8915.
            ///     - `loopback`: Loopback. EtherType 0x9000.
            /// - Examples:
            ///     - `ipv4`
            ///     - `ipv6`
            ///     - `arp`
            ///
            /// The value SHOULD be normalized to lowercase.
            ///
            /// Well-known values are IEEE 802 EtherTypes. See
            /// [IANA IEEE 802 Numbers](https://www.iana.org/assignments/ieee-802-numbers#ieee-802-numbers-1).
            /// An EtherType may name an L2 encapsulation (`vlan`) or an L3 payload
            /// (`ipv4`).
            ///
            /// If the instrumentation unwraps L2 encapsulations (`vlan`, `qinq`,
            /// `macsec`, `pbb`), it SHOULD set `network.type` to the inner EtherType.
            /// Otherwise it MAY emit the encapsulation type.
            ///
            /// `ipv4` and `ipv6` here are EtherTypes, not IANA protocol numbers.
            public var `type`: SpanAttributeKey<TypeEnum> { .init(name: OTelAttribute.network.`type`) }

            public struct TypeEnum: SpanAttributeConvertible, RawRepresentable, Sendable {
                public let rawValue: String
                public init(rawValue: String) {
                    self.rawValue = rawValue
                }
                /// `ipv4`: IPv4 (EtherType 0x0800)
                public static let ipv4 = Self.init(rawValue: "ipv4")
                /// `ipv6`: IPv6 (EtherType 0x86DD)
                public static let ipv6 = Self.init(rawValue: "ipv6")
                public func toSpanAttribute() -> Tracing.SpanAttribute {
                    .string(self.rawValue)
                }
            }
        }

        #if Experimental
        /// `network.carrier` namespace
        public var carrier: CarrierAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct CarrierAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `network.carrier.icc` **UNSTABLE**: The ISO 3166-1 alpha-2 2-character country code associated with the mobile carrier network.
                ///
                /// - Stability: development
                /// - Type: string
                /// - Example: `DE`
                public var icc: SpanAttributeKey<String> { .init(name: OTelAttribute.network.carrier.icc) }

                /// `network.carrier.mcc` **UNSTABLE**: The mobile carrier country code.
                ///
                /// - Stability: development
                /// - Type: string
                /// - Example: `310`
                public var mcc: SpanAttributeKey<String> { .init(name: OTelAttribute.network.carrier.mcc) }

                /// `network.carrier.mnc` **UNSTABLE**: The mobile carrier network code.
                ///
                /// - Stability: development
                /// - Type: string
                /// - Example: `001`
                public var mnc: SpanAttributeKey<String> { .init(name: OTelAttribute.network.carrier.mnc) }

                /// `network.carrier.name` **UNSTABLE**: The name of the mobile carrier.
                ///
                /// - Stability: development
                /// - Type: string
                /// - Example: `sprint`
                public var name: SpanAttributeKey<String> { .init(name: OTelAttribute.network.carrier.name) }
            }
        }
        #endif

        #if Experimental
        /// `network.connection` namespace
        public var connection: ConnectionAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct ConnectionAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `network.connection.state` **UNSTABLE**: The state of network connection
                ///
                /// - Stability: releaseCandidate
                /// - Type: enum
                ///     - `closed`
                ///     - `close_wait`
                ///     - `closing`
                ///     - `established`
                ///     - `fin_wait_1`
                ///     - `fin_wait_2`
                ///     - `last_ack`
                ///     - `listen`
                ///     - `syn_received`
                ///     - `syn_sent`
                ///     - `time_wait`
                /// - Example: `close_wait`
                ///
                /// Connection states are defined as part of the [rfc9293](https://datatracker.ietf.org/doc/html/rfc9293#section-3.3.2)
                public var state: SpanAttributeKey<StateEnum> { .init(name: OTelAttribute.network.connection.state) }

                public struct StateEnum: SpanAttributeConvertible, RawRepresentable, Sendable {
                    public let rawValue: String
                    public init(rawValue: String) {
                        self.rawValue = rawValue
                    }
                    public func toSpanAttribute() -> Tracing.SpanAttribute {
                        .string(self.rawValue)
                    }
                }

                /// `network.connection.subtype` **UNSTABLE**: This describes more details regarding the connection.type. It may be the type of cell technology connection, but it could be used for describing details about a Wi-Fi connection.
                ///
                /// - Stability: development
                /// - Type: enum
                ///     - `gprs`: GPRS
                ///     - `edge`: EDGE
                ///     - `umts`: UMTS
                ///     - `cdma`: CDMA
                ///     - `evdo_0`: EVDO Rel. 0
                ///     - `evdo_a`: EVDO Rev. A
                ///     - `cdma2000_1xrtt`: CDMA2000 1XRTT
                ///     - `hsdpa`: HSDPA
                ///     - `hsupa`: HSUPA
                ///     - `hspa`: HSPA
                ///     - `iden`: IDEN
                ///     - `evdo_b`: EVDO Rev. B
                ///     - `lte`: LTE
                ///     - `ehrpd`: EHRPD
                ///     - `hspap`: HSPAP
                ///     - `gsm`: GSM
                ///     - `td_scdma`: TD-SCDMA
                ///     - `iwlan`: IWLAN
                ///     - `nr`: 5G NR (New Radio)
                ///     - `nrnsa`: 5G NRNSA (New Radio Non-Standalone)
                ///     - `lte_ca`: LTE CA
                /// - Example: `LTE`
                public var subtype: SpanAttributeKey<SubtypeEnum> {
                    .init(name: OTelAttribute.network.connection.subtype)
                }

                public struct SubtypeEnum: SpanAttributeConvertible, RawRepresentable, Sendable {
                    public let rawValue: String
                    public init(rawValue: String) {
                        self.rawValue = rawValue
                    }
                    public func toSpanAttribute() -> Tracing.SpanAttribute {
                        .string(self.rawValue)
                    }
                }

                /// `network.connection.type` **UNSTABLE**: The internet connection type.
                ///
                /// - Stability: development
                /// - Type: enum
                ///     - `wifi`: Wi-Fi
                ///     - `wired`
                ///     - `cell`
                ///     - `unavailable`
                ///     - `unknown`
                /// - Example: `wifi`
                public var `type`: SpanAttributeKey<TypeEnum> { .init(name: OTelAttribute.network.connection.`type`) }

                public struct TypeEnum: SpanAttributeConvertible, RawRepresentable, Sendable {
                    public let rawValue: String
                    public init(rawValue: String) {
                        self.rawValue = rawValue
                    }
                    public func toSpanAttribute() -> Tracing.SpanAttribute {
                        .string(self.rawValue)
                    }
                }
            }
        }
        #endif

        #if Experimental
        /// `network.interface` namespace
        public var interface: InterfaceAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct InterfaceAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `network.interface.name` **UNSTABLE**: The network interface name.
                ///
                /// - Stability: releaseCandidate
                /// - Type: string
                /// - Examples:
                ///     - `lo`
                ///     - `eth0`
                public var name: SpanAttributeKey<String> { .init(name: OTelAttribute.network.interface.name) }
            }
        }
        #endif

        #if Experimental
        /// `network.io` namespace
        public var io: IoAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct IoAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `network.io.direction` **UNSTABLE**: The direction of traffic from the perspective of the observing host's physical or virtual network interface. It should not be used to represent the logical direction of a stateful connection or network flow.
                ///
                /// - Stability: releaseCandidate
                /// - Type: enum
                ///     - `transmit`
                ///     - `receive`
                /// - Example: `transmit`
                public var direction: SpanAttributeKey<DirectionEnum> {
                    .init(name: OTelAttribute.network.io.direction)
                }

                public struct DirectionEnum: SpanAttributeConvertible, RawRepresentable, Sendable {
                    public let rawValue: String
                    public init(rawValue: String) {
                        self.rawValue = rawValue
                    }
                    public func toSpanAttribute() -> Tracing.SpanAttribute {
                        .string(self.rawValue)
                    }
                }
            }
        }
        #endif

        /// `network.local` namespace
        public var local: LocalAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct LocalAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `network.local.address`: Local address of the network connection - IP address or UNIX domain socket name.
                ///
                /// - Stability: stable
                /// - Type: string
                /// - Examples:
                ///     - `10.1.2.80`
                ///     - `/tmp/my.sock`
                public var address: SpanAttributeKey<String> { .init(name: OTelAttribute.network.local.address) }

                /// `network.local.port`: Local port number of the network connection.
                ///
                /// - Stability: stable
                /// - Type: int
                /// - Example: `65123`
                public var port: SpanAttributeKey<Int> { .init(name: OTelAttribute.network.local.port) }

                #if Experimental
                /// `network.local.prefix` **UNSTABLE**: The IP prefix associated with the local IP address, in CIDR notation.
                ///
                /// - Stability: development
                /// - Type: string
                /// - Examples:
                ///     - `192.0.2.0/24`
                ///     - `2001:db8::/32`
                ///
                /// > [!WARNING]
                /// >
                /// > This attribute may contain sensitive (PII) information. A `/32` IPv4 prefix
                /// > or `/128` IPv6 prefix preserves the complete endpoint IP address.
                /// > Using CIDR notation does not guarantee that the data is anonymous.
                ///
                /// The value MUST be an IPv4 or IPv6 network prefix in CIDR notation, as defined in
                /// [RFC 4632](https://www.rfc-editor.org/rfc/rfc4632.html) for IPv4 and
                /// [RFC 4291](https://www.rfc-editor.org/rfc/rfc4291.html#section-2.3) for IPv6.
                /// IPv4 prefixes MUST use a dotted-decimal address followed by `/` and a decimal
                /// prefix length from 0 to 32. IPv6 prefixes MUST use the canonical address text
                /// representation defined in [RFC 5952](https://www.rfc-editor.org/rfc/rfc5952.html),
                /// followed by `/` and a decimal prefix length from 0 to 128. All host bits in
                /// the address MUST be set to zero. The value MUST NOT contain a domain name,
                /// UNIX domain socket name, or IPv6 zone identifier.
                ///
                /// Instrumentation or Collector receivers that populate this attribute MUST
                /// convert native representations, such as an address and subnet mask or an
                /// address and prefix length, to equivalent CIDR notation before emitting it.
                ///
                /// This attribute MAY be set whether or not `network.local.address` is set. If
                /// `network.local.address` is also set to an IP address, it MUST use the same IP version
                /// and be contained in this prefix.
                public var prefix: SpanAttributeKey<String> { .init(name: OTelAttribute.network.local.prefix) }
                #endif
            }

            #if Experimental
            /// `network.local.as` namespace
            public var `as`: AsAttributes {
                get {
                    .init(attributes: self.attributes)
                }
                set {
                    self.attributes = newValue.attributes
                }
            }

            @dynamicMemberLookup
            public struct AsAttributes: SpanAttributeNamespace {
                public var attributes: Tracing.SpanAttributes

                public init(attributes: Tracing.SpanAttributes) {
                    self.attributes = attributes
                }

                public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                    public init() {}

                    /// `network.local.as.number` **UNSTABLE**: The [Autonomous System Number (ASN)](https://www.iana.org/assignments/as-numbers/as-numbers.xhtml) associated with the local IP address.
                    ///
                    /// - Stability: development
                    /// - Type: int
                    /// - Examples:
                    ///     - `64496`
                    ///     - `15169`
                    ///
                    /// This attribute SHOULD only be set when the local address is an IP address and the ASN is available from routing, enrichment, or lookup data. The value SHOULD be represented as an integer without the `AS` prefix.
                    public var number: SpanAttributeKey<Int> { .init(name: OTelAttribute.network.local.`as`.number) }

                    /// `network.local.as.organization` **UNSTABLE**: The name of the organization associated with the autonomous system of the local IP address.
                    ///
                    /// - Stability: development
                    /// - Type: string
                    /// - Examples:
                    ///     - `Example Networks Inc.`
                    ///     - `Google LLC`
                    ///
                    /// This attribute SHOULD only be set when `network.local.as.number` is set and the organization name is available. The value SHOULD be the organization name as provided by the lookup or enrichment source, not the AS name or short code.
                    public var organization: SpanAttributeKey<String> {
                        .init(name: OTelAttribute.network.local.`as`.organization)
                    }
                }
            }
            #endif

            #if Experimental
            /// `network.local.mac` namespace
            public var mac: MacAttributes {
                get {
                    .init(attributes: self.attributes)
                }
                set {
                    self.attributes = newValue.attributes
                }
            }

            @dynamicMemberLookup
            public struct MacAttributes: SpanAttributeNamespace {
                public var attributes: Tracing.SpanAttributes

                public init(attributes: Tracing.SpanAttributes) {
                    self.attributes = attributes
                }

                public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                    public init() {}

                    /// `network.local.mac.address` **UNSTABLE**: Local Media Access Control (MAC) address of the network connection.
                    ///
                    /// - Stability: development
                    /// - Type: string
                    /// - Example: `00-00-5E-00-53-23`
                    ///
                    /// MAC addresses MUST be represented in [IEEE RA hexadecimal form](https://standards.ieee.org/wp-content/uploads/import/documents/tutorials/eui.pdf):
                    /// as hyphen-separated octets in uppercase hexadecimal form from most to least significant.
                    ///
                    /// > [!WARNING]
                    /// >
                    /// > This attribute may contain sensitive (PII) information.
                    public var address: SpanAttributeKey<String> {
                        .init(name: OTelAttribute.network.local.mac.address)
                    }
                }
            }
            #endif
        }

        /// `network.peer` namespace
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

                /// `network.peer.address`: Peer address of the network connection - IP address or UNIX domain socket name.
                ///
                /// - Stability: stable
                /// - Type: string
                /// - Examples:
                ///     - `10.1.2.80`
                ///     - `/tmp/my.sock`
                public var address: SpanAttributeKey<String> { .init(name: OTelAttribute.network.peer.address) }

                /// `network.peer.port`: Peer port number of the network connection.
                ///
                /// - Stability: stable
                /// - Type: int
                /// - Example: `65123`
                public var port: SpanAttributeKey<Int> { .init(name: OTelAttribute.network.peer.port) }

                #if Experimental
                /// `network.peer.prefix` **UNSTABLE**: The IP prefix associated with the peer IP address, in CIDR notation.
                ///
                /// - Stability: development
                /// - Type: string
                /// - Examples:
                ///     - `192.0.2.0/24`
                ///     - `2001:db8::/32`
                ///
                /// > [!WARNING]
                /// >
                /// > This attribute may contain sensitive (PII) information. A `/32` IPv4 prefix
                /// > or `/128` IPv6 prefix preserves the complete endpoint IP address.
                /// > Using CIDR notation does not guarantee that the data is anonymous.
                ///
                /// The value MUST be an IPv4 or IPv6 network prefix in CIDR notation, as defined in
                /// [RFC 4632](https://www.rfc-editor.org/rfc/rfc4632.html) for IPv4 and
                /// [RFC 4291](https://www.rfc-editor.org/rfc/rfc4291.html#section-2.3) for IPv6.
                /// IPv4 prefixes MUST use a dotted-decimal address followed by `/` and a decimal
                /// prefix length from 0 to 32. IPv6 prefixes MUST use the canonical address text
                /// representation defined in [RFC 5952](https://www.rfc-editor.org/rfc/rfc5952.html),
                /// followed by `/` and a decimal prefix length from 0 to 128. All host bits in
                /// the address MUST be set to zero. The value MUST NOT contain a domain name,
                /// UNIX domain socket name, or IPv6 zone identifier.
                ///
                /// Instrumentation or Collector receivers that populate this attribute MUST
                /// convert native representations, such as an address and subnet mask or an
                /// address and prefix length, to equivalent CIDR notation before emitting it.
                ///
                /// This attribute MAY be set whether or not `network.peer.address` is set. If
                /// `network.peer.address` is also set to an IP address, it MUST use the same IP version
                /// and be contained in this prefix.
                public var prefix: SpanAttributeKey<String> { .init(name: OTelAttribute.network.peer.prefix) }
                #endif
            }

            #if Experimental
            /// `network.peer.as` namespace
            public var `as`: AsAttributes {
                get {
                    .init(attributes: self.attributes)
                }
                set {
                    self.attributes = newValue.attributes
                }
            }

            @dynamicMemberLookup
            public struct AsAttributes: SpanAttributeNamespace {
                public var attributes: Tracing.SpanAttributes

                public init(attributes: Tracing.SpanAttributes) {
                    self.attributes = attributes
                }

                public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                    public init() {}

                    /// `network.peer.as.number` **UNSTABLE**: The [Autonomous System Number (ASN)](https://www.iana.org/assignments/as-numbers/as-numbers.xhtml) associated with the peer IP address.
                    ///
                    /// - Stability: development
                    /// - Type: int
                    /// - Examples:
                    ///     - `64496`
                    ///     - `15169`
                    ///
                    /// This attribute SHOULD only be set when the peer address is an IP address and the ASN is available from routing, enrichment, or lookup data. The value SHOULD be represented as an integer without the `AS` prefix.
                    public var number: SpanAttributeKey<Int> { .init(name: OTelAttribute.network.peer.`as`.number) }

                    /// `network.peer.as.organization` **UNSTABLE**: The name of the organization associated with the autonomous system of the peer IP address.
                    ///
                    /// - Stability: development
                    /// - Type: string
                    /// - Examples:
                    ///     - `Example Networks Inc.`
                    ///     - `Google LLC`
                    ///
                    /// This attribute SHOULD only be set when `network.peer.as.number` is set and the organization name is available. The value SHOULD be the organization name as provided by the lookup or enrichment source, not the AS name or short code.
                    public var organization: SpanAttributeKey<String> {
                        .init(name: OTelAttribute.network.peer.`as`.organization)
                    }
                }
            }
            #endif

            #if Experimental
            /// `network.peer.mac` namespace
            public var mac: MacAttributes {
                get {
                    .init(attributes: self.attributes)
                }
                set {
                    self.attributes = newValue.attributes
                }
            }

            @dynamicMemberLookup
            public struct MacAttributes: SpanAttributeNamespace {
                public var attributes: Tracing.SpanAttributes

                public init(attributes: Tracing.SpanAttributes) {
                    self.attributes = attributes
                }

                public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                    public init() {}

                    /// `network.peer.mac.address` **UNSTABLE**: Peer Media Access Control (MAC) address of the network connection.
                    ///
                    /// - Stability: development
                    /// - Type: string
                    /// - Example: `00-00-5E-00-53-23`
                    ///
                    /// MAC addresses MUST be represented in [IEEE RA hexadecimal form](https://standards.ieee.org/wp-content/uploads/import/documents/tutorials/eui.pdf):
                    /// as hyphen-separated octets in uppercase hexadecimal form from most to least significant.
                    ///
                    /// > [!WARNING]
                    /// >
                    /// > This attribute may contain sensitive (PII) information.
                    public var address: SpanAttributeKey<String> { .init(name: OTelAttribute.network.peer.mac.address) }
                }
            }
            #endif
        }

        /// `network.protocol` namespace
        public var `protocol`: ProtocolAttributes {
            get {
                .init(attributes: self.attributes)
            }
            set {
                self.attributes = newValue.attributes
            }
        }

        @dynamicMemberLookup
        public struct ProtocolAttributes: SpanAttributeNamespace {
            public var attributes: Tracing.SpanAttributes

            public init(attributes: Tracing.SpanAttributes) {
                self.attributes = attributes
            }

            public struct NestedSpanAttributes: NestedSpanAttributesProtocol {
                public init() {}

                /// `network.protocol.name`: [OSI application layer](https://wikipedia.org/wiki/Application_layer) or non-OSI equivalent.
                ///
                /// - Stability: stable
                /// - Type: string
                /// - Examples:
                ///     - `amqp`
                ///     - `http`
                ///     - `mqtt`
                ///
                /// The value SHOULD be normalized to lowercase.
                public var name: SpanAttributeKey<String> { .init(name: OTelAttribute.network.`protocol`.name) }

                /// `network.protocol.version`: The actual version of the protocol used for network communication.
                ///
                /// - Stability: stable
                /// - Type: string
                /// - Examples:
                ///     - `1.1`
                ///     - `2`
                ///
                /// If protocol version is subject to negotiation (for example using [ALPN](https://www.rfc-editor.org/rfc/rfc7301.html)), this attribute SHOULD be set to the negotiated version. If the actual protocol version is not known, this attribute SHOULD NOT be set.
                public var version: SpanAttributeKey<String> { .init(name: OTelAttribute.network.`protocol`.version) }
            }
        }
    }
}

#endif
