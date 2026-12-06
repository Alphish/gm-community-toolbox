[Home](/README.md) > [Community Toolbox Reference](/Docs/Reference/Reference.md) > [Array utilities](/Docs/Reference/Groups/ArrayUtils.md) > [Number array statistics](/Docs/Reference/Groups/ArrayUtils_Maths.md)

# array_argmin

[Go to source](/Community%20Toolbox/scripts/utils_CommunityToolboxArray/utils_CommunityToolboxArray.gml#L397)

Returns the index position whose value is the lowest when passed to the given function, from the array or its subsection. If the array/subsection is empty, -1 is returned.

###### Arguments

| Argument | Type | Usage | Description |
|:---:|:---:|:---:|:---|
| **array** | **`Array<Any*>`** | **Required** | The array to get the minimum value of. |
| **func** | **`Function`** | **Required** | The function to apply to each value. |
| **offset** | **`Real`** | Default: `0` | The starting index of the subsection (for a negative offset, it will count from array end). |
| **length** | **`Real`** | Default: `undefined` | The length of the subsection (for a negative length, it will count backwards from the offset position). |

###### Returns
**`Real`**

### Example

The following code finds the index position of the hero with the lowest level in the party:

```gml
var _heroes = [
    { name: "Alice", level: 14, gold: 165 },
    { name: "Bob", level: 16, gold: 546 },
    { name: "Charlie", level: 9, gold: 1753 },
    ];
var _min_level_hero_pos = array_argmin(_levels, function(_char) { return _char.level; });
show_debug_message(_min_level_hero_pos);
```

