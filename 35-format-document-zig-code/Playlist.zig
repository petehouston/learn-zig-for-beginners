//! A list of songs with a fixed total length.
//!
//! Songs are played in the order in which they were added.

const std = @import("std");
const Playlist = @This();

/// All durations together, in seconds.
total_seconds: u32 = 0,
/// The playlist refuses songs beyond this length, in seconds.
max_seconds: u32,

/// Reasons why a song can't be added.
pub const AddError = error{
    /// The song would make the playlist longer than `max_seconds`.
    TooLong,
};

/// Creates an empty playlist that holds up to `max_seconds` of music.
pub fn init(max_seconds: u32) Playlist {
    return .{ .max_seconds = max_seconds };
}

/// Adds a song with a duration of `seconds`.
///
/// If it doesn't fit, the playlist stays as it was.
pub fn add(playlist: *Playlist, seconds: u32) AddError!void {
    // Compare the rest, because the sum could overflow.
    if (seconds > playlist.max_seconds - playlist.total_seconds) return error.TooLong;
    playlist.total_seconds += seconds;
}

test add {
    var playlist: Playlist = .init(300);
    try playlist.add(200);
    try std.testing.expectError(error.TooLong, playlist.add(150));
    try playlist.add(100);
}
