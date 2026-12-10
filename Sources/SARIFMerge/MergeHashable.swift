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

internal protocol MergeKeyProtocol<Object>: Hashable {
  associatedtype Object: MergeHashable where Object.MergeKey == Self

  typealias Context = Object.Context

  init(for object: Object, with context: Context) throws
}

internal protocol MergeHashable {
  associatedtype MergeKey: MergeKeyProtocol<Self>
  associatedtype Context

  func mergeKey(with context: Context) throws -> MergeKey
}

extension MergeHashable {
  func mergeKey(with context: Context) throws -> MergeKey {
    try .init(for: self, with: context)
  }
}
