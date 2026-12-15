Fixed row text overlap in the Auction House buys window (#6506).

Explicitly set the row width and each row's `Title`, `Why`, and `Price` text widths before populating text and reading `GetStringHeight()` in `addon/Polestar/UI/AuctionBuys.lua`, so multi-line explanations and price estimates measure accurately on first layout instead of overlapping subsequent rows.
