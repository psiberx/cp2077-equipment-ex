module EquipmentEx

// The defaults are EQ-EX's own behaviour; extend and pass to OutfitSystem.RegisterPolicy(), the last registered wins
public class OutfitPolicy {
    // Same ID allows, another copy of the record swaps, ItemID.None() refuses
    public func ResolveItem(itemID: ItemID, slotID: TweakDBID) -> ItemID = itemID;

    // False stops EquipItem(recordID) from giving the player the item
    public func CanGiveItem(recordID: TweakDBID) -> Bool = true;

    // True keeps the vanilla Outfit item on (hidden) instead of deactivating
    public func KeepsOutfitArea(itemID: ItemID) -> Bool = false;

    // True hides the wardrobe buttons in the inventory hub and outfit slot screens
    public func HidesWardrobeButtons() -> Bool = false;

    // True hides the item source button in the wardrobe
    public func HidesItemSourceButton() -> Bool = false;

    // False hides the item from the wardrobe grid, call WardrobeScreenController.RefreshItemVisibility() when it changes
    public func ShowsWardrobeItem(itemID: ItemID) -> Bool = true;

    // Called once per wardrobe screen, lets a mod add its own controls to the grid header
    public func ExtendWardrobeHeader(screen: wref<WardrobeScreenController>, header: wref<inkCompoundWidget>) {}
}
