//! Defines the shared error set used across the interpreter and virtual machine.

const std = @import("std");
/// Errors that can occur during parsing, execution, and I/O operations.
pub const Errors = error{ UnbalancedOpeningBracket, UnbalancedClosingBracket, OutOfMemory, IOError, ParseError, WriteFailedError };

/// Prints an error message to standard error.
pub fn printError(err: Errors) void {
    std.debug.print("{s}\n", .{@errorName(err)});
}
