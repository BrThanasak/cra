import CraCore
import Testing

struct MCPTransferSweepTests {
    private final class Browser {}

    @Test func keepsCopiesOfALiveTabWhoseBrowserIsTheTransfers() {
        let browser = Browser()
        #expect(!MCPTransferSweep.isStale(tabInStore: true, transferBrowser: browser, runtimeBrowser: browser))
    }

    @Test func sweepsCopiesOfATabGoneFromTheStore() {
        let browser = Browser()
        #expect(MCPTransferSweep.isStale(tabInStore: false, transferBrowser: browser, runtimeBrowser: browser))
    }

    @Test func sweepsCopiesWhenThePageWasReplaced() {
        #expect(MCPTransferSweep.isStale(tabInStore: true, transferBrowser: Browser(), runtimeBrowser: Browser()))
    }

    @Test func sweepsCopiesOfASleepingTabWhoseTransferBrowserIsAlive() {
        #expect(MCPTransferSweep.isStale(tabInStore: true, transferBrowser: Browser(), runtimeBrowser: nil))
    }

    @Test func sweepsCopiesWhoseBrowserWasReleasedEvenWithoutARuntime() {
        #expect(MCPTransferSweep.isStale(tabInStore: true, transferBrowser: nil, runtimeBrowser: nil))
    }

    @Test func sweepsCopiesWhoseBrowserWasReleasedWhileTheTabHasARuntime() {
        #expect(MCPTransferSweep.isStale(tabInStore: true, transferBrowser: nil, runtimeBrowser: Browser()))
    }
}
