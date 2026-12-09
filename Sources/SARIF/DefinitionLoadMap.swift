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

internal protocol DefinitionLoadMapTraits {
  associatedtype Definition: Hashable, AnyObject
  associatedtype Key: Hashable

  func keyNotFound(key: Key) throws -> Never
}

internal final class DefinitionLoadMap<Traits: DefinitionLoadMapTraits> {
  typealias Key = Traits.Key
  typealias Definition = Traits.Definition

  internal let traits: Traits
  private var definitions: [Key: Definition] = [:]

  init(with traits: Traits) {
    self.traits = traits
  }

  func add(_ definition: Definition, key: Key) {
    self.definitions[key] = definition
  }

  func resolveDefinition(key: Key) throws -> Definition {
    if let definition = self.definitions[key] {
      return definition
    } else {
      try self.traits.keyNotFound(key: key)
    }
  }
}
