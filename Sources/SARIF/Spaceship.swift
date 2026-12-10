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

infix operator <=>

internal protocol SpaceshipComparable {
  static func <=> (_ lhs: Self, _ rhs: Self) -> Bool?
}

extension Comparable {
  static func <=> (_ lhs: Self, _ rhs: Self) -> Bool? {
    if lhs == rhs {
      return nil
    } else {
      return lhs < rhs
    }
  }
}

extension Optional {
  static func <=> (_ lhs: Self, _ rhs: Self) -> Bool?
  where Wrapped: SpaceshipComparable {
    switch (lhs, rhs) {
    case (nil, nil): nil
    case (nil, .some): false
    case (.some, nil): true
    case (.some(let lhs), .some(let rhs)): lhs <=> rhs
    }
  }

  @_disfavoredOverload
  static func <=> (_ lhs: Self, _ rhs: Self) -> Bool?
  where Wrapped: Comparable {
    switch (lhs, rhs) {
    case (nil, nil): nil
    case (nil, .some): false
    case (.some, nil): true
    case (.some(let lhs), .some(let rhs)): lhs <=> rhs
    }
  }
}
