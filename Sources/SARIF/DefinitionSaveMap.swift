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

internal final class DefinitionSaveMap<Definition, Key>
where Definition: Hashable, Definition: AnyObject {
  private var definitionKeys: [Definition: Key] = [:]

  init() {
  }

  func add(_ definition: Definition, key: Key) {
    self.definitionKeys[definition] = key
  }

  func definitionIndex(of definition: Definition) -> Key? {
    self.definitionKeys[definition]
  }
}
