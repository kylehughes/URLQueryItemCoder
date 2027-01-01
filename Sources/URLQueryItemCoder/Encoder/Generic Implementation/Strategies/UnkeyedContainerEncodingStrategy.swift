//
//  UnkeyedContainerEncodingStrategy.swift
//  URLQueryItemCoder
//
//  Created by Louis Prud'homme on 1/3/26.
//

/// The strategy to use for encoding the keys of unkeyed containers (e.g. arrays).
public enum UnkeyedContainerEncodingStrategy: Sendable {
    /// An unkeyed container encoding strategy that appends the index of each element to the key of the container.
    ///
    /// For example, `["A", "B"]` for the key `filter` becomes `filter.0=A&filter.1=B`.
    case ordered
    
    /// An unkeyed container encoding strategy that repeats the key of the container for each element.
    ///
    /// For example, `["A", "B"]` for the key `filter` becomes `filter=A&filter=B`.
    ///
    /// - Note: The boundaries between nested unkeyed containers are not preserved. Elements of a top-level unkeyed
    ///   container have no key to repeat, so they are keyed by their index.
    case repeated
    
    // MARK: Public Static Interface
    
    /// The default encoding strategy.
    ///
    /// Equals `.ordered`.
    public static let `default`: UnkeyedContainerEncodingStrategy = .ordered
}
