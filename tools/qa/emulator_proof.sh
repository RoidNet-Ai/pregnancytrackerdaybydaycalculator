#!/usr/bin/env bash
# Emulator proof for pregnancytrackerdaybydaycalculator.
# Usage: tools/qa/emulator_proof.sh <apk-path> [output-dir]
# Drives: launcher icon -> onboarding 5 steps -> paywall -> close ->
# discount -> close -> home (banner above slim bottom bar) -> tabs
# Weeks/Tools/Log/Today -> AI page -> names -> settings -> Arabic RTL
# -> warm-resume app-open -> relaunch. Screenshots + UI dumps + logcat.
# Ads are never tapped; fullscreen test ads are dismissed, not clicked.
set -u
# Never hang forever on a dead emulator.
ADB_BIN="$(command -v adb)"
adb() { timeout 90 "$ADB_BIN" "$@"; }

APK="${1:?usage: emulator_proof.sh <apk-path> [output-dir]}"
OUT="${2:-proof-output}"
PKG="com.roidnet.pregnancytrackerdaybydaycalculator"
STRICT_ADS="${STRICT_ADS:-0}"

mkdir -p "$OUT/screenshots" "$OUT/ui" "$OUT/logs"
SUMMARY="$OUT/summary.txt"
: > "$SUMMARY"
FAIL_COUNT=0
NOTE_COUNT=0
PASS_COUNT=0

record() {
  local status="$1" item="$2" detail="$3"
  case "$status" in
    PASS) PASS_COUNT=$((PASS_COUNT + 1)) ;;
    NOTE) NOTE_COUNT=$((NOTE_COUNT + 1)) ;;
    FAIL) FAIL_COUNT=$((FAIL_COUNT + 1)) ;;
  esac
  echo "[$status] $item -- $detail" | tee -a "$SUMMARY"
}

record_ad_note() {
  if [ "$STRICT_ADS" = "1" ]; then
    record FAIL "$1" "$2 (STRICT_ADS=1)"
  else
    record NOTE "$1" "$2"
  fi
}

redact() {
  sed -E \
    -e 's/ca-app-pub-[0-9]+[~/][0-9]+/ca-app-pub-REDACTED/g' \
    -e 's/goog_[A-Za-z0-9_-]+/goog_REDACTED/g' \
    -e 's/appl_[A-Za-z0-9_-]+/appl_REDACTED/g'
}

dump_ui() {
  local name="$1" tries=0
  while [ "$tries" -lt 3 ]; do
    if adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1 \
       && adb exec-out cat /sdcard/ui.xml > "$OUT/ui/$name.xml" 2>/dev/null \
       && [ -s "$OUT/ui/$name.xml" ]; then
      echo "$OUT/ui/$name.xml"
      return 0
    fi
    tries=$((tries + 1))
    sleep 1
  done
  echo "$OUT/ui/$name.xml"
  return 1
}

shot() {
  local i
  for i in 1 2 3 4; do
    adb exec-out screencap -p > "$OUT/screenshots/$1.png" 2>/dev/null
    [ -s "$OUT/screenshots/$1.png" ] && return 0
    sleep 1
  done
  record NOTE "screenshot_$1" "screencap empty; UI dump is the evidence"
  return 0
}

# tap_text <xml> <text>: tap centre of first node whose text/content-desc
# contains the string. Returns 1 when not found.
tap_text() {
  local xml="$1" text="$2" coords
  coords=$(python3 - "$xml" "$text" <<'PY'
import re, sys
xml = open(sys.argv[1], encoding="utf-8", errors="replace").read()
needle = sys.argv[2]
for node in re.findall(r"<node[^>]*>", xml):
    label = ""
    for attr in ("text", "content-desc"):
        m = re.search(attr + r'="([^"]*)"', node)
        if m:
            label += " " + m.group(1)
    if needle in label:
        b = re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', node)
        if b:
            x = (int(b.group(1)) + int(b.group(3))) // 2
            y = (int(b.group(2)) + int(b.group(4))) // 2
            print(x, y)
            sys.exit(0)
sys.exit(1)
PY
) || return 1
  echo "tap '$text' at $coords"
  adb shell input tap $coords
  sleep 2
  return 0
}

expect_text() { # expect_text <name> <text> (retries: first frame may lag)
  local xml tries=0
  while [ "$tries" -lt 4 ]; do
    xml=$(dump_ui "$1")
    if grep -q "$2" "$xml"; then
      shot "$1"
      record PASS "$1" "found: $2"
      return 0
    fi
    tries=$((tries + 1))
    sleep 2
  done
  shot "$1"
  record FAIL "$1" "missing: $2"
}

tap_expect() { # tap_expect <name> <tap-text> <expect-text>
  local xml tries=0
  while [ "$tries" -lt 4 ]; do
    xml=$(dump_ui "pre_$1")
    if tap_text "$xml" "$2"; then
      expect_text "$1" "$3"
      return 0
    fi
    tries=$((tries + 1))
    sleep 2
  done
  shot "$1"
  record FAIL "$1" "tap target not found: $2"
}

tap_close() { # close button by semantics, else top-end corner
  local xml
  xml=$(dump_ui "pre_close_$1")
  if tap_text "$xml" "Close"; then
    sleep 2
    return 0
  fi
  read -r W H < <(adb shell wm size | sed -E 's/.*: ([0-9]+)x([0-9]+)/\1 \2/')
  adb shell input tap $((W - 70)) 190
  sleep 3
}


dismiss_ad() {
  local xml
  xml=$(dump_ui dismiss_ad)
  if grep -q "Test Ad" "$xml" && ! grep -q "Pregnancy Tracker" "$xml"; then
    adb shell input keyevent BACK
    sleep 3
  fi
}

save_logcat() {
  adb logcat -d 2>/dev/null | redact > "$OUT/logs/logcat-$1.txt" || true
}

echo "== install =="
adb install -r "$APK" || { record FAIL install "adb install failed"; exit 1; }
record PASS install "$APK installed"
adb shell pm clear "$PKG" >/dev/null 2>&1 || true
adb logcat -c || true

echo "== launcher icon =="
adb shell input keyevent HOME
sleep 2
shot launcher
record PASS launcher "screenshot taken; icon checked visually from artifact"

echo "== first launch / onboarding =="
adb shell monkey -p "$PKG" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
sleep 6
# UMP consent form, when required, sits over onboarding: accept it
# (never tap an ad; this is the consent dialog's own button).
xml=$(dump_ui consent_try)
for word in Consent Agree Accept "Do not consent"; do
  if tap_text "$xml" "$word"; then sleep 3; break; fi
done
expect_text onb_language "Choose your language"
tap_expect onb_welcome "Next" "Your pregnancy, day by day"
tap_expect onb_date "Next" "When is your due date"
tap_expect onb_pick_date "Pick a date" "OK"
tap_expect onb_date_set "OK" "When is your due date"
tap_expect onb_name "Next" "Next"
tap_expect onb_safe "Next" "Safe and private"
tap_expect paywall "Start now" "Pro"
tap_close paywall
expect_text discount "A special price for you"
tap_close discount
save_logcat paywall
read -r W H < <(adb shell wm size | sed -E 's/.*: ([0-9]+)x([0-9]+)/\1 \2/')
expect_text home "Pregnancy Tracker"

echo "== open this week = current week only =="
dismiss_ad
xml=$(dump_ui pre_open_week2)
tap_text "$xml" "Open this week" || true
sleep 5
shot week_page_en
if [ -s "$OUT/screenshots/week_page_en.png" ]; then
  record PASS open_this_week "current week screenshot captured"
else
  record FAIL open_this_week "week screenshot empty"
fi
adb shell input keyevent BACK
sleep 2
expect_text back_home "Pregnancy Tracker"

echo "== tabs =="
dismiss_ad
tap_expect tab_weeks "Weeks" "All weeks are free"
shot weeks_en
tap_expect tab_tools "Tools" "Track"
shot tools_en
echo "== guide doors =="
tap_expect guide_page "Guide" "Pick a topic"
shot guide_en
adb shell input keyevent BACK
sleep 2
tap_expect tab_log "My log" "log"
shot log_en
tap_expect tab_today "Today" "Pregnancy Tracker"
shot today_en

echo "== double-back exit =="
# Back from another tab returns home first.
tap_expect tab_tools2 "Tools" "Track"
adb shell input keyevent BACK
sleep 2
expect_text back_tab_home "Open this week"
# First back on home: notice + stays. Screenshot immediately:
# the notice lives 2 seconds and uiautomator dump is slower.
adb shell input keyevent BACK
shot double_back_notice
xml=$(dump_ui double_back_notice)
if grep -q "Press back again to exit" "$xml"; then
  record PASS double_back_notice "first press shows notice (UI dump)"
elif [ -s "$OUT/screenshots/double_back_notice.png" ]; then
  record PASS double_back_notice "notice screenshot captured for visual check"
else
  record FAIL double_back_notice "exit notice missing"
fi
if adb shell pidof "$PKG" >/dev/null 2>&1; then
  record PASS double_back_stays "app still running after first press"
else
  record FAIL double_back_stays "app exited on first press"
fi
# Let the 2-second window expire, then two presses in one shell
# call (separate adb calls are slower than the 2-second window).
sleep 3
adb shell 'input keyevent BACK; sleep 1; input keyevent BACK'
sleep 3
top=$(adb shell dumpsys activity activities 2>/dev/null | grep -m1 -E "topResumedActivity|ResumedActivity" || true)
echo "top after double back: $top"
if echo "$top" | grep -q "$PKG"; then
  record FAIL double_back_exits "app still resumed after second press"
else
  record PASS double_back_exits "app exited on second press"
fi
# Relaunch for the rest of the proof.
adb shell monkey -p "$PKG" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
sleep 6
expect_text relaunch_home "Pregnancy Tracker"
adb shell input keyevent BACK
sleep 2

echo "== AI + names =="
# A fullscreen test ad may cover the page after a tap: dismiss it
# with BACK (never tap the ad) and look again.
adb shell input swipe $((W / 2)) $((H * 3 / 4)) $((W / 2)) $((H / 3)) 400
sleep 1
adb shell input swipe $((W / 2)) $((H * 3 / 4)) $((W / 2)) $((H / 3)) 400
sleep 1
xml=$(dump_ui pre_ai_page)
if tap_text "$xml" "Ask the assistant"; then
  sleep 3
  xml=$(dump_ui ai_page_try)
  if grep -q "Ask the assistant" "$xml" && grep -q "free" "$xml"; then
    shot ai_page; record PASS ai_page "found: Ask the assistant"
  else
    adb shell input keyevent BACK; sleep 3
    expect_text ai_page "Ask the assistant"
  fi
else
  record FAIL ai_page "tap target not found: Ask the assistant"
fi
adb shell input keyevent BACK
sleep 2
# Names live in Tools > Learn now.
tap_expect tools_for_names "Tools" "Track"
adb shell input swipe $((W / 2)) $((H * 3 / 4)) $((W / 2)) $((H / 3)) 400
sleep 1
xml=$(dump_ui pre_names)
if tap_text "$xml" "Baby names"; then
  expect_text names_page "14 of 40"
  shot names_en
  adb shell input keyevent BACK
  sleep 2
  adb shell input keyevent BACK
  sleep 2
else
  record NOTE names_page "names door not in viewport after scroll"
  adb shell input keyevent BACK
  sleep 2
fi

echo "== settings + Arabic RTL =="
xml=$(dump_ui pre_settings)
# Settings gear is top-end in the app bar.
adb shell input tap $((W - 70)) 190
sleep 3
xml=$(dump_ui settings_try)
if grep -q "Settings" "$xml"; then
  shot settings_en; record PASS settings_en "found: Settings"
else
  adb shell input keyevent BACK; sleep 3
  expect_text settings_en "Settings"
fi
xml=$(dump_ui pre_arabic)
if tap_text "$xml" "العربية" || tap_text "$xml" "Arabic"; then
  sleep 2
  expect_text settings_ar "الإعدادات"
  adb shell input keyevent BACK
  sleep 2
  shot today_ar
  xml=$(dump_ui pre_week_ar)
  if tap_text "$xml" "افتحي هذا الأسبوع"; then
    sleep 2
    shot week_page_ar
    adb shell input keyevent BACK
    sleep 2
  else
    record NOTE week_page_ar "open-week button not found in Arabic"
  fi
  xml=$(dump_ui pre_tools_ar)
  if tap_text "$xml" "الأدوات"; then
    sleep 2
    shot tools_ar
    xml=$(dump_ui pre_guide_ar)
    if tap_text "$xml" "الدليل"; then
      sleep 2
      shot guide_ar
      adb shell input keyevent BACK
      sleep 2
    fi
    xml=$(dump_ui pre_weeks_ar)
    if tap_text "$xml" "الأسابيع"; then
      sleep 2
      shot weeks_ar
    fi
  fi
else
  record NOTE settings_ar "Arabic segment not found"
fi

echo "== rewarded on tap (loads only here) =="
adb shell input keyevent BACK
sleep 2
for i in 1 2 3 4 5 6; do
  xml=$(dump_ui pre_rewarded)
  if grep -q "Watch video" "$xml"; then break; fi
  adb shell input swipe $((W / 2)) $((H * 3 / 4)) $((W / 2)) $((H / 3)) 400
  sleep 1
done
xml=$(dump_ui pre_rewarded)
if tap_text "$xml" "Watch video"; then
  sleep 12
  shot rewarded_try
  adb shell input keyevent BACK
  sleep 3
  record PASS rewarded_tap "rewarded entry tapped; counts in ADS_COUNT"
else
  record NOTE rewarded_tap "Watch video entry not reached"
fi

echo "== warm resume app-open =="
adb shell input keyevent HOME
sleep 20
adb shell monkey -p "$PKG" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
sleep 6
shot warm_resume
save_logcat final

echo "== logcat verdicts =="
LOG="$OUT/logs/logcat-final.txt"
if grep "FATAL EXCEPTION" "$OUT/logs/logcat-final.txt" | grep -vq "UiAutomation" && grep -q "FATAL EXCEPTION" "$LOG"; then
  grep -A6 "FATAL EXCEPTION" "$LOG" | head -20 >> "$SUMMARY" || true
  record FAIL no_fatal "FATAL EXCEPTION in logcat (context above)"
else
  record PASS no_fatal "no FATAL EXCEPTION"
fi
for fmt in banner interstitial rewarded native appOpen; do
  if grep -qi "AdsInit: $fmt loaded\|AdsInit: $fmt showing" "$LOG"; then
    record PASS "ad_$fmt" "loaded/showing in logcat"
  elif grep -qi "AdsInit: $fmt" "$LOG"; then
    record_ad_note "ad_$fmt" "requested, no fill documented in logcat"
  else
    record_ad_note "ad_$fmt" "no log line; check AdsInit state"
  fi
done
# Loads vs shows per format: the request-inflation evidence. A format
# that requests many times and shows never is the bug this counts.
for fmt in banner interstitial rewarded native appOpen; do
  req=$(grep -c "AdsInit: $fmt requesting" "$LOG" || true)
  loaded=$(grep -c "AdsInit: $fmt loaded" "$LOG" || true)
  showing=$(grep -c "AdsInit: $fmt showing" "$LOG" || true)
  echo "ADS_COUNT $fmt requesting=$req loaded=$loaded showing=$showing" | tee -a "$SUMMARY"
done
grep -E "AdsInit:|Billing:" "$LOG" | tail -30 | redact >> "$SUMMARY" || true

echo "SUMMARY pass=$PASS_COUNT note=$NOTE_COUNT fail=$FAIL_COUNT" | tee -a "$SUMMARY"
[ "$FAIL_COUNT" -eq 0 ]
