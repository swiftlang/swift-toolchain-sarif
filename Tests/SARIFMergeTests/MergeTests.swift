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

import Foundation
import SARIF
import SARIFMerge
import SARIFTestUtilities
import Testing

private func loadSARIFLog(named name: String, sink: any ValidationSink) throws
  -> SARIFLog
{
  try SARIFLog(from: try Bundle.module.loadResource(named: name), sink: sink)
}

@Test
func mergeSingleFile() throws {
  let sink = StdOutValidationSink()

  let outputLog = SARIFLog()
  var merger = SARIFLogMerger(into: outputLog, sink: sink)

  let inputLog = try loadSARIFLog(named: "test.sarif", sink: sink)
  try merger.merge(from: inputLog)

  // We don't handle `defaultConfiguration` yet.
  withKnownIssue {
    expectJSON(expected: inputLog, actual: outputLog)
  }
}

@Test
func mergeDuplicateFiles() throws {
  let sink = StdOutValidationSink()

  let outputLog = SARIFLog()
  var merger = SARIFLogMerger(into: outputLog, sink: sink)

  let inputLog1 = try loadSARIFLog(named: "test.sarif", sink: sink)
  try merger.merge(from: inputLog1)
  let inputLog2 = try loadSARIFLog(named: "test.sarif", sink: sink)
  try merger.merge(from: inputLog2)

  // We don't handle `defaultConfiguration` yet.
  withKnownIssue {
    expectJSON(expected: inputLog1, actual: outputLog)
  }
}
