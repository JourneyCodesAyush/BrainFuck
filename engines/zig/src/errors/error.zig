//! Defines the shared error set used across the interpreter and virtual machine.

const std = @import("std");
/// Errors that can occur during parsing, execution, and I/O operations.
pub const Errors = error{ UnbalancedOpeningBracket, UnbalancedClosingBracket, OutOfMemory, IOError, ParseError, WriteFailedError };

/// Prints an error message to standard error.
pub fn handleError(err: Errors) void {
    switch (err) {
        Errors.IOError => std.debug.print("IOError", .{}),
        Errors.OutOfMemory => std.debug.print("OutOfMemory", .{}),
        Errors.ParseError => std.debug.print("ParseError", .{}),
        Errors.UnbalancedClosingBracket => std.debug.print("UnbalancedClosingBracket", .{}),
        Errors.UnbalancedOpeningBracket => std.debug.print("UnbalancedOpeningBracket", .{}),
        Errors.WriteFailedError => std.debug.print("WriteFailedError", .{}),
    }
}
