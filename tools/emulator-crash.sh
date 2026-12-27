#!/usr/bin/env bash
# Runs inside the Android emulator, after boot. One script file rather than a
# multi-line `script:` block, because the emulator action runs each line of that
# block in its own shell: a variable set on one line is empty on the next, which
# is how the first attempt installed an empty filename.
set +e

APK=$(find apk -name '*.apk' | head -1)
echo "== installing ${APK}"
adb install -r "${APK}"
echo "install exit: $?"

echo "== installed packages matching the app"
adb shell pm list packages | grep -i roidnet

adb logcat -c
echo "== launching"
adb shell am start -W -n com.roidnet.pregnancytrackerdaybydaycalculator/.MainActivity
echo "launch exit: $?"

sleep 20

PID=$(adb shell pidof com.roidnet.pregnancytrackerdaybydaycalculator)
echo "pid=[${PID}]  (empty means the process is not alive)"

adb logcat -d > logcat.txt
echo "== logcat lines: $(wc -l < logcat.txt)"

echo "== FATAL EXCEPTION, ten lines either side"
grep -n -B 2 -A 10 "FATAL EXCEPTION" logcat.txt || echo "no FATAL EXCEPTION in logcat"

echo "== AndroidRuntime, roidnet, flutter, link and class errors"
grep -n -i -E "AndroidRuntime|roidnet|flutter|UnsatisfiedLink|ClassNotFound|dlopen|couldn't find|Fatal signal" logcat.txt | tail -150

echo "== process record"
adb shell dumpsys activity processes | grep -i -A 3 roidnet | head -40

echo "== activity manager"
adb shell dumpsys activity activities | grep -i -B 2 -A 6 roidnet | head -60

echo "== crash buffers"
adb logcat -d -b crash | tail -60

# The verdict, so a workflow can act on it: green means the app was still alive
# after the wait with nothing fatal in the log, red means it did not survive.
echo "== verdict"
if [ -n "${PID}" ] && ! grep -q "FATAL EXCEPTION" logcat.txt; then
  echo "VERDICT: alive (pid ${PID}) 20s after launch, no FATAL EXCEPTION in logcat"
  exit 0
fi
echo "VERDICT: the app did not survive launch - pid empty or a FATAL EXCEPTION in logcat"
exit 1
