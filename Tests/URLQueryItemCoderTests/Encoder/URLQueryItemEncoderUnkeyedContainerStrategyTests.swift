//
//  URLQueryItemEncoderUnkeyedContainerStrategyTests.swift
//  URLQueryItemCoder
//
//  Created by Louis Prud'homme on 1/3/26.
//

import XCTest

@testable import URLQueryItemCoder

final class URLQueryItemEncoderUnkeyedContainerStrategyTests: XCTestCase {
    private struct Query<Element>: Encodable where Element: Encodable {
        let filter: [Element]
    }
    
    private struct Item: Encodable {
        let name: String
    }
    
    // MARK: Ordered Tests
    
    func test_default_isOrdered() throws {
        XCTAssertEqual(
            try URLQueryItemEncoder().encode(Query(filter: ["A", "B"])),
            [URLQueryItem(name: "filter.0", value: "A"), URLQueryItem(name: "filter.1", value: "B")]
        )
    }
    
    // MARK: Repeated Tests
    
    func test_repeated_strings() throws {
        try assertRepeated(Query(filter: ["A", "B", "A"]), [("filter", "A"), ("filter", "B"), ("filter", "A")])
    }
    
    func test_repeated_integers() throws {
        try assertRepeated(Query(filter: [1, 2]), [("filter", "1"), ("filter", "2")])
    }
    
    func test_repeated_singleElement() throws {
        try assertRepeated(Query(filter: ["A"]), [("filter", "A")])
    }
    
    func test_repeated_empty() throws {
        try assertRepeated(Query(filter: [String]()), [])
    }
    
    func test_repeated_nil() throws {
        try assertRepeated(Query(filter: ["A", nil]), [("filter", "A"), ("filter", nil)])
    }
    
    func test_repeated_nestedUnkeyed() throws {
        try assertRepeated(Query(filter: [["A"], ["B", "C"]]), [("filter", "A"), ("filter", "B"), ("filter", "C")])
    }
    
    func test_repeated_nestedKeyed() throws {
        try assertRepeated(
            Query(filter: [Item(name: "A"), Item(name: "B")]),
            [("filter.name", "A"), ("filter.name", "B")]
        )
    }
    
    func test_repeated_topLevel() throws {
        try assertRepeated(["A", "B"], [("0", "A"), ("1", "B")])
    }
    
    // MARK: Private Helpers
    
    private func assertRepeated(
        _ value: some Encodable,
        _ expected: [(String, String?)],
        file: StaticString = #filePath,
        line: UInt = #line
    ) throws {
        XCTAssertEqual(
            try URLQueryItemEncoder(unkeyedContainerStrategy: .repeated).encode(value),
            expected.map { URLQueryItem(name: $0.0, value: $0.1) },
            file: file,
            line: line
        )
    }
}
