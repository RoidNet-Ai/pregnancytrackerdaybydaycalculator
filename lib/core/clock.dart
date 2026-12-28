/// The app's clock, in one place so a test can hold it still.
///
/// The report and the clinic sheet print the day they were prepared, which is
/// right: a sheet handed to a midwife should say when it was made. But a
/// captured frame of either page then carries that date, so a harness that
/// renders on two different days writes two different pictures, and the
/// manifest check fails for a reason that has nothing to do with the app.
///
/// Nothing in the app changes this. It is DateTime.now until a test sets it,
/// and the test puts it back.
DateTime Function() appNow = DateTime.now;
