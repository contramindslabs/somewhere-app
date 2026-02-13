//
//  RecordingContext.swift
//  Somewhere
//
//  Either an existing reading or a new book to be created on first recording.
//

import Foundation

enum RecordingContext {
    case existing(ReadingObject)
    case new(title: String, author: String?)
}
