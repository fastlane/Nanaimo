# Nanaimo Changelog

After 0.4.0, `rake version_bump` writes the entries from the pull request titles.


## 0.5.1 (2027-01-01)

* Read projects whose opening brace is missing, as Xcode does ([#99](https://github.com/fastlane/Nanaimo/pull/99)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Write line breaks in `productSettingsXML` as Xcode does ([#100](https://github.com/fastlane/Nanaimo/pull/100)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Add AGENTS.md with the checks and rules for contributors ([#101](https://github.com/fastlane/Nanaimo/pull/101)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))


## 0.5.0 (2026-12-31)

* Write the release notes from pull request titles ([#96](https://github.com/fastlane/Nanaimo/pull/96)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* [ci] publish: tag without a v, and create the GitHub release ([#95](https://github.com/fastlane/Nanaimo/pull/95)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* [ci] publish: remove the step that fails without a tracked .bundle/config ([#94](https://github.com/fastlane/Nanaimo/pull/94)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* [ci] test Ruby 4.1 ([#93](https://github.com/fastlane/Nanaimo/pull/93)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Bump ruby/setup-ruby from 1.348.0 to 1.349.0 ([#92](https://github.com/fastlane/Nanaimo/pull/92)) via dependabot[bot] ([@dependabot[bot]](https://github.com/apps/dependabot))
* Write `*/` in an annotation as `(*)/`, as Xcode does ([#75](https://github.com/fastlane/Nanaimo/pull/75)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Write to an IO output in one write, and find comment ends with byteindex ([#87](https://github.com/fastlane/Nanaimo/pull/87)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* [ci] test Ruby 4.1.0-preview2, without letting it fail the run ([#89](https://github.com/fastlane/Nanaimo/pull/89)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Fix the round-trip spec on master: one-line root group in RelativePathLists70 ([#91](https://github.com/fastlane/Nanaimo/pull/91)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Write attributesByRelativePath and platformFiltersByRelativePath lists on one line from objectVersion 77 ([#78](https://github.com/fastlane/Nanaimo/pull/78)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Detect binary plists that are not valid UTF-8 ([#73](https://github.com/fastlane/Nanaimo/pull/73)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Bump ruby/setup-ruby from 1.346.0 to 1.348.0 ([#90](https://github.com/fastlane/Nanaimo/pull/90)) via dependabot[bot] ([@dependabot[bot]](https://github.com/apps/dependabot))
* Bump rexml from 3.2.5 to 3.4.7 ([#88](https://github.com/fastlane/Nanaimo/pull/88)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Write synchronized root groups on one line below objectVersion 77 ([#77](https://github.com/fastlane/Nanaimo/pull/77)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Optimize parsing and writing ([#68](https://github.com/fastlane/Nanaimo/pull/68)) via Samuel Giddins ([@segiddins](https://github.com/segiddins))
* build: support publishing via CI ([#84](https://github.com/fastlane/Nanaimo/pull/84)) via Connor Tumbleson ([@iBotPeaches](https://github.com/iBotPeaches))
* chore: rename to fastlane org ([#86](https://github.com/fastlane/Nanaimo/pull/86)) via Connor Tumbleson ([@iBotPeaches](https://github.com/iBotPeaches))
* chore: ignore .idea folder ([#85](https://github.com/fastlane/Nanaimo/pull/85)) via Connor Tumbleson ([@iBotPeaches](https://github.com/iBotPeaches))
* Bump ruby/setup-ruby from 1.343.0 to 1.346.0 ([#83](https://github.com/fastlane/Nanaimo/pull/83)) via dependabot[bot] ([@dependabot[bot]](https://github.com/apps/dependabot))
* Bump ruby/setup-ruby from 1.338.0 to 1.343.0 ([#81](https://github.com/fastlane/Nanaimo/pull/81)) via Jerome Lacoste ([@dependabot[bot]](https://github.com/apps/dependabot))
* Bump actions/setup-java from 6.2.0 to 6.3.0 ([#80](https://github.com/fastlane/Nanaimo/pull/80)) via dependabot[bot] ([@dependabot[bot]](https://github.com/apps/dependabot))
* Pin workflow actions to commit SHAs and make the token read-only ([#72](https://github.com/fastlane/Nanaimo/pull/72)) via Eric Amorde ([@lacostej](https://github.com/lacostej))
* Run CI on JRuby 9.2.21.0, the last 9.2 release ([#79](https://github.com/fastlane/Nanaimo/pull/79)) via Eric Amorde ([@lacostej](https://github.com/lacostej))
* Raise a ParseError when a dictionary key is not a string ([#76](https://github.com/fastlane/Nanaimo/pull/76)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Fix ASCII reader/writer, escape decoding, and XML writer correctness bugs ([#70](https://github.com/fastlane/Nanaimo/pull/70)) via Samuel Giddins ([@segiddins](https://github.com/segiddins))
  * Reading: reject arrays and dictionaries that aren't closed; decode octal escapes and UTF-16 surrogate pairs correctly; accept multiline hex data, empty block comments and escaped newlines
  * Writing: quote strings that start like a comment; keep carriage returns in XML; write XML dates in UTC; no longer need the base64 gem
* Pass a Plist to Writer in the README example ([#74](https://github.com/fastlane/Nanaimo/pull/74)) via Jerome Lacoste ([@lacostej](https://github.com/lacostej))
* Run CI on current Rubies ([#69](https://github.com/fastlane/Nanaimo/pull/69)) via Samuel Giddins ([@segiddins](https://github.com/segiddins))
* Merge 0-4 stable ([#66](https://github.com/fastlane/Nanaimo/pull/66)) via Eric Amorde ([@amorde](https://github.com/amorde))


## 0.4.0 (2024-10-03)

##### Enhancements

* Allow dollar sign characters ($) in unquoted strings.  
  [arthuralee](https://github.com/arthuralee)
  [#58](https://github.com/CocoaPods/Nanaimo/pull/58)  

##### Bug Fixes

* None.  


## 0.3.0 (2020-07-17)

##### Enhancements

* None.  

##### Bug Fixes

* None.  


## 0.2.6 (2018-07-01)

##### Enhancements

* None.  

##### Bug Fixes

* Fix parse errors crashing when attempting to show context when the error
  occurs on the first character in the plist.  
  [Samuel Giddins](https://github.com/segiddins)


## 0.2.5 (2018-04-04)

##### Enhancements

* None.  

##### Bug Fixes

* Fix parsing arrays that contain a comment after a trailing comma.  
  [Samuel Giddins](https://github.com/segiddins)
  [#26](https://github.com/CocoaPods/Nanaimo/issues/26)


## 0.2.4 (2018-03-22)

##### Enhancements

* Enable frozen string literals to improve performance.  
  [Samuel Giddins](https://github.com/segiddins)

##### Bug Fixes

* None.  


## 0.2.3 (2016-11-30)

##### Enhancements

* None.  

##### Bug Fixes

* Quote the empty string `nil` is implicitly written as in non-strict mode.  
  [Samuel Giddins](https://github.com/segiddins)
  [Xcodeproj#453](https://github.com/CocoaPods/Xcodeproj/issues/453)


## 0.2.2 (2016-11-04)

##### Enhancements

* None.  

##### Bug Fixes

* Fix extraneously escaping single quotes when writing quoted strings.  
  [Samuel Giddins](https://github.com/segiddins)

* Properly align the `^` in parse error messages when the line with the syntax
  error contains tabs.  
  [Samuel Giddins](https://github.com/segiddins)


## 0.2.1 (2016-11-03)

##### Enhancements

* None.  

##### Bug Fixes

* Fix reading all supported characters in unquoted strings.  
  [Samuel Giddins](https://github.com/segiddins)
  [#13](https://github.com/CocoaPods/Nanaimo/issues/13)


## 0.2.0 (2016-11-02)

##### Enhancements

* Add context to parse errors.  
  [Samuel Giddins](https://github.com/segiddins)
  [#5](https://github.com/CocoaPods/Nanaimo/issues/5)

* Allow disabling 'strict' mode when writing plists, allowing unknown object
  types to be serialized as their string representations.  
  [Samuel Giddins](https://github.com/segiddins)

##### Bug Fixes

* None.  


## 0.1.4 (2016-11-01)

##### Enhancements

* None.  

##### Bug Fixes

* Allow reading unquoted strings that contain `-`.  
  [Samuel Giddins](https://github.com/segiddins)
  [Xcodeproj#438](https://github.com/CocoaPods/Xcodeproj/issues/438)


## 0.1.3 (2016-11-01)

##### Enhancements

* None.  

##### Bug Fixes

* Fix unquoting a sequence of backslashes.  
  [Samuel Giddins](https://github.com/segiddins)
  [CocoaPods#6108](https://github.com/CocoaPods/CocoaPods/issues/6108)


## 0.1.2 (2016-10-29)

##### Enhancements

* None.  

##### Bug Fixes

* Add support for unquoted strings that contain a `$`.  
  [Danielle Tomlinson](https://github.com/dantoml)
  [CocoaPods#6101](https://github.com/CocoaPods/CocoaPods/issues/6101)


## 0.1.1 (2016-10-28)

##### Enhancements

* None.  

##### Bug Fixes

* Ensure all required classes are required before being used.  
  [Samuel Giddins](https://github.com/segiddins)
  [Xcodeproj#435](https://github.com/CocoaPods/Xcodeproj/issues/435)


## 0.1.0 (2016-10-21)

##### Enhancements

* Initial implementation.  
  [Samuel Giddins](https://github.com/segiddins)
