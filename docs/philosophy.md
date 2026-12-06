Purse is a subproject of [Satchel], another backpack system designed to improve on Roblox's implementation. While both aim to be a backpack system, the design principles of each are different.

The basic distinction is that **Purse aims to be as close to the CoreGui as possible** while **Satchel aims to be an improvement over the CoreGui**.

  [Satchel]: https://satchel.luau.page

## Design Principles

* **As close to CoreGui as possible**: Purse aims to be as similar to Roblox's CoreGui as possible so players barely notice the difference
* **Sync with upstream**: We document changes and keep track of any deviations from the [CoreGui backpack upstream], which makes it easy to sync with upstream.
* **More APIs with documentation**: Purse includes additional APIs beyond what the CoreGui backpack provides, all [thoroughly documented](api-reference.md) for developers.

  [CoreGui backpack upstream]: https://github.com/MaximumADHD/Roblox-Client-Tracker/blob/HEAD/scripts/CoreScripts/Modules/BackpackScript.lua
