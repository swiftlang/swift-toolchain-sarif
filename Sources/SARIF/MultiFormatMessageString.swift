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

internal import SARIFRecords

public struct MultiFormatMessageString: Hashable, JSONRepresentable<
  MultiformatMessageStringRecord
>
{
  public let text: String
  public let markdown: String?

  public init(text: String, markdown: String? = nil) {
    self.text = text
    self.markdown = markdown
  }

  internal init(
    from multiFormatMessageStringRecord: MultiformatMessageStringRecord,
    sink: any ValidationSink
  ) throws {
    self.text = multiFormatMessageStringRecord.text
    self.markdown = multiFormatMessageStringRecord.markdown
  }

  internal var mergeKey: MultiFormatMessageString { self }

  internal func toJSON() -> MultiformatMessageStringRecord {
    .init(text: text, markdown: markdown)
  }
}
