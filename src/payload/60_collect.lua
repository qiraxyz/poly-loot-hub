-- 60_collect: item database and auto-collect logic
local y,z,q,H,R,g,h,u,J,O do
local c=((
function()
local c={}
local I,E,Y,F,b,d,o,V,X do
local f=("WorldBits")
local D=("wbId")
local M=("(no items seen yet)")I={{id =("HealthPotion");
[("name")]=("Health Potion");
[("kind")]=("Consumable");
[("rarity")]=("Rare")},{id =("Apple");
[("name")]=("Apple");
[("kind")]=("Consumable"),rarity =("Common")};
{id =("GoldenApple"),name =("Golden Apple"),kind =("Consumable");
[("rarity")]=("Epic")},{id =("Milk"),name =("Milk"),kind =("Consumable");
[("rarity")]=("Common")};
{id =("Egg"),name =("Egg");
[("kind")]=("Consumable"),rarity =("Common")};
{id =("ClothFabric"),name =("Cloth Fabric"),kind =("Material"),rarity =("Common")},{id =("Bone");
[("name")]=("Bone"),kind =("Material");
[("rarity")]=("Rare")},{id =("LegendaryShard");
[("name")]=("Legendary Shard"),kind =("Material"),rarity =("Legendary")},{id =("GodlyShard");
[("name")]=("Godly Shard");
[("kind")]=("Material"),rarity =("Godly")};
{id =("Cobweb"),name =("Cobweb");
[("kind")]=("Material"),rarity =("Rare")};
{id =("RiftKey");
[("name")]=("Rift Key");
[("kind")]=("Material");
[("rarity")]=("Legendary")};
{id =("WeaponTierScroll");
[("name")]=("Weapon Tier Scroll"),kind =("Material"),rarity =("Epic")},{id =("ArmourTierScroll");
[("name")]=("Armor Tier Scroll"),kind =("Material");
[("rarity")]=("Epic")},{id =("MountTierScroll");
[("name")]=("Mount Tier Scroll");
[("kind")]=("Material"),rarity =("Epic")},{id =("AbilityRune");
[("name")]=("Ability Rune"),kind =("Material"),rarity =("Godly")};
{id =("Poison1Book");
[("name")]=("Poison I Enchant"),kind =("Material");
[("rarity")]=("Legendary")};
{id =("Poison2Book");
[("name")]=("Poison II Enchant"),kind =("Material");
[("rarity")]=("Godly")};
{id =("StarfallBook");
[("name")]=("Starfall Enchant");
[("kind")]=("Material");
[("rarity")]=("Godly")};
{id =("VoodooHexBook");
[("name")]=("Voodoo Hex Enchant");
[("kind")]=("Material"),rarity =("Godly")},{id =("ReapersTollBook");
[("name")]=("Reaper's Toll Enchant"),kind =("Material"),rarity =("Secret")},{id =("Chicken Crown");
[("name")]=("Chicken Crown"),kind =("Armor"),rarity =("Godly")},{id =("Leather Helmet");
[("name")]=("Leather Helmet"),kind =("Armor");
[("rarity")]=("Common")};
{id =("Leather Leggings"),name =("Leather Leggings"),kind =("Armor");
[("rarity")]=("Common")},{id =("Leather Boots"),name =("Leather Boots");
[("kind")]=("Armor");
[("rarity")]=("Common")};
{id =("Leather ChestPlate");
[("name")]=("Leather ChestPlate");
[("kind")]=("Armor"),rarity =("Common")};
{id =("Iron Helmet");
[("name")]=("Iron Helmet"),kind =("Armor"),rarity =("Rare")},{id =("Iron Leggings"),name =("Iron Leggings"),kind =("Armor");
[("rarity")]=("Rare")};
{id =("Iron Boots");
[("name")]=("Iron Boots");
[("kind")]=("Armor"),rarity =("Rare")},{id =("Iron ChestPlate");
[("name")]=("Iron ChestPlate"),kind =("Armor");
[("rarity")]=("Rare")};
{id =("Gold Helmet"),name =("Gold Helmet");
[("kind")]=("Armor"),rarity =("Rare")};
{id =("Gold Leggings"),name =("Gold Leggings");
[("kind")]=("Armor"),rarity =("Rare")},{id =("Gold Boots");
[("name")]=("Gold Boots");
[("kind")]=("Armor");
[("rarity")]=("Rare")},{id =("Gold ChestPlate");
[("name")]=("Gold ChestPlate");
[("kind")]=("Armor"),rarity =("Rare")},{id =("Rune Helmet");
[("name")]=("Rune Helmet"),kind =("Armor");
[("rarity")]=("Epic")};
{id =("Rune Leggings"),name =("Rune Leggings");
[("kind")]=("Armor"),rarity =("Epic")},{id =("Rune Boots");
[("name")]=("Rune Boots"),kind =("Armor");
[("rarity")]=("Epic")},{id =("Rune ChestPlate");
[("name")]=("Rune ChestPlate");
[("kind")]=("Armor"),rarity =("Epic")},{id =("Spider ChestPlate"),name =("Spider ChestPlate");
[("kind")]=("Armor"),rarity =("Legendary")},{id =("Spider Helmet");
[("name")]=("Spider Helmet");
[("kind")]=("Armor"),rarity =("Legendary")};
{id =("Spider Leggings");
[("name")]=("Spider Leggings"),kind =("Armor"),rarity =("Legendary")},{id =("Spider Boots");
[("name")]=("Spider Boots");
[("kind")]=("Armor"),rarity =("Legendary")};
{id =("Jungle Helmet"),name =("Jungle Helmet"),kind =("Armor");
[("rarity")]=("Epic")},{id =("Jungle ChestPlate");
[("name")]=("Jungle ChestPlate"),kind =("Armor"),rarity =("Epic")};
{id =("Jungle Leggings");
[("name")]=("Jungle Leggings");
[("kind")]=("Armor"),rarity =("Epic")},{id =("Jungle Boots");
[("name")]=("Jungle Boots");
[("kind")]=("Armor"),rarity =("Epic")};
{id =("Cobra Helmet");
[("name")]=("Cobra Helmet"),kind =("Armor");
[("rarity")]=("Legendary")},{id =("Cobra ChestPlate"),name =("Cobra ChestPlate");
[("kind")]=("Armor"),rarity =("Legendary")};
{id =("Cobra Leggings"),name =("Cobra Leggings"),kind =("Armor");
[("rarity")]=("Legendary")};
{id =("Cobra Boots"),name =("Cobra Boots"),kind =("Armor"),rarity =("Legendary")},{id =("Soul Helmet"),name =("Soul Helmet"),kind =("Armor"),rarity =("Legendary")},{id =("Soul ChestPlate"),name =("Soul ChestPlate");
[("kind")]=("Armor"),rarity =("Legendary")},{id =("Soul Leggings");
[("name")]=("Soul Leggings"),kind =("Armor"),rarity =("Legendary")},{id =("Soul Boots");
[("name")]=("Soul Boots");
[("kind")]=("Armor");
[("rarity")]=("Legendary")};
{id =("Emerald Helmet");
[("name")]=("Emerald Helmet");
[("kind")]=("Armor"),rarity =("Rare")};
{id =("Emerald ChestPlate");
[("name")]=("Emerald ChestPlate");
[("kind")]=("Armor");
[("rarity")]=("Rare")},{id =("Emerald Leggings");
[("name")]=("Emerald Leggings");
[("kind")]=("Armor"),rarity =("Rare")};
{id =("Emerald Boots");
[("name")]=("Emerald Boots");
[("kind")]=("Armor"),rarity =("Rare")},{id =("Cursed Helmet"),name =("Cursed Helmet");
[("kind")]=("Armor");
[("rarity")]=("Legendary")},{id =("Cursed ChestPlate");
[("name")]=("Cursed ChestPlate"),kind =("Armor");
[("rarity")]=("Legendary")};
{id =("Cursed Leggings");
[("name")]=("Cursed Leggings"),kind =("Armor"),rarity =("Legendary")};
{id =("Cursed Boots");
[("name")]=("Cursed Boots");
[("kind")]=("Armor"),rarity =("Legendary")},{id =("Dark Helmet");
[("name")]=("Dark Helmet"),kind =("Armor");
[("rarity")]=("Epic")};
{id =("Dark ChestPlate"),name =("Dark ChestPlate"),kind =("Armor"),rarity =("Epic")};
{id =("Dark Leggings");
[("name")]=("Dark Leggings");
[("kind")]=("Armor");
[("rarity")]=("Epic")};
{id =("Dark Boots");
[("name")]=("Dark Boots"),kind =("Armor"),rarity =("Epic")},{id =("Diamond Helmet");
[("name")]=("Diamond Helmet");
[("kind")]=("Armor"),rarity =("Rare")};
{id =("Diamond ChestPlate"),name =("Diamond ChestPlate");
[("kind")]=("Armor");
[("rarity")]=("Rare")},{id =("Diamond Leggings");
[("name")]=("Diamond Leggings");
[("kind")]=("Armor"),rarity =("Rare")};
{id =("Diamond Boots"),name =("Diamond Boots");
[("kind")]=("Armor");
[("rarity")]=("Rare")},{id =("Vampire Bat Helmet");
[("name")]=("Vampire Bat Helmet"),kind =("Armor");
[("rarity")]=("Godly")};
{id =("Vampire Bat ChestPlate"),name =("Vampire Bat ChestPlate");
[("kind")]=("Armor"),rarity =("Godly")},{id =("Vampire Bat Leggings"),name =("Vampire Bat Leggings"),kind =("Armor");
[("rarity")]=("Godly")};
{id =("Vampire Bat Boots"),name =("Vampire Bat Boots"),kind =("Armor");
[("rarity")]=("Godly")};
{id =("PumpkinChest");
[("name")]=("Pumpkin Chest");
[("kind")]=("Chest"),rarity =("Godly")};
{id =("Diamond Sword"),name =("Diamond Sword");
[("kind")]=("Weapon");
[("rarity")]=("Rare");
[("wtype")]=("Sword")},{id =("Jungle Great Sword"),name =("Jungle Great Sword"),kind =("Weapon");
[("rarity")]=("Epic"),wtype =("GreatSword")},{id =("Jungle Hammer"),name =("Jungle Hammer"),kind =("Weapon"),rarity =("Epic"),wtype =("Hammer")};
{id =("Cobra Spear");
[("name")]=("Cobra Spear"),kind =("Weapon");
[("rarity")]=("Legendary");
[("wtype")]=("Spear")},{id =("Emerald Hammer"),name =("Emerald Hammer"),kind =("Weapon"),rarity =("Rare"),wtype =("Hammer")};
{id =("Cursed Sword");
[("name")]=("Cursed Sword");
[("kind")]=("Weapon"),rarity =("Legendary"),wtype =("Sword")};
{id =("Cursed Greataxe"),name =("Cursed Greataxe");
[("kind")]=("Weapon");
[("rarity")]=("Legendary");
[("wtype")]=("GreatAxe")},{id =("Dark Dagger"),name =("Dark Dagger");
[("kind")]=("Weapon");
[("rarity")]=("Epic"),wtype =("Dagger")};
{id =("Dark Axe"),name =("Dark Axe"),kind =("Weapon");
[("rarity")]=("Epic");
[("wtype")]=("Axe")};
{id =("Cobra Twinblade Axe"),name =("Cobra Twinblade Axe"),kind =("Weapon");
[("rarity")]=("Godly"),wtype =("TwinbladeAxe")},{id =("Basic Katana"),name =("Basic Katana"),kind =("Weapon"),rarity =("Common"),wtype =("Katana")};
{id =("Basic Dagger"),name =("Basic Dagger");
[("kind")]=("Weapon");
[("rarity")]=("Common");
[("wtype")]=("Dagger")},{id =("Basic Axe");
[("name")]=("Basic Axe"),kind =("Weapon");
[("rarity")]=("Common");
[("wtype")]=("Axe")};
{id =("Basic Great Axe");
[("name")]=("Basic Great Axe");
[("kind")]=("Weapon"),rarity =("Common"),wtype =("GreatAxe")},{id =("Basic Great Sword"),name =("Basic Great Sword");
[("kind")]=("Weapon");
[("rarity")]=("Common");
[("wtype")]=("GreatSword")};
{id =("Basic Hammer");
[("name")]=("Basic Hammer");
[("kind")]=("Weapon"),rarity =("Common"),wtype =("Hammer")},{id =("Basic Scythe");
[("name")]=("Basic Scythe");
[("kind")]=("Weapon"),rarity =("Common");
[("wtype")]=("Scythe")};
{id =("Basic Spear");
[("name")]=("Basic Spear"),kind =("Weapon"),rarity =("Common");
[("wtype")]=("Spear")};
{id =("Basic Twinblade Axe"),name =("Basic Twinblade Axe"),kind =("Weapon");
[("rarity")]=("Common"),wtype =("TwinbladeAxe")},{id =("Rune Sword"),name =("Rune Sword");
[("kind")]=("Weapon");
[("rarity")]=("Rare");
[("wtype")]=("Sword")};
{id =("Amethyst Sword"),name =("Amethyst Sword");
[("kind")]=("Weapon"),rarity =("Legendary");
[("wtype")]=("Sword")},{id =("Phantom Katana");
[("name")]=("Phantom Katana");
[("kind")]=("Weapon"),rarity =("Epic");
[("wtype")]=("Katana")},{id =("Rune Greatsword"),name =("Rune Greatsword"),kind =("Weapon");
[("rarity")]=("Epic");
[("wtype")]=("GreatSword")},{id =("Venom Dagger"),name =("Venom Dagger"),kind =("Weapon"),rarity =("Epic");
[("wtype")]=("Dagger")};
{id =("Spider Dagger"),name =("Spider Dagger"),kind =("Weapon");
[("rarity")]=("Legendary");
[("wtype")]=("Dagger")},{id =("Primal Axe");
[("name")]=("Primal Axe"),kind =("Weapon"),rarity =("Common"),wtype =("Axe")};
{id =("Royal Axe"),name =("Royal Axe"),kind =("Weapon"),rarity =("Legendary"),wtype =("GreatAxe")},{id =("Quartz Hammer"),name =("Quartz Hammer"),kind =("Weapon"),rarity =("Rare");
[("wtype")]=("Hammer")};
{id =("Potion Spear"),name =("Potion Spear"),kind =("Weapon");
[("rarity")]=("Epic");
[("wtype")]=("Spear")},{id =("Hunter Spear");
[("name")]=("Hunter Spear"),kind =("Weapon"),rarity =("Rare"),wtype =("Spear")};
{id =("Bat Greataxe"),name =("Bat Greataxe");
[("kind")]=("Weapon"),rarity =("Godly");
[("wtype")]=("GreatAxe")};
{id =("Bat Bow"),name =("Bat Bow"),kind =("Weapon"),rarity =("Secret"),wtype =("Bow")};
{id =("Bat Striker");
[("name")]=("Bat Striker");
[("kind")]=("Weapon");
[("rarity")]=("Unknown");
[("wtype")]=("Sword")};
{id =("Soul Scythe"),name =("Soul Scythe"),kind =("Weapon"),rarity =("Godly"),wtype =("Scythe")};
{id =("Shadow Katana");
[("name")]=("Shadow Katana");
[("kind")]=("Weapon"),rarity =("Secret"),wtype =("Katana")},{id =("Coffin Blade"),name =("Coffin Blade");
[("kind")]=("Weapon");
[("rarity")]=("Godly"),wtype =("GreatSword")};
{id =("Release Helmet");
[("name")]=("Release Helmet");
[("kind")]=("Armor");
[("rarity")]=("Secret")},{id =("Crystal Helmet"),name =("Crystal Helmet");
[("kind")]=("Armor");
[("rarity")]=("Legendary")};
{id =("Crystal ChestPlate");
[("name")]=("Crystal ChestPlate");
[("kind")]=("Armor");
[("rarity")]=("Legendary")};
{id =("Crystal Leggings");
[("name")]=("Crystal Leggings");
[("kind")]=("Armor"),rarity =("Legendary")};
{id =("Crystal Boots"),name =("Crystal Boots"),kind =("Armor"),rarity =("Legendary")},{id =("Ruby Helmet"),name =("Ruby Helmet"),kind =("Armor");
[("rarity")]=("Rare")};
{id =("Ruby ChestPlate");
[("name")]=("Ruby ChestPlate"),kind =("Armor"),rarity =("Rare")},{id =("Ruby Leggings");
[("name")]=("Ruby Leggings");
[("kind")]=("Armor");
[("rarity")]=("Rare")};
{id =("Ruby Boots");
[("name")]=("Ruby Boots"),kind =("Armor");
[("rarity")]=("Rare")};
{id =("Sea Helmet");
[("name")]=("Sea Helmet");
[("kind")]=("Armor"),rarity =("Epic")},{id =("Sea ChestPlate");
[("name")]=("Sea ChestPlate");
[("kind")]=("Armor");
[("rarity")]=("Epic")};
{id =("Sea Leggings"),name =("Sea Leggings");
[("kind")]=("Armor");
[("rarity")]=("Epic")};
{id =("Sea Boots"),name =("Sea Boots"),kind =("Armor");
[("rarity")]=("Epic")};
{id =("Crab Helmet");
[("name")]=("Crab Helmet"),kind =("Armor"),rarity =("Legendary")};
{id =("Crab ChestPlate"),name =("Crab ChestPlate");
[("kind")]=("Armor"),rarity =("Legendary")};
{id =("Crab Leggings");
[("name")]=("Crab Leggings"),kind =("Armor"),rarity =("Legendary")};
{id =("Crab Boots"),name =("Crab Boots");
[("kind")]=("Armor");
[("rarity")]=("Legendary")};
{id =("Speed Boots"),name =("Speed Boots"),kind =("Armor");
[("rarity")]=("Godly")};
{id =("Nether Helmet");
[("name")]=("Nether Helmet");
[("kind")]=("Armor"),rarity =("Secret")},{id =("Nether ChestPlate");
[("name")]=("Nether ChestPlate");
[("kind")]=("Armor");
[("rarity")]=("Secret")};
{id =("Nether Leggings");
[("name")]=("Nether Leggings"),kind =("Armor");
[("rarity")]=("Secret")},{id =("Nether Boots");
[("name")]=("Nether Boots"),kind =("Armor");
[("rarity")]=("Secret")};
{id =("Halloween Helmet");
[("name")]=("Pumpkin Reaper Helmet"),kind =("Armor"),rarity =("Secret")},{id =("Halloween ChestPlate");
[("name")]=("Pumpkin Reaper ChestPlate"),kind =("Armor"),rarity =("Secret")};
{id =("Halloween Leggings"),name =("Pumpkin Reaper Leggings"),kind =("Armor"),rarity =("Secret")};
{id =("Halloween Boots");
[("name")]=("Pumpkin Reaper Boots");
[("kind")]=("Armor"),rarity =("Secret")};
{id =("Scarecrow Helmet"),name =("Scarecrow Helmet");
[("kind")]=("Armor");
[("rarity")]=("Legendary")},{id =("Scarecrow ChestPlate"),name =("Scarecrow ChestPlate"),kind =("Armor"),rarity =("Legendary")},{id =("Scarecrow Leggings");
[("name")]=("Scarecrow Leggings");
[("kind")]=("Armor"),rarity =("Legendary")};
{id =("Scarecrow Boots"),name =("Scarecrow Boots");
[("kind")]=("Armor"),rarity =("Legendary")},{id =("Ruby Sword"),name =("Ruby Sword");
[("kind")]=("Weapon"),rarity =("Rare");
[("wtype")]=("Sword")},{id =("Ruby Spear");
[("name")]=("Ruby Spear"),kind =("Weapon"),rarity =("Rare");
[("wtype")]=("Spear")};
{id =("Ruby Twinblade Axe"),name =("Ruby Twinblade Axe"),kind =("Weapon"),rarity =("Rare");
[("wtype")]=("TwinbladeAxe")};
{id =("Sea Spear");
[("name")]=("Sea Spear"),kind =("Weapon"),rarity =("Epic");
[("wtype")]=("Spear")};
{id =("Sea Twinblade Axe"),name =("Sea Twinblade Axe");
[("kind")]=("Weapon");
[("rarity")]=("Epic");
[("wtype")]=("TwinbladeAxe")},{id =("Crab Katana"),name =("Crab Katana");
[("kind")]=("Weapon"),rarity =("Legendary"),wtype =("Katana")},{id =("Crab Spear"),name =("Crab Spear");
[("kind")]=("Weapon");
[("rarity")]=("Legendary"),wtype =("Spear")},{id =("Crab Hammer");
[("name")]=("Crab Hammer");
[("kind")]=("Weapon");
[("rarity")]=("Godly"),wtype =("Hammer")};
{id =("Anchor Blade"),name =("Anchor Blade"),kind =("Weapon"),rarity =("Godly");
[("wtype")]=("GreatSword")},{id =("Coral Axe");
[("name")]=("Coral Axe");
[("kind")]=("Weapon"),rarity =("Legendary");
[("wtype")]=("GreatAxe")};
{id =("Halloween Greatsword");
[("name")]=("Halloween Greatsword"),kind =("Weapon");
[("rarity")]=("Secret");
[("wtype")]=("GreatSword")};
{id =("Halloween Twinblade Axe"),name =("Halloween Twinblade Axe"),kind =("Weapon"),rarity =("Unknown"),wtype =("TwinbladeAxe")},{id =("Candy Corn Dagger");
[("name")]=("Candy Corn Dagger"),kind =("Weapon"),rarity =("Rare");
[("wtype")]=("Dagger")};
{id =("Bat Dagger");
[("name")]=("Bat Dagger");
[("kind")]=("Weapon");
[("rarity")]=("Legendary");
[("wtype")]=("Dagger")};
{id =("Evil Axe");
[("name")]=("Evil Axe"),kind =("Weapon"),rarity =("Epic"),wtype =("Axe")},{id =("Toxic Bell Hammer");
[("name")]=("Toxic Bell Hammer");
[("kind")]=("Weapon");
[("rarity")]=("Legendary"),wtype =("Hammer")};
{id =("Toxic Scythe");
[("name")]=("Toxic Scythe");
[("kind")]=("Weapon"),rarity =("Godly");
[("wtype")]=("Scythe")},{id =("Toxic Twinblade Axe"),name =("Toxic Twinblade Axe");
[("kind")]=("Weapon"),rarity =("Secret");
[("wtype")]=("TwinbladeAxe")};
{id =("Jungle Bow");
[("name")]=("Jungle Bow"),kind =("Weapon"),rarity =("Epic");
[("wtype")]=("Bow")},{id =("InvincibilityPotion"),name =("Invincibility Potion"),kind =("Consumable");
[("rarity")]=("Godly")};
{id =("Coconut"),name =("Coconut");
[("kind")]=("Consumable"),rarity =("Common")};
{id =("String");
[("name")]=("String");
[("kind")]=("Material"),rarity =("Common")},{id =("Wood");
[("name")]=("Wood"),kind =("Material"),rarity =("Common")},{id =("JungleWood");
[("name")]=("Jungle Wood"),kind =("Material");
[("rarity")]=("Rare")},{id =("DarkWood");
[("name")]=("Dark Wood");
[("kind")]=("Material");
[("rarity")]=("Epic")},{id =("PalmWood"),name =("Palm Wood"),kind =("Material");
[("rarity")]=("Legendary")},{id =("Glowcap"),name =("Glowcap"),kind =("Material"),rarity =("Epic")};
{id =("CandyCorn");
[("name")]=("Candy Corn");
[("kind")]=("Material");
[("rarity")]=("Epic")},{id =("CommonShard");
[("name")]=("Common Shard");
[("kind")]=("Material"),rarity =("Common")};
{id =("RareShard");
[("name")]=("Rare Shard");
[("kind")]=("Material"),rarity =("Rare")};
{id =("EpicShard");
[("name")]=("Epic Shard");
[("kind")]=("Material"),rarity =("Epic")},{id =("SecretShard"),name =("Secret Shard"),kind =("Material");
[("rarity")]=("Secret")};
{id =("UnknownShard"),name =("Unknown Shard");
[("kind")]=("Material"),rarity =("Unknown")};
{id =("ShardChest"),name =("Shard Chest"),kind =("Chest");
[("rarity")]=("Godly")},{id =("LuckTotem"),name =("Totem"),kind =("Material"),rarity =("Legendary")};
{id =("SafeZoneTotem");
[("name")]=("Totem"),kind =("Material"),rarity =("Legendary")},{id =("DamageTotem");
[("name")]=("Totem");
[("kind")]=("Material");
[("rarity")]=("Legendary")},{id =("XpTotem");
[("name")]=("Totem");
[("kind")]=("Material"),rarity =("Legendary")};
{id =("CoinTotem"),name =("Totem");
[("kind")]=("Material");
[("rarity")]=("Legendary")};
{id =("Dirtbike");
[("name")]=("Mount"),kind =("Material");
[("rarity")]=("Epic")};
{id =("Chopper"),name =("Mount");
[("kind")]=("Material"),rarity =("Epic")},{id =("SamuraiBike");
[("name")]=("Mount"),kind =("Material");
[("rarity")]=("Godly")};
{id =("SelaGorilla"),name =("Mount");
[("kind")]=("Material"),rarity =("Legendary")},{id =("BoneDragon"),name =("Mount");
[("kind")]=("Material");
[("rarity")]=("Godly")};
{id =("ReaperSteed"),name =("Mount");
[("kind")]=("Material");
[("rarity")]=("Legendary")};
{id =("SkeletonHorse"),name =("Mount");
[("kind")]=("Material");
[("rarity")]=("Legendary")},{id =("LivingPumpkin");
[("name")]=("Mount"),kind =("Material"),rarity =("Godly")};
{id =("RedshellCrab"),name =("Mount");
[("kind")]=("Material"),rarity =("Legendary")},{id =("CapBreaker");
[("name")]=("Upgrade"),kind =("Material");
[("rarity")]=("Secret")};
{id =("GusLure"),name =("Lure");
[("kind")]=("Material"),rarity =("Legendary")},{id =("KaiSurfboard");
[("name")]=("Water Mount");
[("kind")]=("Material"),rarity =("Legendary")};
{id =("CritDamage1Book"),name =("Enchant"),kind =("Material");
[("rarity")]=("Epic")},{id =("Regen1Book"),name =("Enchant");
[("kind")]=("Material");
[("rarity")]=("Epic")};
{id =("Sharpness1Book"),name =("Enchant");
[("kind")]=("Material");
[("rarity")]=("Rare")};
{id =("Sharpness2Book");
[("name")]=("Enchant");
[("kind")]=("Material");
[("rarity")]=("Epic")};
{id =("Lifesteal1Book"),name =("Enchant"),kind =("Material");
[("rarity")]=("Epic")},{id =("Executioner1Book");
[("name")]=("Enchant");
[("kind")]=("Material");
[("rarity")]=("Epic")};
{id =("Bossbane1Book");
[("name")]=("Enchant"),kind =("Material"),rarity =("Epic")};
{id =("Cleave1Book");
[("name")]=("Enchant");
[("kind")]=("Material"),rarity =("Epic")},{id =("Frenzy1Book"),name =("Enchant");
[("kind")]=("Material"),rarity =("Legendary")},{id =("Fortune1Book");
[("name")]=("Enchant"),kind =("Material");
[("rarity")]=("Legendary")};
{id =("Protection1Book"),name =("Enchant");
[("kind")]=("Material");
[("rarity")]=("Rare")},{id =("Protection2Book"),name =("Enchant"),kind =("Material");
[("rarity")]=("Epic")};
{id =("Health1Book"),name =("Enchant");
[("kind")]=("Material");
[("rarity")]=("Rare")};
{id =("Health2Book");
[("name")]=("Enchant");
[("kind")]=("Material"),rarity =("Epic")},{id =("SecondWind1Book");
[("name")]=("Enchant"),kind =("Material");
[("rarity")]=("Epic")},{id =("Thorns1Book"),name =("Enchant"),kind =("Material");
[("rarity")]=("Epic")};
{id =("Steadfast1Book"),name =("Enchant");
[("kind")]=("Material"),rarity =("Legendary")},{id =("PhantomBladeBook"),name =("Enchant"),kind =("Material"),rarity =("Godly")},{id =("SoulHarvestBook");
[("name")]=("Enchant"),kind =("Material"),rarity =("Godly")};
{id =("UndyingBook"),name =("Enchant"),kind =("Material");
[("rarity")]=("Godly")},{id =("JackLanternBook");
[("name")]=("Enchant"),kind =("Material"),rarity =("Legendary")};
{id =("HookedBook"),name =("Enchant"),kind =("Material"),rarity =("Legendary")},{id =("BatSwarmBook"),name =("Enchant"),kind =("Material"),rarity =("Godly")};
{id =("HuntersMoonBook");
[("name")]=("Enchant");
[("kind")]=("Material");
[("rarity")]=("Godly")},{id =("ResetPoint"),name =("Reset Point");
[("kind")]=("Material");
[("rarity")]=("Epic")};
{id =("BasicChest"),name =("Weapon Chest 1");
[("kind")]=("Chest");
[("rarity")]=("Common")};
{id =("Crate"),name =("Item Crate 1");
[("kind")]=("Chest");
[("rarity")]=("Common")};
{id =("PaidChest");
[("name")]=("Paid Chest");
[("kind")]=("Chest");
[("rarity")]=("Unknown")};
{id =("Coal Ore"),name =("Coal Ore"),kind =("Material");
[("rarity")]=("Common")};
{id =("Copper Ore");
[("name")]=("Copper Ore");
[("kind")]=("Material"),rarity =("Common")},{id =("Iron Ore");
[("name")]=("Iron Ore"),kind =("Material"),rarity =("Common")},{id =("Silver Ore"),name =("Silver Ore");
[("kind")]=("Material");
[("rarity")]=("Rare")};
{id =("Gold Ore"),name =("Gold Ore");
[("kind")]=("Material"),rarity =("Rare")};
{id =("Crystal Ore");
[("name")]=("Crystal Ore");
[("kind")]=("Material");
[("rarity")]=("Legendary")},{id =("Obsidian Ore"),name =("Obsidian Ore");
[("kind")]=("Material"),rarity =("Rare")};
{id =("Sapphire Ore");
[("name")]=("Sapphire Ore");
[("kind")]=("Material"),rarity =("Epic")};
{id =("Emerald Ore"),name =("Emerald Ore");
[("kind")]=("Material");
[("rarity")]=("Epic")},{id =("Ruby Ore");
[("name")]=("Ruby Ore");
[("kind")]=("Material");
[("rarity")]=("Epic")};
{id =("Uranium Ore"),name =("Uranium Ore"),kind =("Material");
[("rarity")]=("Epic")},{id =("Platinum Ore"),name =("Platinum Ore"),kind =("Material");
[("rarity")]=("Legendary")};
{id =("Titanium Ore");
[("name")]=("Titanium Ore");
[("kind")]=("Material");
[("rarity")]=("Legendary")};
{id =("Diamond Ore");
[("name")]=("Diamond Ore");
[("kind")]=("Material"),rarity =("Epic")},{id =("Void Ore"),name =("Void Ore");
[("kind")]=("Material"),rarity =("Godly")}}do
local f={}
for c,I in ipairs({("HealthPotion");
("Apple");
("GoldenApple"),("Milk"),("Egg"),("ClothFabric");
("Bone");
("LegendaryShard");
("GodlyShard");
("Cobweb");
("RiftKey");
("WeaponTierScroll"),("ArmourTierScroll"),("MountTierScroll"),("AbilityRune");
("Poison1Book");
("Poison2Book"),("StarfallBook");
("VoodooHexBook"),("ReapersTollBook"),("Chicken Crown"),("Leather Helmet"),("Leather Leggings"),("Leather Boots"),("Leather ChestPlate"),("Iron Helmet"),("Iron Leggings"),("Iron Boots");
("Iron ChestPlate"),("Gold Helmet"),("Gold Leggings");
("Gold Boots"),("Gold ChestPlate");
("Rune Helmet"),("Rune Leggings");
("Rune Boots");
("Rune ChestPlate");
("Spider ChestPlate");
("Spider Helmet");
("Spider Leggings");
("Spider Boots");
("Jungle Helmet");
("Jungle ChestPlate"),("Jungle Leggings");
("Jungle Boots");
("Cobra Helmet"),("Cobra ChestPlate"),("Cobra Leggings"),("Cobra Boots"),("Soul Helmet");
("Soul ChestPlate");
("Soul Leggings"),("Soul Boots");
("Emerald Helmet"),("Emerald ChestPlate"),("Emerald Leggings"),("Emerald Boots"),("Cursed Helmet");
("Cursed ChestPlate");
("Cursed Leggings"),("Cursed Boots");
("Dark Helmet");
("Dark ChestPlate");
("Dark Leggings"),("Dark Boots");
("Diamond Helmet");
("Diamond ChestPlate");
("Diamond Leggings"),("Diamond Boots");
("Vampire Bat Helmet"),("Vampire Bat ChestPlate"),("Vampire Bat Leggings");
("Vampire Bat Boots"),("PumpkinChest"),("Diamond Sword");
("Jungle Great Sword");
("Jungle Hammer");
("Cobra Spear"),("Emerald Hammer");
("Cursed Sword");
("Cursed Greataxe"),("Dark Dagger"),("Dark Axe"),("Cobra Twinblade Axe"),("Basic Katana"),("Basic Dagger");
("Basic Axe");
("Basic Great Axe");
("Basic Great Sword"),("Basic Hammer"),("Basic Scythe"),("Basic Spear"),("Basic Twinblade Axe");
("Rune Sword"),("Amethyst Sword");
("Phantom Katana"),("Rune Greatsword");
("Venom Dagger");
("Spider Dagger"),("Primal Axe"),("Royal Axe"),("Quartz Hammer");
("Potion Spear");
("Hunter Spear"),("Bat Greataxe"),("Bat Bow");
("Bat Striker");
("Soul Scythe");
("Shadow Katana"),("Ruby Helmet"),("Ruby ChestPlate"),("Ruby Leggings"),("Ruby Boots");
("Sea Helmet"),("Sea ChestPlate");
("Sea Leggings");
("Sea Boots"),("Crab Helmet"),("Crab ChestPlate");
("Crab Leggings");
("Crab Boots");
("Ruby Sword"),("Ruby Spear");
("Ruby Twinblade Axe"),("Sea Spear"),("Sea Twinblade Axe"),("Crab Katana"),("Crab Spear"),("Crab Hammer"),("Anchor Blade"),("Coral Axe"),("Coconut"),("Wood"),("JungleWood");
("DarkWood");
("PalmWood");
("Glowcap");
("LivingPumpkin"),("Coal Ore"),("Copper Ore");
("Iron Ore"),("Silver Ore"),("Gold Ore"),("Crystal Ore"),("Obsidian Ore"),("Sapphire Ore");
("Emerald Ore");
("Ruby Ore"),("Uranium Ore"),("Platinum Ore"),("Titanium Ore");
("Diamond Ore"),("Void Ore")})do f[I]=true
end
for c=#I,1,-1 do
if not f[I[c].id ]then table.remove (I,c)
end
end
if type(C.CollectItems )==("table")then
for c=#C.CollectItems ,1,-1 do
if not f[C.CollectItems [c]]then table.remove (C.CollectItems ,c)
end
end
end
end
local p,s,a,t={},{},{},{}
for f,c in ipairs(I)do p[c.id ]=c s[c.id :lower()]=c.id s[c.name :lower()]=c.id a[c.name ]=c.id t[c.id ]=c.name 
end
local Z={Helmet =true;
[("ChestPlate")]=true;
[("Leggings")]=true;
[("Boots")]=true}E,Y,F={},{},{}
for f,c in ipairs(I)do
if c.kind ==("Armor")then
local f,I=c.id :match(("^(.*) (%S+)$"))
local b=c.name :match(("^(.*) %S+$"))
if f and Z[I]then c.set ,c.piece =f,I
else f,b=c.id ,c.name c.set =f
end
if not Y[f]then table.insert (E,f)Y[f]=b or f F[b or f]=f
end
end
end
local
function j(f)
return s[(tostring(f)):lower()]or tostring(f)
end
function b(f)
return t[f]or f
end
local
function P(f)
return a[f]or f
end
local
function L(f)
local c=f:GetAttribute(D)
if type(c)~=("string")or c==("")then c=f.Name 
end
return j(c)
end
local
function y(f)
local c={}
for f,I in ipairs(f or{})do c[tostring(I)]=true
end
return c
end
function d(f)
local c={}
if type(f)==("table")then
for f,I in pairs(f)do
if type(I)==("table")then I=I.Title or I.Name or I.Value 
end
if I~=nil and tostring(I)~=M then table.insert (c,P(tostring(I)))
end
end
elseif f~=nil and tostring(f)~=M then table.insert (c,P(tostring(f)))
end
return c
end
local
function z(f,c)
local I=f.Parent 
if I and I:IsA(("Attachment"))then
return I.WorldPosition 
end
if I and I:IsA(("BasePart"))then
return I.Position 
end
return(c:GetPivot()).Position 
end
local
function q()
local c=workspace:FindFirstChild(f)
local I=l.Character 
local E=I and I:FindFirstChild(("HumanoidRootPart"))
if not c or not E then
return{}
end
local Y=y(C.CollectItems )
local F=y(C.CollectKinds )
local b=y(C.CollectArmorSets )
local d=y(C.CollectArmorPieces )
local o={}
for f,c in ipairs(c:GetChildren())do
if c:IsA(("Model"))and c:GetAttribute(("ServerDropResting"))==true then
local f=L(c)
local I=p[f]
local l=false
if I and(I.kind ==("Armor")and b[I.set ])then l=(#C.CollectArmorPieces ==0)or(I.piece ~=nil and d[I.piece ]==true)
end
if C.CollectAll or Y[f]or(I and F[I.kind ])or l then
local f=c:FindFirstChildWhichIsA(("ProximityPrompt"),true)
if f and f.Enabled then
local I=z(f,c)table.insert (o,{model =c,prompt =f;
[("pos")]=I;
[("dist")]=((I-E.Position )).Magnitude })
end
end
end
end table.sort (o,
function(f,c)
return f.dist <c.dist 
end)
return o
end
local
function H(f)
if typeof(fireproximityprompt)==("function")then fireproximityprompt(f)
else f:InputHoldBegin()task.wait (((f.HoldDuration or 0))+.05)f:InputHoldEnd()
end
end c.wantedDrops ,c.pickup ,c.dropItemId ,c.toSet =q,H,L,y
local R={skip =setmetatable({},{__mode =("k")}),near =setmetatable({},{__mode =("k")});
[("clearAt")]=nil;
[("startedAt")]=nil}
function o()R.clearAt ,R.startedAt =nil,nil table.clear (R.skip )table.clear (R.near )
end
local
function g()
return C.CollectAll or#((C.CollectKinds or{}))>0 or#((C.CollectItems or{}))>0 or#((C.CollectArmorSets or{}))>0
end
function V()
if not C.SweepEnabled or not g()then
return nil
end
local f=os.clock ()R.clearAt =R.clearAt or f R.startedAt =R.startedAt or f
if f-R.startedAt >((tonumber(C.SweepMaxTime )or 30))then
return nil
end
local c=tonumber(C.SweepRadius )or 80
for f,I in ipairs(q())do
if not R.skip [I.model ]and I.dist <=c then
return I
end
end
if f-R.clearAt <((tonumber(C.SweepGrace )or 2))then
return ("wait")
end
return nil
end
function X(f)
local c=math.max (1,((f.prompt .MaxActivationDistance or 10))-1.5)
if f.dist >c then
return
end
local I=os.clock ()
local E=R.near [f.model ]
if not E then E={at =0,tries =0}R.near [f.model ]=E
end
if I-E.at >.7 then E.at =I E.tries =E.tries +1
if E.tries >5 then R.skip [f.model ]=true
return
end KILL.spawn(H,f.prompt )
end
end
end
local D=("WorldBits")
local M,p,a,t=c.wantedDrops ,c.pickup ,c.dropItemId ,c.toSet 
local
function P(f)
local c=t(C.CollectKnown )
local I=0
for f,E in ipairs(f)do
if E~=("")and not c[E]then c[E]=true I=I+1
end
end
if I>0 then
local f={}
for c in pairs(c)do table.insert (f,c)
end table.sort (f)C.CollectKnown =f s()
end
return I
end
local
function L()
local f=workspace:FindFirstChild(D)
if not f then
return 0
end
local c={}
for f,I in ipairs(f:GetChildren())do
if I:IsA(("Model"))then table.insert (c,a(I))
end
end
return P(c)
end
local y=setmetatable({},{__mode =("k")})KILL.spawn(
function()
while task.wait (.15)do
if C.AutoCollectEnabled then pcall(
function()
local f=os.clock ()
local c=false
local I=nil
local E=tonumber(C.CollectWalkRadius )or 40
local Y=tonumber(C.CollectRadius )or 12
for F,b in ipairs(M())do
local l=Y
if not C.CollectIgnoreRange then l=math.min (Y,((b.prompt .MaxActivationDistance or 10))-1)
end l=math.max (1,l)
if b.dist <=l then c=true
if f-((y[b.model ]or 0))>.8 then y[b.model ]=f KILL.spawn(p,b.prompt )
end
elseif not I and(C.CollectWalk and b.dist <=E)then I=b
end
end
if I and(not c and not C.FlyEnabled and not(Z._healActive and os.clock ()<(Z._healHoldUntil or 0)))then
local f=l.Character 
local c=f and f:FindFirstChildOfClass(("Humanoid"))
if c then c:MoveTo(I.pos )
end
end
end)
end
end
end)
local
function z(c)C.AutoCollectEnabled =c s()
if c then L()
end f:Notify({Title =("Auto Collect");
[("Content")]=c and ("Activated")or ("Deactivated"),Duration =2})
end
function Z.AutoCollect(f)z(f)j(("AutoCollectEnabled"),f)
end
return{ARMOR_LABEL_TO_SET =F;
[("ARMOR_SET_LABEL")]=Y;
[("ARMOR_SET_ORDER")]=E,ITEM_DB =I,applyAutoCollect =z;
[("labelOf")]=b,normalizeSelection =d,sweepNext =V;
[("sweepPickup")]=X;
[("sweepReset")]=o}
end))()y=c.ARMOR_LABEL_TO_SET z=c.ARMOR_SET_LABEL q=c.ARMOR_SET_ORDER H=c.ITEM_DB R=c.applyAutoCollect g=c.labelOf h=c.normalizeSelection u=c.sweepNext J=c.sweepPickup O=c.sweepReset 
end
