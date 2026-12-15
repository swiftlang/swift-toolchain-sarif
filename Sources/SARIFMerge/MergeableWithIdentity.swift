//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift.org open source project
//
// Copyright (c) 2026 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
// See https://swift.org/CONTRIBUTORS.txt for the list of Swift project authors
//
//===----------------------------------------------------------------------===//

internal protocol MergeStateProtocolWithContext<Object> {
  associatedtype Object: Mergeable where Object.MergeState == Self

  typealias Context = Object.Context

  init()

  mutating func merge(
    merger: inout PropertyMerger<Object>, with context: Context) throws
}

internal protocol MergeStateProtocol<Object>: MergeStateProtocolWithContext
where Context == Void {
  mutating func merge(merger: inout PropertyMerger<Object>) throws
}

extension MergeStateProtocol {
  mutating func merge(
    merger: inout PropertyMerger<Object>, with context: Context
  ) throws {
    try merge(merger: &merger)
  }
}

internal protocol Mergeable: MergeHashable {
  associatedtype MergeState: MergeStateProtocolWithContext
  where MergeState.Object == Self
}

internal protocol MergeableWithIdentity: AnyObject, Mergeable {
}
