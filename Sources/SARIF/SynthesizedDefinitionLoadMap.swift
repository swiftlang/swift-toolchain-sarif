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

internal protocol SynthesizableDefinition: AnyObject {
  associatedtype Key: Hashable

  init(synthesizedFromKey: Key)
}

internal final class SynthesizedDefinitionLoadMap<
  Definition: SynthesizableDefinition
> {
  typealias Key = Definition.Key

  private var definitionsByKey: [Key: Definition] = [:]

  func synthesizeDefinition(key: Key) -> Definition {
    if let definition = self.definitionsByKey[key] {
      return definition
    } else {
      let definition = Definition(synthesizedFromKey: key)
      self.definitionsByKey[key] = definition
      return definition
    }
  }
}
