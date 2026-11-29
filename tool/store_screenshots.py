#!/usr/bin/env python3
"""App Store screenshots: runs integration_test/store_screenshots_test.dart (which
seeds demo data) on a simulator and captures the simulator screen, status bar
included, at every STORE_SHOT marker.

Usage: tool/store_screenshots.py <simulator-udid> <out-dir> [prefix]
Note: this wipes the app data on that simulator.
"""
import os, subprocess, sys

BUNDLE = 'nl.marcowoldering.checkouttrainer'


def main():
    udid, out = sys.argv[1], sys.argv[2]
    prefix = sys.argv[3] if len(sys.argv) > 3 else 'shot'
    os.makedirs(out, exist_ok=True)
    subprocess.run(['xcrun', 'simctl', 'status_bar', udid, 'override', '--time', '9:41', '--batteryState', 'charged',
                    '--batteryLevel', '100', '--wifiBars', '3', '--cellularBars', '4', '--dataNetwork', 'wifi'])
    proc = subprocess.Popen(['flutter', 'drive', '--driver=test_driver/integration_test.dart',
                             '--target=integration_test/store_screenshots_test.dart', '-d', udid],
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, bufsize=1)
    for line in proc.stdout:
        if 'STORE_SHOT:' in line:
            name = line.split('STORE_SHOT:')[1].strip()
            path = os.path.join(out, f'{prefix}_{name}.png')
            subprocess.run(['xcrun', 'simctl', 'io', udid, 'screenshot', path], capture_output=True)
            print('captured', path, flush=True)
        elif os.environ.get('VERBOSE') or 'All tests passed' in line or 'Some tests failed' in line:
            print(line.rstrip(), flush=True)
    sys.exit(proc.wait())


if __name__ == '__main__':
    main()
