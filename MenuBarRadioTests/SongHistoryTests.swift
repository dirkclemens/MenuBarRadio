import Testing
@testable import MenuBarRadio

struct SongHistoryTests {
    @Test("Album and year that arrive later are added to the entry")
    func addsLateDetails() {
        var entry = SongHistoryEntry(artist: "Muse", title: "Plug In Baby")
        entry.addDetails(from: NowPlayingMetadata(artist: "Muse", title: "Plug In Baby"))
        #expect(entry.album == nil)

        entry.addDetails(from: NowPlayingMetadata(album: "Origin of Symmetry", year: "2001"))
        #expect(entry.album == "Origin of Symmetry")
        #expect(entry.releaseYear == "2001")
    }

    @Test("Missing values do not clear known ones")
    func keepsKnownDetails() {
        var entry = SongHistoryEntry(artist: "Muse", title: "Plug In Baby", album: "Origin of Symmetry")
        entry.addDetails(from: NowPlayingMetadata(album: ""))
        #expect(entry.album == "Origin of Symmetry")
    }
}
