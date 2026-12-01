ObjC.import('AppKit');

function run() {
    const bundleId = 'com.google.Chrome';
    const running = $.NSRunningApplication.runningApplicationsWithBundleIdentifier(bundleId);
    if (running.count > 0) {
        for (let i = 0; i < running.count; i++) {
            if (running.objectAtIndex(i).isActive) return;
        }
        const chrome = running.objectAtIndex(0);
        if (!chrome.activateWithOptions(0)) throw new Error('Could not activate Chrome');
        return;
    }

    const launch = $.NSTask.alloc.init;
    launch.launchPath = '/usr/bin/open';
    launch.arguments = ['-b', bundleId];
    launch.launch;
    launch.waitUntilExit;
    if (launch.terminationStatus !== 0) throw new Error('Could not launch Chrome');
}
