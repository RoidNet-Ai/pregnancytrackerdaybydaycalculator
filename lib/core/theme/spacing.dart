/// The gap scale, and the rule for using it.
///
/// A page where every gap is the same size has no groups: the eye cannot tell
/// which lines belong together, so the whole screen reads as one block and the
/// reader has to work out the structure sentence by sentence. Three sizes, and
/// nothing between them:
///
///   [gapS] inside a group. A heading and the line it introduces, two
///          paragraphs of the same thought, a label and its value.
///   [gapM] between items. One card and the next inside a section, one list
///          row and the next.
///   [gapL] between sections. The space that says the subject changed.
///
/// If two numbers are close enough that you cannot say at a glance which one
/// you are looking at, they are the same number and the rhythm is gone.
library;

/// Inside a group.
const double gapS = 10;

/// Between items in a section.
const double gapM = 18;

/// Between sections.
const double gapL = 34;
