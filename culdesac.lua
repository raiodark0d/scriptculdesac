-- ==========================================
-- SISTEMA DE KEY E HUB DE ITENS
-- by uhum
-- ==========================================

-- 🔑 COLOQUE SUAS CHAVES VÁLIDAS AQUI 🔑
-- Você pode adicionar quantas quiser, basta colocar entre aspas e separar por vírgula.
local ChavesValidas = {
    "PinguMeuBahiano",
    "chave_vip_01",
    "chave_teste_02"
}

local CoreGui = game:GetService("CoreGui")

-- Função que carrega o SEU Hub principal (só roda se a key estiver certa)
local function IniciarHub()
    local itemsList = {
        "Force", "Forester", "FortuneBag", "FossilOre", "FossilOreNode", "Fountain", "FourLeafClover", "Franken'sHeadcase", "Fridge", "Frog", "FrogMask", ".PIX", "4thofJuly2025", "????", "AbyssEye", "Acorn", "Amulet", "Allure", "AlphaBackpack", "AlphaTester", "AlphaTesterBadge", "AlphaTesterMount", "AncientGauntlet", "AncientShard", "Angler", "Anguish", "Anima", "Anima'sRealm", "Anima'sShop", "AnimaTrophy", "Anvil", "Apple", "Aquarium", "Arachnet", "Arborist", "ArboristPet", "ArboristTrophy", "Arena", "ArenaTrophy", "Ash", "AstralEssence", "AuroraVeil", "Awe", "Awestruck", "AxeWaxBackpack", "Backpack", "BackpackSkins", "Badges", "Badges/BirdWatcherLocations", "Bait", "BalloonPack", "BarrelPet", "BasketballHoop", "Bass", "Bath", "Beach", "BeachRacoon", "BeachRacoonPet", "BeachTrophy", "Beastmaster", "Bed", "BeeBackpack", "BeeKeeper", "BeeShelf", "BeeTable", "BeeTree", "BeesWax", "Beetle", "Belt", "Belle'sBoutique", "BetaBackpack", "BetaMount", "BigCropPet", "Bike", "BindedGrip", "BirchTree", "BirchWood", "BirdWatcher", "BirdWatcherBadge", "Bits", "BlastRat", "BlastRatPet", "BloodPomegranate", "BlossomRobe", "BlueLavaLamp", "BogLog", "BogTree", "Boggle", "BogglePet", "Bogwood", "BoneBackpack", "BoneDragon", "BoneDragonMount", "BoneDragonPet", "BoneDragonTrophy", "Bones", "BookMount", "BookPlate", "Bookshelf", "BookshelfBackpack", "Bookworm", "Boomstick", "BranchSword", "Breacher(Boss)", "Breacher(Fish)", "BreacherChest", "BreacherEvent", "BreacherMount", "BreacherPet", "BreacherTrophy", "Bread", "Briar'sLoggingShop", "BriarsBrew", "BridgeGuardian", "BridgeGuardianPet", "BridgeGuardianTrophy", "BrokenOath", "BuninTheBox", "BunnyBand", "Burden", "BurningResolve", "BurningTea", "Butterfly", "ButterflyPet", "CakeofOx", "Canyon(Location)", "CardboardPlate", "CastleCouch", "CatBag", "CatCouch", "Catching", "CaterCouch", "Caterpillar", "CaterpillarPet", "CaveCandy", "CaveFungi", "CaveLake", "CaveLake(Location)", "CaveMaster", "CelebratoryChair", "CelestialOre", "CelestialOreNode", "CelestialThread", "Champion", "CharacterCustomizer", "Cheese", "CherrySalmon", "Chest", "ChickenCoop", "ChocolateHearts", "Chopping", "Christmas2025", "ChromeDrop", "CiderTrout", "ClawMagnifique", "Clawdius'sGourmetBistro", "Clay", "CloudCouch", "Cloudtail", "CobwebTable", "Coconut", "Coconuts", "Codes", "CoffeeTable", "Cog", "CogTable", "Cognis", "Collector", "CollectorPet", "CollectorTrophy", "ColorIndexMinigame", "ColorShard", "Conqueror", "Contests&giveaways", "Control", "Corn", "CosmicCrown", "Counter", "CrabClaw", "Crate", "Crawfish", "CrescentShield", "CritterCage", "CritterCaller", "CritterCatching", "Crittercatching", "CrownJewel", "CrystalAxe", "CrystalCrawler", "CrystalCrawlerPet", "CrystalFlowers", "CrystalHeart", "CrystalNet", "CrystalOre", "CrystalOreNode", "CrystalPickaxe", "CrystalRod", "CrystalSword", "CrystallineTurtle", "CrystallineTurtlePet", "CulDeBanner", "CulDeChest", "CulDeLore", "CulDeScythe", "CulDeTrophy", "Dandelion", "Dart", "DarkAmulet", "DarkEssence", "DarkScribe", "DarkScribePet", "Dawn", "Decapitator", "DeadEnd2025", "Deepfisher", "DefaultHouse", "Delver", "DemonOfHeaven", "DepthOfAllDesire", "DevBackpack", "DevMount", "DevTeam", "DeviousBlade", "DeviousPlantEvent", "DeviousPlantTrophy", "Dishwasher", "DivineTree", "Divinewood", "DivingHelmet", "Doug'sDiggingShop", "Doug'sMiningShop", "Dragon'sAlly", "Dread", "DreamHouse", "DreamcatcherNet", "Drifter'sHook", "DriftwoodDuck", "DriftwoodDuckPet", "Drill", "DrownedVerse", "DryOre", "DryOreNode", "DryTree", "DryWood", "Dryer", "DuoRod", "DustyMemory", "Dynamite", "ELGGOB", "EXPBook", "EXPbook", "Earth'sHeartEvent", "Earth'sHeartPet", "EarthsHeartTrophy", "Ectoplasm", "Edith'sFarmingShop", "Egg", "Ego", "Eira", "Eira'sImitationEvent", "EiraTrophy", "Elara", "Elara'sCrown", "ElderOre", "ElderOreNode", "ElderTree", "ElderWood", "Elderwood", "ElectricEssence", "ElephantShrew", "ElephantShrewPet", "Elixir", "EmberTree", "Emberwood", "EmeraldAxe", "EmeraldOre", "EmeraldOreNode", "EmeraldPickaxe", "EmeraldSword", "EnchantCapsule", "EnchantSystem", "Enchanted", "EndlessGrowth", "EndlessSteps", "ErrorMountains", "Essence", "EssenceTree", "Essi", "Essi'sRealm", "EtherTree", "EtherealHare", "EtherealHareEvent", "EtherealHarePet", "EtherealHareTrophy", "Etherwood", "EventBackpack", "EventMount", "EventTrophy", "EventWinner", "Everything", "EvilFang", "EvilKingTribute", "Excavator", "Eye", "Fabric", "FaeWings", "Fairy", "FairyDolphin", "FairyFeathers", "FairyMole", "FairyMoleEvent", "FairyMolePet", "FairyOre", "FairyOreNode", "FairyPet", "FairyQueensDress", "FalseWorld", "FalseWorldPet", "Farm(Location)", "Farmer", "Fawn'sPawnPalooza", "FelledWrath", "Fieldwalker", "FieryDrape", "Fighter", "FighterSandwich", "Fighting", "Finn", "Finn'sFishermanShop", "FireEssence", "FireScribe", "FireScribePet", "Firepit", "Fireplace", "FirestoneOre", "FirestoneOreNode", "FireworkBox", "FireworkCouch", "FireworkMount", "FireworkStand", "FirstScale", "Firstscale", "FishPack", "FishTank", "Fisherman", "Fishing", "FishingBingo", "FishingVest", "Flesh", "Flow", "FlowerCrown", "FlowerSnail", "FlowerSnailPet", "Flowers", "Fluffalo", "FluffaloPet", "Fluke", "FlutterFish", "Foraging", "FrogPet", "FrostHouse", "FrostbiteAxe", "FrostbiteBarracuda", "FroststoneOre", "FroststoneOreNode", "FrozenAnimal", "FruitTree", "FruitergoBed", "FruitergoShelf", "FruitergoTable", "FurnitureChest", "FurnitureCrate", "Fuse", "GEXPBook", "Gatekeeper", "Gazebo", "GhostBird", "GhostBirdPet", "GhostCloak", "GhostOrchids", "GingerbreadHouse", "GiraffePlush", "GlacialTree", "Glacialwood", "GlacierShark", "GladeTrophy", "GlassedPepper", "Glassray", "Glee", "Gill", "Glimmer", "GlitchFish", "GlitchOre", "GlitchOreNode", "Gloop", "GloopBackpack", "GloopHat", "GloopLamp", "GlowBat", "GlowBatPet", "Gnome", "GnomePet", "GoKart", "GoldAxe", "GoldNet", "GoldOre", "GoldOreNode", "GoldPickaxe", "GoldRod", "GoldSword", "GoldenSap", "Goo", "GooPod", "GooPodPet", "GoodieBag", "GothicCandle", "GothicHouse", "GothicTable", "Grace", "GreenLavaLamp", "Grind", "GrossCroissant", "GuardianHorns", "Gubby", "Guppy", "Halcrya", "HalcryaPet", "HalcryaTrophy", "Halloween2025", "HalloweenBed", "HalloweenChair", "HalloweenDresser", "HalloweenRack", "HandCannon", "Hare'sLuckyFoot", "Harpooner", "Harvester", "HavenMango", "HayBale", "HayBales", "HealingFountain", "HeartCapsule", "HeartOfAll", "HeartOfGold", "HeartPetal", "Helldiver", "HerbMaster", "HewnTrophy", "Hollow", "HomeandHunny", "HookedOnBingo", "Horn", "HotAirBalloon", "HotCoffee", "HoverBoard", "Hunger", "HungryVulture", "HungryVultureEvent", "HungryVultureMount", "HungryVulturePet", "HungryVultureTrophy", "IceCouch", "IceEssence", "IceFridge", "IceMountain(Location)", "IceTable", "Ichor", "IcyEel", "Imp", "ImpPet", "Incense", "Inette'sWeb", "InfernalHoe", "IronAxe", "IronOre", "IronOreNode", "IronSword", "Island", "ItemOrb", "ItemQualities", "JackOfAllTrades", "JewelSnailEvent", "JewelSnailPet", "JewelSnailTrophy", "JollyClamEvent", "JollyClamPet", "JollyClamTrophy", "KingAurum'sScepter", "KingAurum'sVaultEvent", "KingAurumTrophy", "KingAurumsCrown", "KingCheddar", "KingGrubPet", "KingGrubTrophy", "KnightHelm", "LabRat", "LabRatPet", "LadySqueakette", "LadySqueakette'sShop", "LadybugBackpack", "LakeMonster", "LargeDisplayCase", "LargeWisdomBag", "LawnChair", "Leaf", "LeafCape", "Leech", "LegacyBookworm", "LeviathanLance", "LifeTreeEvent", "LifeTreeTrophy", "LifeVine", "Lifewood", "LightEssence", "LilBeePet", "LilCandle", "LilGolemPet", "LilacSnapper", "Linna'sReply", "Linna'sShop", "LogCouch", "LogEndTable", "LogTable", "Logger", "Logsplitter", "LollipopMace", "LostMoth", "LostMothPet", "LostScripture", "LotusSerpent", "Love", "LucidFern", "LuckCapsule", "LuckSystem", "LuckyBackpack", "LuckyCatPet", "LuckyChest", "LuckyTrophy", "Lumberjack", "Lumi", "Lumi'sBugShop", "Madcaster", "MagicBeans", "MagicDust", "MainPage", "Mara'sShop", "MaraEvent", "MarbleChestplate", "MarbleOre", "MarbleOreNode", "MasterCatcher", "MasterFarmer", "MasterFighter", "MasterFisher", "MasterLumberjack", "MasterMiner", "MaterialOrb", "Mavron'sBlackMarket", "Mavron'sHat", "MeatBundle", "MegaXPOrb", "MeltyIce", "MerCatPet", "MeteoriteEvent", "MeteoriteRod", "Mibo", "MidnightBlade", "MindCapsule", "Miner'sCap", "Mines(Location)", "MiniTerrarium", "Mining", "MiningCharm", "MirrorDome", "MoltenBoxfish", "Money", "MoneyBags", "MossCarp", "MossCavern", "MossCrab", "MossCrabPet", "MossyBed", "MotherFlower", "MotherFlowerEvent", "MotherFlowerTrophy", "MushroomHouse", "MushroomTable", "MushyTree", "Mushywood", "MusicBackpack", "MysteriousCloudEvent", "NatureEssence", "Nectar", "Neglect", "NineLivesCutlass", "NoPressure", "Norman", "Norman'sMorningMarket", "NotSoMagicBroom", "NuclearBass", "OathKnight", "OathKnightPet", "Oathkeeper", "Oathkeeper'sClaymore", "OathkeeperEvent", "ObsidianClaw", "Oceansong", "OctoPlush", "OldAxe", "OldNet", "OldPickaxe", "OldRod", "OldSword", "OpalOre", "Orange", "OrangeLavaLamp", "Orbz", "OrbzShop", "OrcaBackpack", "OreCore", "OreWarden", "Other", "Oven", "OvenBackpack", "Overclock", "PageSprite", "Paint", "PalmTree", "PalmWood", "ParadoxPickaxe", "Passion", "PearlOre", "PearlOreNode", "PebblePlate", "PetSkins", "Petalfin", "PetiteParrot", "Phiora", "Phiora'sPuzzleEvent", "Phioratrophy", "Piano", "PickedClean", "PineTree", "PineWood", "Piranha", "Pitchfork", "PlaceholderMines", "Planter", "PlasmicBed", "PlasmicBedside", "PlasmicBookshelf", "PlasmicChair", "PlasmicCouch", "PlasmicFireplace", "PlasmicLamp", "PlasmicTable", "Plaza", "Plumplet", "PoisonBazooka", "PoisonEssence", "PoisonGreatsword", "PoisonScribe", "PoisonScribePet", "PotionShelf", "Potkin", "PotkinPet", "PremiumToilet", "Pressurizer", "PrimordialDust", "PrismPickaxe", "PuddlePod", "PuddlePodPet", "Pumpkin", "PumpkinCleaver", "PumpkinHouse", "PurpleLavaLamp", "Quarry(Location)", "QuarryTrophy", "QueenBee", "QueenBeePet", "Raskin'sShop", "RatGremlinKingdom", "RatGremlinPet", "Rebirth'sRequiem", "RedLavaLamp", "RedbarkVestment", "Reflection", "ReleaseCoin", "ReleaseCookie", "ReleaseCouch", "ReleaseEvent", "ReleaseMount", "ReleasePack", "ReleaseTrophy", "Relic", "ResourceCapsule", "Restraint", "Risa", "Risa'sSummoningShop", "RoadMonsterEvent", "RoadMonsterTrophy", "RoadMonstertrophy", "RockBeetle", "RockBeetlePet", "RockFang", "RockScale", "RockSnake", "RockSnakePet", "Rollerblades", "RootOfAll", "RootTree", "RootVines", "Rootwood", "Rose", "RoseVase", "RottenAxe", "RoyalCloth", "RoyalGuardEvent", "RoyalGuardTrophy", "RubyOre", "RubyOreNode", "Ruins(Location)", "RuinsHouse", "SafariTrophy", "SandMummy", "SandMummyPet", "Sap", "Sapling", "SapphireOre", "SapphireOreNode", "ScarletScale", "Scavenger", "Scooter", "Scythe", "SeaGlass", "Seacaster", "SecondFlame", "Seed", "SeedOfAll", "Seeker", "Self", "SeveredChains", "ShadyManEvent", "Sharpe", "Sharpe'sBattleTail", "Sharpe'sSharpSwords", "Shell", "Shimmerfin", "ShopKey", "Shower", "Shrub", "Shrubfin", "SigilofSelf", "Silence", "SilkWing", "Sink", "Sizzle'sForge", "SkeletonCatFish", "SkeletonHorse", "SkeletonHorsePet", "Skill-Forestry", "SkyBlessed", "SkybloomTreeEvent", "Skybloomwood", "Slayer", "SnailCouch", "SnapDragons", "SnowFox", "SnowFoxPet", "SnowSpottedChar", "SolarMantis", "SolarMantisPet", "SolarSchool", "Soleil'sSeasonalShop", "SomnaraOre", "SomnaraOreNode", "SomnaraTree", "Somnarawood", "Soren", "Soren'sMidnightMarket", "SpectralShield", "SpectralSword", "SpeedBonus", "SpeedCapsule", "SpinePickaxe", "SpiralSpecs", "Splashtail", "StanceUnbroken", "StarCore", "Starfish", "StarshardOre", "Stillness", "Stone", "StoneBoar", "StoneBoarPet", "StoneCitizen", "StoneCitizenPet", "StoneFish", "StoneSentinel", "StoneSofa", "StoneTablet", "StoneTusk", "StrangeOctoPet", "Straw", "String", "SulfurOre", "SulfurOreNode", "SunFish", "Sunflare", "SunflowerCoronet", "SunflowerPoncho", "Sunkeeper", "SuperLuckyCharm", "SweetAche", "Sweetness", "Swordsman", "TPPad", "TVShelf", "Tadpole", "Talisman", "Tamer", "Tao", "TaoEvent", "TaoTrophy", "TeacupTable", "TeleportWatch", "TeleporterPad(Furniture)", "TeleporterPad(Structure)", "Tentacle", "ThalorosTrophy", "TheArchive", "TheCuldeSacWiki", "TheCuldeSacWiki/Test", "TheGlade(Location)", "TheGrove(Location)", "TheGrubslayer", "TheMolt", "TheSafari", "TheWilderness(Location)", "ThreadOfAll", "ThroughTheThicket", "ThunderTrident", "TikiTotem", "Toilet", "ToiletPaper", "TooFast", "Totality", "ToxicFish", "ToyBoat", "TrainCouch", "Trapper", "Trawler", "Treadmill", "Treant", "TreantPet", "TreasureBag", "Tree", "TreeCore", "Treekin", "Trinkets", "TropicalShirt", "Turmoil", "UGC", "UnansweredCast", "UndergroundCity(Location)", "UndergroundCityTrophy", "VIPBackpack", "VIPBed", "VIPMount", "Valentine'sDay2026", "ValentineBackpack", "ValentineCoin", "ValentineCouch", "ValentineDresser", "ValentineHouse", "ValentineMobile", "VampireCloak", "VampireHouse", "VeinOfAll", "VeryLuckyCharm", "VineBench", "VineTowerEvent", "VoidFlesh", "VoidVeil", "Wanderer", "WandererPet", "WarpedTree", "Warpedwood", "Warrior", "Washer", "Water'sReach", "WaterCooler", "WaterEssence", "WaterHouse", "WaterScribe", "WaterScribePet", "Watermelon", "WaterstoneOre", "WaterstoneOreNode", "Watts'sEssenceShop", "Waver", "Wayfinder", "WayfinderBackpack", "Webwalker", "Whaleheart", "Whetstone", "Whim", "Whim'sWonderShop", "WildBackpack", "WildNuts", "WildernessTrophy", "Wildling", "Will", "WindChimesPet", "WindEssence", "WindbloomShears", "WingedHalberd", "Winter'sEdge", "WiseOne", "WishBasket", "Wolf", "WolfPet", "WonderToken", "Wood", "WoodWard", "WoodenChair", "WoodenHatRack", "WoodooMask", "WoodpeckerPet", "Woodshaper", "Woodsharper", "World'sWeight", "WovenFault", "Wrapture", "WraptureChest", "WraptureEvent", "WrapturePet", "WraptureTrophy", "Wren'sWanderingShop", "XPBook", "XPOrb", "Yearn", "ZenHouse", "ZeroTeleportPadCooldown"
    }

    local ItemHub = Instance.new("ScreenGui")
    local MainFrame = Instance.new("Frame")
    local Title = Instance.new("TextLabel")
    local SearchBar = Instance.new("TextBox")
    local ItemList = Instance.new("ScrollingFrame")
    local UIListLayout = Instance.new("UIListLayout")
    local CloseButton = Instance.new("TextButton")
    local Watermark = Instance.new("TextLabel")

    ItemHub.Name = "ItemHubGui"
    ItemHub.Parent = CoreGui

    MainFrame.Name = "MainFrame"
    MainFrame.Parent = ItemHub
    MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    MainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
    MainFrame.Size = UDim2.new(0, 400, 0, 500)
    MainFrame.Active = true
    MainFrame.Draggable = true

    Title.Name = "Title"
    Title.Parent = MainFrame
    Title.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.Font = Enum.Font.GothamBold
    Title.Text = " Item Hub - by uhum"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 18
    Title.TextXAlignment = Enum.TextXAlignment.Left

    CloseButton.Name = "CloseButton"
    CloseButton.Parent = MainFrame
    CloseButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    CloseButton.Position = UDim2.new(1, -40, 0, 0)
    CloseButton.Size = UDim2.new(0, 40, 0, 40)
    CloseButton.Font = Enum.Font.GothamBold
    CloseButton.Text = "X"
    CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseButton.TextSize = 18
    CloseButton.BorderSizePixel = 0

    SearchBar.Name = "SearchBar"
    SearchBar.Parent = MainFrame
    SearchBar.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    SearchBar.Position = UDim2.new(0, 10, 0, 50)
    SearchBar.Size = UDim2.new(1, -20, 0, 30)
    SearchBar.Font = Enum.Font.Gotham
    SearchBar.PlaceholderText = "Pesquise um item aqui..."
    SearchBar.Text = ""
    SearchBar.TextColor3 = Color3.fromRGB(255, 255, 255)
    SearchBar.TextSize = 14

    ItemList.Name = "ItemList"
    ItemList.Parent = MainFrame
    ItemList.Active = true
    ItemList.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    ItemList.Position = UDim2.new(0, 10, 0, 90)
    ItemList.Size = UDim2.new(1, -20, 1, -120)
    ItemList.CanvasSize = UDim2.new(0, 0, 0, 0)
    ItemList.ScrollBarThickness = 6

    UIListLayout.Parent = ItemList
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 5)

    Watermark.Name = "Watermark"
    Watermark.Parent = MainFrame
    Watermark.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    Watermark.Position = UDim2.new(0, 0, 1, -25)
    Watermark.Size = UDim2.new(1, 0, 0, 20)
    Watermark.Font = Enum.Font.GothamBold
    Watermark.Text = "script by uhum"
    Watermark.TextColor3 = Color3.fromRGB(120, 120, 130)
    Watermark.TextSize = 13
    Watermark.BorderSizePixel = 0

    local buttons = {}
    for i, itemName in ipairs(itemsList) do
        local ItemButton = Instance.new("TextButton")
        ItemButton.Name = itemName
        ItemButton.Parent = ItemList
        ItemButton.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        ItemButton.Size = UDim2.new(1, 0, 0, 35)
        ItemButton.Font = Enum.Font.Gotham
        ItemButton.Text = " " .. itemName
        ItemButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        ItemButton.TextSize = 14
        ItemButton.TextXAlignment = Enum.TextXAlignment.Left

        ItemButton.MouseButton1Click:Connect(function()
            local ReplicatedStorage = game:GetService("ReplicatedStorage")
            local args1 = { "MaterialOrb" }
            ReplicatedStorage:WaitForChild("LocalReplicated"):WaitForChild("Items"):WaitForChild("ClaimItem"):FireServer(unpack(args1))
            
            task.wait(0.1) 
            
            local args2 = { "MaterialOrbClaim", itemName, 98333 }
            ReplicatedStorage:WaitForChild("LocalReplicated"):WaitForChild("Items"):WaitForChild("ClaimItem"):FireServer(unpack(args2))
            
            print("Requisitou: " .. itemName)
        end)

        table.insert(buttons, ItemButton)
    end

    local function updateCanvasSize()
        local visibleCount = 0
        for _, btn in ipairs(buttons) do
            if btn.Visible then
                visibleCount = visibleCount + 1
            end
        end
        ItemList.CanvasSize = UDim2.new(0, 0, 0, visibleCount * 40)
    end
    updateCanvasSize()

    SearchBar:GetPropertyChangedSignal("Text"):Connect(function()
        local searchText = string.lower(SearchBar.Text)
        for _, btn in ipairs(buttons) do
            if string.find(string.lower(btn.Name), searchText) then
                btn.Visible = true
            else
                btn.Visible = false
            end
        end
        updateCanvasSize()
    end)

    CloseButton.MouseButton1Click:Connect(function()
        ItemHub:Destroy()
    end)
    
    print("Hub by uhum carregado com sucesso!")
end

-- ==========================================
-- CRIAÇÃO DA TELA DE LOGIN (KEY SYSTEM)
-- ==========================================
local LoginGui = Instance.new("ScreenGui")
local LoginFrame = Instance.new("Frame")
local LoginTitle = Instance.new("TextLabel")
local KeyInput = Instance.new("TextBox")
local SubmitButton = Instance.new("TextButton")

LoginGui.Name = "LoginGuiUhum"
LoginGui.Parent = CoreGui

LoginFrame.Name = "LoginFrame"
LoginFrame.Parent = LoginGui
LoginFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
LoginFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
LoginFrame.Size = UDim2.new(0, 300, 0, 150)
LoginFrame.Active = true
LoginFrame.Draggable = true 

LoginTitle.Name = "LoginTitle"
LoginTitle.Parent = LoginFrame
LoginTitle.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
LoginTitle.Size = UDim2.new(1, 0, 0, 40)
LoginTitle.Font = Enum.Font.GothamBold
LoginTitle.Text = "Login - by uhum"
LoginTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginTitle.TextSize = 16

KeyInput.Name = "KeyInput"
KeyInput.Parent = LoginFrame
KeyInput.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
KeyInput.Position = UDim2.new(0.1, 0, 0.4, 0)
KeyInput.Size = UDim2.new(0.8, 0, 0, 30)
KeyInput.Font = Enum.Font.Gotham
KeyInput.PlaceholderText = "Insira sua Key aqui..."
KeyInput.Text = ""
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.TextSize = 14

SubmitButton.Name = "SubmitButton"
SubmitButton.Parent = LoginFrame
SubmitButton.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
SubmitButton.Position = UDim2.new(0.1, 0, 0.7, 0)
SubmitButton.Size = UDim2.new(0.8, 0, 0, 30)
SubmitButton.Font = Enum.Font.GothamBold
SubmitButton.Text = "Entrar"
SubmitButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SubmitButton.TextSize = 14

-- Lógica de verificação da Key
SubmitButton.MouseButton1Click:Connect(function()
    local chaveDigitada = KeyInput.Text
    local chaveCorreta = false
    
    -- Verifica se a chave digitada está na nossa lista
    for i, chave in ipairs(ChavesValidas) do
        if chaveDigitada == chave then
            chaveCorreta = true
            break
        end
    end
    
    if chaveCorreta then
        -- Se estiver certa: destrói o login e carrega o Hub
        LoginGui:Destroy()
        IniciarHub()
    else
        -- Se estiver errada: avisa o usuário
        SubmitButton.Text = "Chave Inválida!"
        SubmitButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        task.wait(1.5)
        SubmitButton.Text = "Entrar"
        SubmitButton.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
    end
end)
