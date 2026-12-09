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

public import SARIFRecords

public final class Invocation: JSONRepresentable<InvocationRecord> {
  public var executionSuccessful: Bool
  public var properties: PropertyBag

  internal init(
    from record: InvocationRecord, propertyProviders: PropertyProviders,
    sink: any ValidationSink
  ) throws {
    self.executionSuccessful = record.executionSuccessful
    self.properties = try .init(
      from: record.properties ?? [:], providers: propertyProviders)
  }

  func toJSON() throws -> InvocationRecord {
    .init(
      executionSuccessful: self.executionSuccessful,
      properties: try self.properties.toJSON(),
    )
  }
}
