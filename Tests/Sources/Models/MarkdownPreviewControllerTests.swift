//
//  MarkdownPreviewControllerTests.swift
//
//  CotEditor
//  https://coteditor.com
//
//  Created by Codex on 2026-08-15.
//
//  ---------------------------------------------------------------------------
//
//  © 2026 1024jp
//
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//  https://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.
//

import AppKit
import Testing
@testable import CotEditor

@MainActor struct MarkdownPreviewControllerTests {
    
    @Test func switchingToMarkdownUpdatesToolbarImmediately() throws {
        
        let plainText = TextDocument()
        let markdown = TextDocument()
        markdown.invalidateSyntax(filename: "README.md")
        try #require(markdown.syntaxName == SyntaxName.markdown)
        let controller = DocumentWindowController(document: plainText)
        defer { controller.close() }
        
        let toolbar = try #require(controller.window?.toolbar)
        let buttons = toolbar.items.compactMap { $0.view as? NSStackView }.flatMap(\.arrangedSubviews)
        let preview = try #require(buttons.first { $0.identifier?.rawValue == "markdownPreviewButton" } as? NSButton)
        let syntax = try #require(buttons.first { $0.identifier?.rawValue == "syntaxPopUpButton" } as? NSPopUpButton)
        #expect(preview.isHidden)
        
        controller.fileDocument = markdown
        #expect(syntax.selectedItem?.representedObject as? String == SyntaxName.markdown)
        #expect(!preview.isHidden)
        #expect(preview.isEnabled)
        #expect(preview.state == .off)
        
        let content = try #require(controller.contentViewController as? WindowContentViewController)
        preview.performClick(nil)
        #expect(content.showsMarkdownPreview)
        
        controller.fileDocument = plainText
        #expect(!content.showsMarkdownPreview)
        #expect(preview.isHidden)
        #expect(!preview.isEnabled)
        #expect(preview.state == .off)
    }
    
    
    @Test func togglingPreviewPreservesEditorControllerAndSplitState() throws {
        
        let document = TextDocument()
        document.textStorage.replaceCharacters(
            in: NSRange(location: 0, length: document.textStorage.length),
            with: "# Preview\n\nBody"
        )
        
        let contentViewController = ContentViewController(document: document)
        contentViewController.loadViewIfNeeded()
        
        let editorViewController = try #require(contentViewController.documentViewController)
        editorViewController.loadViewIfNeeded()
        editorViewController.openSplitTextView(nil)
        let focusedTextView = try #require(editorViewController.focusedTextView)
        try #require(editorViewController.splitViewItems.count == 2)
        
        contentViewController.setMarkdownPreviewVisible(true)
        
        #expect(contentViewController.showsMarkdownPreview)
        #expect(contentViewController.documentViewController === editorViewController)
        #expect(editorViewController.splitViewItems.count == 2)
        #expect(editorViewController.splitState.canClose)
        #expect(editorViewController.focusedTextView === focusedTextView)
        
        contentViewController.setMarkdownPreviewVisible(false)
        
        #expect(!contentViewController.showsMarkdownPreview)
        #expect(contentViewController.documentViewController === editorViewController)
        #expect(editorViewController.splitViewItems.count == 2)
        #expect(editorViewController.splitState.canClose)
        #expect(editorViewController.focusedTextView === focusedTextView)
    }
    
    
    @Test func changingDocumentResetsPreviewState() throws {
        
        let firstDocument = TextDocument()
        let contentViewController = ContentViewController(document: firstDocument)
        contentViewController.loadViewIfNeeded()
        
        let firstEditorViewController = try #require(contentViewController.documentViewController)
        contentViewController.setMarkdownPreviewVisible(true)
        #expect(contentViewController.showsMarkdownPreview)
        
        contentViewController.document = TextDocument()
        
        #expect(!contentViewController.showsMarkdownPreview)
        #expect(contentViewController.documentViewController !== firstEditorViewController)
    }
}
