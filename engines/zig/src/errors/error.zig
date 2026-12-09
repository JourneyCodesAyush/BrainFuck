//! Defines the shared error set used across the interpreter and virtual machine.

const std = @import("std");
/// Errors that can occur during parsing, execution, and I/O operations.
pub const Errors = error{ UnbalancedOpeningBracket, UnbalancedClosingBracket, OutOfMemory, IOError, ParseError, WriteFailedError };

/// Prints an error message to standard error.
pub fn printError(err: Errors) void {
    switch (err) {
        Errors.IOError => std.debug.print("IOError\n", .{}),
        Errors.OutOfMemory => std.debug.print("OutOfMemory\n", .{}),
        Errors.ParseError => std.debug.print("ParseError\n", .{}),
        Errors.UnbalancedClosingBracket => std.debug.print("UnbalancedClosingBracket\n", .{}),
        Errors.UnbalancedOpeningBracket => std.debug.print("UnbalancedOpeningBracket\n", .{}),
        Errors.WriteFailedError => std.debug.print("WriteFailedError\n", .{}),
    }
}
