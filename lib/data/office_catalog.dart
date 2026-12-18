import 'dart:math';
import '../models/office_models.dart';

class OfficeCatalog {
  /// 83 visually distinct office item sprites with TRUE real-world relative proportions.
  static const Map<String, OfficeItemDef> items = {
    // --- FOLDERS & FILES (5 distinct colorways) ---
    'folder': OfficeItemDef(
      id: 'folder',
      name: 'Manila Folder',
      categoryKey: 'folders',
      categoryLabel: 'Folders',
      assetPath: 'assets/images/items/folder.png',
      baseScale: 0.80,
    ),
    'folder_mint': OfficeItemDef(
      id: 'folder_mint',
      name: 'Mint Project Folder',
      categoryKey: 'folders',
      categoryLabel: 'Folders',
      assetPath: 'assets/images/items/folder_mint.png',
      baseScale: 0.80,
    ),
    'folder_coral': OfficeItemDef(
      id: 'folder_coral',
      name: 'Coral Report Folder',
      categoryKey: 'folders',
      categoryLabel: 'Folders',
      assetPath: 'assets/images/items/folder_coral.png',
      baseScale: 0.80,
    ),
    'folder_sky': OfficeItemDef(
      id: 'folder_sky',
      name: 'Sky Blue Folder',
      categoryKey: 'folders',
      categoryLabel: 'Folders',
      assetPath: 'assets/images/items/folder_sky.png',
      baseScale: 0.80,
    ),
    'folder_lavender': OfficeItemDef(
      id: 'folder_lavender',
      name: 'Lavender Archive Folder',
      categoryKey: 'folders',
      categoryLabel: 'Folders',
      assetPath: 'assets/images/items/folder_lavender.png',
      baseScale: 0.80,
    ),

    // --- NOTEBOOKS (5 distinct colorways) ---
    'notebook': OfficeItemDef(
      id: 'notebook',
      name: 'Blue Spiral Notebook',
      categoryKey: 'notebooks',
      categoryLabel: 'Notebooks',
      assetPath: 'assets/images/items/notebook.png',
      baseScale: 0.76,
    ),
    'notebook_coral': OfficeItemDef(
      id: 'notebook_coral',
      name: 'Coral Spiral Notebook',
      categoryKey: 'notebooks',
      categoryLabel: 'Notebooks',
      assetPath: 'assets/images/items/notebook_coral.png',
      baseScale: 0.76,
    ),
    'notebook_sage': OfficeItemDef(
      id: 'notebook_sage',
      name: 'Sage Journal',
      categoryKey: 'notebooks',
      categoryLabel: 'Notebooks',
      assetPath: 'assets/images/items/notebook_sage.png',
      baseScale: 0.76,
    ),
    'notebook_mustard': OfficeItemDef(
      id: 'notebook_mustard',
      name: 'Mustard Planner',
      categoryKey: 'notebooks',
      categoryLabel: 'Notebooks',
      assetPath: 'assets/images/items/notebook_mustard.png',
      baseScale: 0.76,
    ),
    'notebook_plum': OfficeItemDef(
      id: 'notebook_plum',
      name: 'Plum Meeting Pad',
      categoryKey: 'notebooks',
      categoryLabel: 'Notebooks',
      assetPath: 'assets/images/items/notebook_plum.png',
      baseScale: 0.76,
    ),

    // --- STICKY NOTES (4 distinct colorways) ---
    'sticky_notes': OfficeItemDef(
      id: 'sticky_notes',
      name: 'Yellow Sticky Notes',
      categoryKey: 'sticky_notes',
      categoryLabel: 'Sticky Notes',
      assetPath: 'assets/images/items/sticky_notes.png',
      baseScale: 0.58,
    ),
    'sticky_pink': OfficeItemDef(
      id: 'sticky_pink',
      name: 'Pink Sticky Notes',
      categoryKey: 'sticky_notes',
      categoryLabel: 'Sticky Notes',
      assetPath: 'assets/images/items/sticky_pink.png',
      baseScale: 0.58,
    ),
    'sticky_mint': OfficeItemDef(
      id: 'sticky_mint',
      name: 'Mint Sticky Notes',
      categoryKey: 'sticky_notes',
      categoryLabel: 'Sticky Notes',
      assetPath: 'assets/images/items/sticky_mint.png',
      baseScale: 0.58,
    ),
    'sticky_blue': OfficeItemDef(
      id: 'sticky_blue',
      name: 'Blue Sticky Notes',
      categoryKey: 'sticky_notes',
      categoryLabel: 'Sticky Notes',
      assetPath: 'assets/images/items/sticky_blue.png',
      baseScale: 0.58,
    ),

    // --- STATIONERY TOOLS ---
    'stapler': OfficeItemDef(
      id: 'stapler',
      name: 'Red Stapler',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/stapler.png',
      baseScale: 0.62,
    ),
    'stapler_teal': OfficeItemDef(
      id: 'stapler_teal',
      name: 'Teal Stapler',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/stapler_teal.png',
      baseScale: 0.62,
    ),
    'stapler_mustard': OfficeItemDef(
      id: 'stapler_mustard',
      name: 'Mustard Stapler',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/stapler_mustard.png',
      baseScale: 0.62,
    ),
    'scissors': OfficeItemDef(
      id: 'scissors',
      name: 'Teal Office Scissors',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/scissors.png',
      baseScale: 0.66,
    ),
    'scissors_coral': OfficeItemDef(
      id: 'scissors_coral',
      name: 'Coral Scissors',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/scissors_coral.png',
      baseScale: 0.66,
    ),
    'scissors_yellow': OfficeItemDef(
      id: 'scissors_yellow',
      name: 'Yellow Scissors',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/scissors_yellow.png',
      baseScale: 0.66,
    ),
    'ruler_pencil': OfficeItemDef(
      id: 'ruler_pencil',
      name: 'Wooden Ruler & Pencil',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/ruler_pencil.png',
      baseScale: 0.74,
    ),
    'ruler_mint': OfficeItemDef(
      id: 'ruler_mint',
      name: 'Mint Ruler Set',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/ruler_mint.png',
      baseScale: 0.74,
    ),
    'tape_dispenser': OfficeItemDef(
      id: 'tape_dispenser',
      name: 'Mint Tape Dispenser',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/tape_dispenser.png',
      baseScale: 0.62,
    ),
    'tape_coral': OfficeItemDef(
      id: 'tape_coral',
      name: 'Coral Tape Dispenser',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/tape_coral.png',
      baseScale: 0.62,
    ),
    'tape_sky': OfficeItemDef(
      id: 'tape_sky',
      name: 'Sky Tape Dispenser',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/tape_sky.png',
      baseScale: 0.62,
    ),
    'pen_holder': OfficeItemDef(
      id: 'pen_holder',
      name: 'Coral Pen Cup',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/pen_holder.png',
      baseScale: 0.66,
    ),
    'pencup_sky': OfficeItemDef(
      id: 'pencup_sky',
      name: 'Sky Pen Cup',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/pencup_sky.png',
      baseScale: 0.66,
    ),
    'pencup_mint': OfficeItemDef(
      id: 'pencup_mint',
      name: 'Mint Pen Cup',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/pencup_mint.png',
      baseScale: 0.66,
    ),

    // --- PAPERWORK & MAIL ---
    'clipboard': OfficeItemDef(
      id: 'clipboard',
      name: 'Oak Clipboard',
      categoryKey: 'paperwork',
      categoryLabel: 'Paperwork',
      assetPath: 'assets/images/items/clipboard.png',
      baseScale: 0.82,
    ),
    'clipboard_slate': OfficeItemDef(
      id: 'clipboard_slate',
      name: 'Slate Clipboard',
      categoryKey: 'paperwork',
      categoryLabel: 'Paperwork',
      assetPath: 'assets/images/items/clipboard_slate.png',
      baseScale: 0.82,
    ),
    'envelope': OfficeItemDef(
      id: 'envelope',
      name: 'Sealed Envelope',
      categoryKey: 'paperwork',
      categoryLabel: 'Paperwork',
      assetPath: 'assets/images/items/envelope.png',
      baseScale: 0.72,
    ),
    'envelope_blue': OfficeItemDef(
      id: 'envelope_blue',
      name: 'Express Mail Envelope',
      categoryKey: 'paperwork',
      categoryLabel: 'Paperwork',
      assetPath: 'assets/images/items/envelope_blue.png',
      baseScale: 0.72,
    ),

    // --- TECH & ELECTRONICS ---
    'laptop': OfficeItemDef(
      id: 'laptop',
      name: 'Silver Work Laptop',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/laptop.png',
      baseScale: 1.04,
    ),
    'laptop_gold': OfficeItemDef(
      id: 'laptop_gold',
      name: 'Champagne Laptop',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/laptop_gold.png',
      baseScale: 1.04,
    ),
    'keyboard': OfficeItemDef(
      id: 'keyboard',
      name: 'Blue Mechanical Keyboard',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/keyboard.png',
      baseScale: 0.90,
    ),
    'keyboard_coral': OfficeItemDef(
      id: 'keyboard_coral',
      name: 'Coral Wireless Keyboard',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/keyboard_coral.png',
      baseScale: 0.90,
    ),
    'mouse': OfficeItemDef(
      id: 'mouse',
      name: 'Coral Wireless Mouse',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/mouse.png',
      baseScale: 0.54,
    ),
    'mouse_mint': OfficeItemDef(
      id: 'mouse_mint',
      name: 'Mint Wireless Mouse',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/mouse_mint.png',
      baseScale: 0.54,
    ),
    'mouse_sky': OfficeItemDef(
      id: 'mouse_sky',
      name: 'Sky Wireless Mouse',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/mouse_sky.png',
      baseScale: 0.54,
    ),
    'headphones': OfficeItemDef(
      id: 'headphones',
      name: 'Sky Office Headphones',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/headphones.png',
      baseScale: 0.78,
    ),
    'headphones_coral': OfficeItemDef(
      id: 'headphones_coral',
      name: 'Coral Studio Headset',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/headphones_coral.png',
      baseScale: 0.78,
    ),
    'headphones_mint': OfficeItemDef(
      id: 'headphones_mint',
      name: 'Mint Call Headset',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/headphones_mint.png',
      baseScale: 0.78,
    ),
    'smartphone': OfficeItemDef(
      id: 'smartphone',
      name: 'Teal Work Phone',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/smartphone.png',
      baseScale: 0.60,
    ),
    'smartphone_coral': OfficeItemDef(
      id: 'smartphone_coral',
      name: 'Coral Work Phone',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/smartphone_coral.png',
      baseScale: 0.60,
    ),
    'smartphone_lavender': OfficeItemDef(
      id: 'smartphone_lavender',
      name: 'Lavender Work Phone',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/smartphone_lavender.png',
      baseScale: 0.60,
    ),
    'usb_cable': OfficeItemDef(
      id: 'usb_cable',
      name: 'Blue USB-C Cable',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/usb_cable.png',
      baseScale: 0.62,
    ),
    'cable_coral': OfficeItemDef(
      id: 'cable_coral',
      name: 'Coral Charger Cable',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/cable_coral.png',
      baseScale: 0.62,
    ),
    'cable_mint': OfficeItemDef(
      id: 'cable_mint',
      name: 'Mint Sync Cable',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/cable_mint.png',
      baseScale: 0.62,
    ),

    // --- DESK ACCESSORIES & DECOR ---
    'calculator': OfficeItemDef(
      id: 'calculator',
      name: 'Lavender Calculator',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/calculator.png',
      baseScale: 0.64,
    ),
    'calculator_mint': OfficeItemDef(
      id: 'calculator_mint',
      name: 'Mint Finance Calculator',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/calculator_mint.png',
      baseScale: 0.64,
    ),
    'calculator_coral': OfficeItemDef(
      id: 'calculator_coral',
      name: 'Coral Pocket Calculator',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/calculator_coral.png',
      baseScale: 0.64,
    ),
    'desk_lamp': OfficeItemDef(
      id: 'desk_lamp',
      name: 'Brass Desk Lamp',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/desk_lamp.png',
      baseScale: 0.88,
    ),
    'lamp_mint': OfficeItemDef(
      id: 'lamp_mint',
      name: 'Mint Desk Lamp',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/lamp_mint.png',
      baseScale: 0.88,
    ),
    'lamp_coral': OfficeItemDef(
      id: 'lamp_coral',
      name: 'Coral Task Lamp',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/lamp_coral.png',
      baseScale: 0.88,
    ),
    'desk_clock': OfficeItemDef(
      id: 'desk_clock',
      name: 'Mint Desk Clock',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/desk_clock.png',
      baseScale: 0.66,
    ),
    'clock_coral': OfficeItemDef(
      id: 'clock_coral',
      name: 'Coral Desk Clock',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/clock_coral.png',
      baseScale: 0.66,
    ),
    'clock_yellow': OfficeItemDef(
      id: 'clock_yellow',
      name: 'Mustard Desk Clock',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/clock_yellow.png',
      baseScale: 0.66,
    ),
    'succulent': OfficeItemDef(
      id: 'succulent',
      name: 'Terracotta Succulent',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/succulent.png',
      baseScale: 0.64,
    ),
    'succulent_bluepot': OfficeItemDef(
      id: 'succulent_bluepot',
      name: 'Blue-Pot Succulent',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/succulent_bluepot.png',
      baseScale: 0.64,
    ),
    'id_badge': OfficeItemDef(
      id: 'id_badge',
      name: 'Blue Office ID Badge',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/id_badge.png',
      baseScale: 0.64,
    ),
    'badge_coral': OfficeItemDef(
      id: 'badge_coral',
      name: 'Visitor Coral Badge',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/badge_coral.png',
      baseScale: 0.64,
    ),
    'badge_mint': OfficeItemDef(
      id: 'badge_mint',
      name: 'Staff Mint Badge',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/badge_mint.png',
      baseScale: 0.64,
    ),

    // --- COFFEE, MUGS & DRINKWARE ---
    'coffee_mug': OfficeItemDef(
      id: 'coffee_mug',
      name: 'Blue-Striped Mug',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/coffee_mug.png',
      baseScale: 0.58,
    ),
    'mug_mint': OfficeItemDef(
      id: 'mug_mint',
      name: 'Mint-Striped Mug',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/mug_mint.png',
      baseScale: 0.58,
    ),
    'mug_coral': OfficeItemDef(
      id: 'mug_coral',
      name: 'Coral-Striped Mug',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/mug_coral.png',
      baseScale: 0.58,
    ),
    'mug_mustard': OfficeItemDef(
      id: 'mug_mustard',
      name: 'Gold-Striped Mug',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/mug_mustard.png',
      baseScale: 0.58,
    ),
    'water_bottle': OfficeItemDef(
      id: 'water_bottle',
      name: 'Mint Water Bottle',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/water_bottle.png',
      baseScale: 0.70,
    ),
    'bottle_coral': OfficeItemDef(
      id: 'bottle_coral',
      name: 'Coral Flask',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/bottle_coral.png',
      baseScale: 0.70,
    ),
    'bottle_sky': OfficeItemDef(
      id: 'bottle_sky',
      name: 'Sky Tumbler',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/bottle_sky.png',
      baseScale: 0.70,
    ),
    'bottle_yellow': OfficeItemDef(
      id: 'bottle_yellow',
      name: 'Sunny Bottle',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/bottle_yellow.png',
      baseScale: 0.70,
    ),
    'takeaway_cup': OfficeItemDef(
      id: 'takeaway_cup',
      name: 'Kraft Coffee Cup',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/takeaway_cup.png',
      baseScale: 0.60,
    ),
    'takeaway_mint': OfficeItemDef(
      id: 'takeaway_mint',
      name: 'Mint Latte Cup',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/takeaway_mint.png',
      baseScale: 0.60,
    ),
    'takeaway_coral': OfficeItemDef(
      id: 'takeaway_coral',
      name: 'Roast Coffee Cup',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/takeaway_coral.png',
      baseScale: 0.60,
    ),

    // --- OFFICE SNACKS & LUNCH ---
    'donut': OfficeItemDef(
      id: 'donut',
      name: 'Strawberry Donut',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/donut.png',
      baseScale: 0.60,
    ),
    'donut_choco': OfficeItemDef(
      id: 'donut_choco',
      name: 'Chocolate Donut',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/donut_choco.png',
      baseScale: 0.60,
    ),
    'donut_matcha': OfficeItemDef(
      id: 'donut_matcha',
      name: 'Matcha Donut',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/donut_matcha.png',
      baseScale: 0.60,
    ),
    'donut_blueberry': OfficeItemDef(
      id: 'donut_blueberry',
      name: 'Blueberry Donut',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/donut_blueberry.png',
      baseScale: 0.60,
    ),
    'lunch_bag': OfficeItemDef(
      id: 'lunch_bag',
      name: 'Kraft Lunch & Apple',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/lunch_bag.png',
      baseScale: 0.78,
    ),
    'lunch_green': OfficeItemDef(
      id: 'lunch_green',
      name: 'Green-Apple Lunch Pack',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/lunch_green.png',
      baseScale: 0.78,
    ),

    // --- OFFICE BRIEFCASES & BAGS ---
    'briefcase': OfficeItemDef(
      id: 'briefcase',
      name: 'Tan Leather Briefcase',
      categoryKey: 'bags',
      categoryLabel: 'Briefcases',
      assetPath: 'assets/images/items/briefcase.png',
      baseScale: 1.08,
    ),
    'briefcase_navy': OfficeItemDef(
      id: 'briefcase_navy',
      name: 'Navy Executive Case',
      categoryKey: 'bags',
      categoryLabel: 'Briefcases',
      assetPath: 'assets/images/items/briefcase_navy.png',
      baseScale: 1.08,
    ),
    'briefcase_olive': OfficeItemDef(
      id: 'briefcase_olive',
      name: 'Olive Canvas Satchel',
      categoryKey: 'bags',
      categoryLabel: 'Briefcases',
      assetPath: 'assets/images/items/briefcase_olive.png',
      baseScale: 1.08,
    ),
    'briefcase_espresso': OfficeItemDef(
      id: 'briefcase_espresso',
      name: 'Espresso Briefcase',
      categoryKey: 'bags',
      categoryLabel: 'Briefcases',
      assetPath: 'assets/images/items/briefcase_espresso.png',
      baseScale: 1.08,
    ),
  };

  // Calibrated FULL-BLEED surface zones (mapped directly onto desks, tables, counters & floors!)
  // Normalized to the full-bleed gameplay canvas (x in [0.12..0.88], y in [0.40..0.85])
  static const List<RoomZone> _executiveZones = [
    RoomZone(cx: 0.50, cy: 0.55, rx: 0.14, ry: 0.055, weight: 2.2), // Executive desk top
    RoomZone(cx: 0.64, cy: 0.72, rx: 0.17, ry: 0.065, weight: 2.6), // Oval office rug
    RoomZone(cx: 0.25, cy: 0.73, rx: 0.10, ry: 0.055, weight: 1.6), // Low coffee table
    RoomZone(cx: 0.44, cy: 0.80, rx: 0.16, ry: 0.045, weight: 1.8), // Front parquet floor
    RoomZone(cx: 0.78, cy: 0.63, rx: 0.09, ry: 0.055, weight: 1.2), // Sunlit right floor
  ];

  static const List<RoomZone> _techhubZones = [
    RoomZone(cx: 0.72, cy: 0.43, rx: 0.14, ry: 0.04, weight: 2.0),  // Right L-workbench wood top
    RoomZone(cx: 0.34, cy: 0.39, rx: 0.12, ry: 0.035, weight: 1.8), // Left L-workbench wood top
    RoomZone(cx: 0.48, cy: 0.76, rx: 0.24, ry: 0.085, weight: 3.4), // Center blue office rug
    RoomZone(cx: 0.77, cy: 0.72, rx: 0.11, ry: 0.06, weight: 1.5),  // Right wood floor
    RoomZone(cx: 0.22, cy: 0.74, rx: 0.09, ry: 0.055, weight: 1.2), // Left wood floor
  ];

  static const List<RoomZone> _meetingZones = [
    RoomZone(cx: 0.48, cy: 0.61, rx: 0.22, ry: 0.07, weight: 3.6),  // Grand oval conference table top
    RoomZone(cx: 0.78, cy: 0.44, rx: 0.09, ry: 0.035, weight: 1.5), // Credenza top surface
    RoomZone(cx: 0.46, cy: 0.82, rx: 0.20, ry: 0.045, weight: 2.0), // Front floor
    RoomZone(cx: 0.20, cy: 0.78, rx: 0.08, ry: 0.045, weight: 1.1), // Lower-left floor
    RoomZone(cx: 0.80, cy: 0.78, rx: 0.08, ry: 0.045, weight: 1.1), // Lower-right floor
  ];

  static const List<RoomZone> _breakroomZones = [
    RoomZone(cx: 0.60, cy: 0.70, rx: 0.20, ry: 0.07, weight: 3.2),  // Office lunch table top
    RoomZone(cx: 0.22, cy: 0.41, rx: 0.11, ry: 0.035, weight: 1.8), // White stone countertop
    RoomZone(cx: 0.30, cy: 0.77, rx: 0.15, ry: 0.065, weight: 2.3), // Checkered tile floor
    RoomZone(cx: 0.78, cy: 0.56, rx: 0.09, ry: 0.05, weight: 1.3),  // Floor near sunlit window
    RoomZone(cx: 0.46, cy: 0.83, rx: 0.14, ry: 0.04, weight: 1.4),  // Foreground tile floor
  ];

  static const List<RoomZone> _studioZones = [
    RoomZone(cx: 0.42, cy: 0.50, rx: 0.15, ry: 0.055, weight: 2.3), // Drafting worktable
    RoomZone(cx: 0.68, cy: 0.55, rx: 0.13, ry: 0.055, weight: 2.0), // Layout desk
    RoomZone(cx: 0.63, cy: 0.77, rx: 0.17, ry: 0.065, weight: 2.5), // Geometric studio rug
    RoomZone(cx: 0.33, cy: 0.73, rx: 0.16, ry: 0.065, weight: 2.2), // Wide wood studio floor
    RoomZone(cx: 0.18, cy: 0.58, rx: 0.06, ry: 0.05, weight: 1.0),  // Cubby cabinet top
  ];

  static const List<RoomZone> _cubicleZones = [
    RoomZone(cx: 0.72, cy: 0.60, rx: 0.14, ry: 0.06, weight: 2.3),  // Monitor workstation desk
    RoomZone(cx: 0.48, cy: 0.76, rx: 0.20, ry: 0.075, weight: 2.8), // Center office rug
    RoomZone(cx: 0.18, cy: 0.65, rx: 0.06, ry: 0.045, weight: 1.1), // Drawer pedestal top
    RoomZone(cx: 0.30, cy: 0.71, rx: 0.11, ry: 0.06, weight: 1.6),  // Left floor
    RoomZone(cx: 0.74, cy: 0.75, rx: 0.11, ry: 0.055, weight: 1.5), // Front right floor
  ];

  /// 12 handcrafted zero-clone corporate office levels (EVERY item inside a level is 100% unique!).
  static const List<OfficeLevelDef> levels = [
    // Level 1: Corner Executive Office (24 unique items, 5 distinct baskets)
    OfficeLevelDef(
      levelNumber: 1,
      roomTitle: 'Executive Office',
      departmentTag: 'Floor 6 • Management',
      description:
          'Sort scattered folders, mugs, stationery, tech gear, and briefcases into the blue office baskets.',
      roomAsset: 'assets/images/rooms/room_executive.jpg',
      zones: _executiveZones,
      seed: 101,
      coinReward: 30,
      baskets: [
        BasketBlueprint(
          categoryKey: 'folders',
          label: 'Folders',
          itemIds: ['folder', 'folder_mint', 'folder_coral', 'folder_sky', 'folder_lavender'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'drinks',
          label: 'Coffee & Mugs',
          itemIds: ['coffee_mug', 'mug_mint', 'mug_coral', 'takeaway_cup', 'water_bottle'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'stationery',
          label: 'Stationery',
          itemIds: ['stapler', 'scissors', 'ruler_pencil', 'tape_dispenser', 'pen_holder'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'tech',
          label: 'Tech Gear',
          itemIds: ['laptop', 'keyboard', 'mouse', 'headphones', 'smartphone'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'bags',
          label: 'Briefcases',
          itemIds: ['briefcase', 'briefcase_navy', 'briefcase_olive', 'briefcase_espresso'],
          count: 4,
        ),
      ],
    ),

    // Level 2: IT Tech Operations Office (28 unique items, 5 baskets)
    OfficeLevelDef(
      levelNumber: 2,
      roomTitle: 'IT Tech Hub',
      departmentTag: 'Floor 5 • Engineering',
      description:
          'Untangle keyboards, headsets, USB cables, notebooks, and desk tools across the engineering floor.',
      roomAsset: 'assets/images/rooms/room_techhub.jpg',
      zones: _techhubZones,
      seed: 202,
      coinReward: 35,
      baskets: [
        BasketBlueprint(
          categoryKey: 'tech_input',
          label: 'Input Gear',
          itemIds: ['keyboard', 'keyboard_coral', 'mouse', 'mouse_mint', 'mouse_sky'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'cables_audio',
          label: 'Audio & Cables',
          itemIds: ['headphones', 'headphones_coral', 'headphones_mint', 'usb_cable', 'cable_coral', 'cable_mint'],
          count: 6,
        ),
        BasketBlueprint(
          categoryKey: 'notebooks',
          label: 'Notebooks',
          itemIds: ['notebook', 'notebook_coral', 'notebook_sage', 'notebook_mustard', 'notebook_plum'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'desk_gear',
          label: 'Desk Tools',
          itemIds: ['calculator', 'calculator_mint', 'desk_clock', 'desk_lamp', 'id_badge', 'succulent'],
          count: 6,
        ),
        BasketBlueprint(
          categoryKey: 'devices',
          label: 'Work Devices',
          itemIds: ['laptop', 'laptop_gold', 'smartphone', 'smartphone_coral', 'smartphone_lavender', 'clipboard'],
          count: 6,
        ),
      ],
    ),

    // Level 3: Strategy Conference Boardroom (30 unique items, 6 baskets)
    OfficeLevelDef(
      levelNumber: 3,
      roomTitle: 'Strategy Boardroom',
      departmentTag: 'Floor 3 • Conference',
      description:
          'After an all-hands review, clear sticky notes, badges, folders, coffee cups, and briefcases.',
      roomAsset: 'assets/images/rooms/room_meeting.jpg',
      zones: _meetingZones,
      seed: 303,
      coinReward: 40,
      baskets: [
        BasketBlueprint(
          categoryKey: 'sticky',
          label: 'Sticky Notes',
          itemIds: ['sticky_notes', 'sticky_pink', 'sticky_mint', 'sticky_blue'],
          count: 4,
        ),
        BasketBlueprint(
          categoryKey: 'paperwork',
          label: 'Office Files',
          itemIds: ['folder', 'folder_sky', 'folder_coral', 'clipboard', 'clipboard_slate', 'envelope'],
          count: 6,
        ),
        BasketBlueprint(
          categoryKey: 'drinks',
          label: 'Coffee Cups',
          itemIds: ['takeaway_cup', 'takeaway_mint', 'takeaway_coral', 'coffee_mug', 'mug_mustard'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'badges_phones',
          label: 'Badges & Phones',
          itemIds: ['id_badge', 'badge_coral', 'badge_mint', 'smartphone', 'smartphone_coral'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'stationery',
          label: 'Stationery',
          itemIds: ['stapler', 'stapler_teal', 'pen_holder', 'pencup_sky', 'ruler_pencil'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'bags',
          label: 'Exec Gear',
          itemIds: ['briefcase', 'briefcase_navy', 'briefcase_espresso', 'laptop', 'notebook'],
          count: 5,
        ),
      ],
    ),

    // Level 4: Office Pantry & Break Room (30 unique items, 6 baskets)
    OfficeLevelDef(
      levelNumber: 4,
      roomTitle: 'Office Break Room',
      departmentTag: 'Floor 2 • Pantry',
      description:
          'Morning coffee break left donuts, lunch bags, striped mugs, and bottles across every counter.',
      roomAsset: 'assets/images/rooms/room_breakroom.jpg',
      zones: _breakroomZones,
      seed: 404,
      coinReward: 45,
      baskets: [
        BasketBlueprint(
          categoryKey: 'snacks',
          label: 'Donuts & Lunch',
          itemIds: ['donut', 'donut_choco', 'donut_matcha', 'donut_blueberry', 'lunch_bag', 'lunch_green'],
          count: 6,
        ),
        BasketBlueprint(
          categoryKey: 'mugs',
          label: 'Coffee Mugs',
          itemIds: ['coffee_mug', 'mug_mint', 'mug_coral', 'mug_mustard'],
          count: 4,
        ),
        BasketBlueprint(
          categoryKey: 'bottles',
          label: 'Bottles & Cups',
          itemIds: ['water_bottle', 'bottle_coral', 'bottle_sky', 'bottle_yellow', 'takeaway_cup', 'takeaway_mint'],
          count: 6,
        ),
        BasketBlueprint(
          categoryKey: 'badges_tech',
          label: 'Forgotten Tech',
          itemIds: ['smartphone', 'smartphone_lavender', 'headphones', 'id_badge', 'badge_coral'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'reading',
          label: 'Notes & Mail',
          itemIds: ['notebook', 'notebook_coral', 'folder_mint', 'envelope', 'envelope_blue'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'decor',
          label: 'Pantry Decor',
          itemIds: ['desk_clock', 'clock_coral', 'succulent', 'succulent_bluepot'],
          count: 4,
        ),
      ],
    ),

    // Level 5: Creative Agency Office (34 unique items, 6 baskets)
    OfficeLevelDef(
      levelNumber: 5,
      roomTitle: 'Creative Studio',
      departmentTag: 'Floor 4 • Design',
      description:
          'Organize cutting tools, tape dispensers, colorful folders, desk lamps, and sketch notebooks.',
      roomAsset: 'assets/images/rooms/room_studio.jpg',
      zones: _studioZones,
      seed: 505,
      coinReward: 50,
      baskets: [
        BasketBlueprint(
          categoryKey: 'cut_tape',
          label: 'Craft Tools',
          itemIds: ['scissors', 'scissors_coral', 'scissors_yellow', 'tape_dispenser', 'tape_coral', 'tape_sky'],
          count: 6,
        ),
        BasketBlueprint(
          categoryKey: 'pens_rulers',
          label: 'Drawing Gear',
          itemIds: ['ruler_pencil', 'ruler_mint', 'pen_holder', 'pencup_sky', 'pencup_mint', 'stapler_mustard'],
          count: 6,
        ),
        BasketBlueprint(
          categoryKey: 'notebooks',
          label: 'Sketchbooks',
          itemIds: ['notebook', 'notebook_coral', 'notebook_sage', 'notebook_mustard', 'notebook_plum'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'lamps_plants',
          label: 'Lamps & Plants',
          itemIds: ['desk_lamp', 'lamp_mint', 'lamp_coral', 'succulent', 'succulent_bluepot'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'folders',
          label: 'Color Folders',
          itemIds: ['folder', 'folder_mint', 'folder_coral', 'folder_sky', 'folder_lavender', 'sticky_pink'],
          count: 6,
        ),
        BasketBlueprint(
          categoryKey: 'studio_breaks',
          label: 'Studio Treats',
          itemIds: ['coffee_mug', 'mug_mint', 'takeaway_coral', 'donut', 'donut_matcha', 'water_bottle'],
          count: 6,
        ),
      ],
    ),

    // Level 6: Operations Cubicle Workstation (36 unique items, 7 baskets)
    OfficeLevelDef(
      levelNumber: 6,
      roomTitle: 'Operations Desk',
      departmentTag: 'Floor 1 • Operations',
      description:
          'Quarter-end paperwork, calculators, staplers, and electronics piled up around the workstation.',
      roomAsset: 'assets/images/rooms/room_cubicle.jpg',
      zones: _cubicleZones,
      seed: 606,
      coinReward: 55,
      baskets: [
        BasketBlueprint(
          categoryKey: 'staplers_calc',
          label: 'Finance Tools',
          itemIds: ['stapler', 'stapler_teal', 'stapler_mustard', 'calculator', 'calculator_mint', 'calculator_coral'],
          count: 6,
        ),
        BasketBlueprint(
          categoryKey: 'clocks_lamps',
          label: 'Clocks & Lamps',
          itemIds: ['desk_clock', 'clock_coral', 'clock_yellow', 'desk_lamp', 'lamp_mint'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'files',
          label: 'Office Files',
          itemIds: ['folder', 'folder_mint', 'folder_coral', 'folder_sky', 'clipboard', 'envelope'],
          count: 6,
        ),
        BasketBlueprint(
          categoryKey: 'sticky',
          label: 'Notes & Mail',
          itemIds: ['sticky_notes', 'sticky_pink', 'sticky_mint', 'sticky_blue', 'envelope_blue'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'tech',
          label: 'Work Tech',
          itemIds: ['laptop', 'keyboard', 'mouse', 'mouse_mint', 'usb_cable'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'drinks',
          label: 'Desk Drinks',
          itemIds: ['coffee_mug', 'mug_coral', 'bottle_sky', 'takeaway_cup', 'lunch_bag'],
          count: 5,
        ),
        BasketBlueprint(
          categoryKey: 'bags',
          label: 'Briefcases',
          itemIds: ['briefcase', 'briefcase_navy', 'briefcase_olive', 'briefcase_espresso'],
          count: 4,
        ),
      ],
    ),

    // Levels 7–12: Higher density, deeper layers, STILL 100% ZERO CLONES!
    OfficeLevelDef(
      levelNumber: 7,
      roomTitle: 'Director Suite',
      departmentTag: 'Floor 7 • Leadership',
      description:
          'Client dossiers, lamps, executive briefcases, and tech devices fill the corner suite.',
      roomAsset: 'assets/images/rooms/room_executive.jpg',
      zones: _executiveZones,
      seed: 707,
      coinReward: 60,
      baskets: [
        BasketBlueprint(categoryKey: 'f1', label: 'Folders', itemIds: ['folder', 'folder_mint', 'folder_coral', 'folder_sky', 'folder_lavender'], count: 5),
        BasketBlueprint(categoryKey: 'f2', label: 'Notebooks', itemIds: ['notebook', 'notebook_coral', 'notebook_sage', 'notebook_mustard', 'notebook_plum'], count: 5),
        BasketBlueprint(categoryKey: 'f3', label: 'Tech Gear', itemIds: ['laptop', 'laptop_gold', 'keyboard', 'mouse', 'smartphone', 'headphones'], count: 6),
        BasketBlueprint(categoryKey: 'f4', label: 'Desk Decor', itemIds: ['desk_lamp', 'lamp_coral', 'desk_clock', 'clock_yellow', 'succulent', 'succulent_bluepot'], count: 6),
        BasketBlueprint(categoryKey: 'f5', label: 'Stationery', itemIds: ['stapler', 'scissors', 'tape_dispenser', 'ruler_pencil', 'pen_holder', 'calculator'], count: 6),
        BasketBlueprint(categoryKey: 'f6', label: 'Drinks', itemIds: ['coffee_mug', 'mug_mint', 'mug_coral', 'water_bottle', 'bottle_coral', 'takeaway_cup'], count: 6),
        BasketBlueprint(categoryKey: 'f7', label: 'Briefcases', itemIds: ['briefcase', 'briefcase_navy', 'briefcase_olive', 'briefcase_espresso'], count: 4),
      ],
    ),

    OfficeLevelDef(
      levelNumber: 8,
      roomTitle: 'Cloud Ops Center',
      departmentTag: 'Floor 5 • Server Ops',
      description:
          'New hardware deployments covered the IT benches with peripherals, cables, and manuals.',
      roomAsset: 'assets/images/rooms/room_techhub.jpg',
      zones: _techhubZones,
      seed: 808,
      coinReward: 65,
      baskets: [
        BasketBlueprint(categoryKey: 't1', label: 'Input Gear', itemIds: ['keyboard', 'keyboard_coral', 'mouse', 'mouse_mint', 'mouse_sky', 'laptop'], count: 6),
        BasketBlueprint(categoryKey: 't2', label: 'Audio & USB', itemIds: ['headphones', 'headphones_coral', 'headphones_mint', 'usb_cable', 'cable_coral', 'cable_mint'], count: 6),
        BasketBlueprint(categoryKey: 't3', label: 'Phones & ID', itemIds: ['smartphone', 'smartphone_coral', 'smartphone_lavender', 'id_badge', 'badge_coral', 'badge_mint'], count: 6),
        BasketBlueprint(categoryKey: 't4', label: 'Desk Gear', itemIds: ['calculator', 'calculator_mint', 'calculator_coral', 'desk_clock', 'clock_coral', 'clock_yellow'], count: 6),
        BasketBlueprint(categoryKey: 't5', label: 'Manuals', itemIds: ['folder', 'folder_sky', 'notebook', 'notebook_plum', 'clipboard', 'clipboard_slate'], count: 6),
        BasketBlueprint(categoryKey: 't6', label: 'Night Fuel', itemIds: ['coffee_mug', 'mug_mustard', 'takeaway_mint', 'takeaway_coral', 'donut', 'donut_choco'], count: 6),
        BasketBlueprint(categoryKey: 't7', label: 'Cases', itemIds: ['briefcase', 'briefcase_navy', 'briefcase_espresso', 'laptop_gold'], count: 4),
      ],
    ),

    OfficeLevelDef(
      levelNumber: 9,
      roomTitle: 'Annual Summit Hall',
      departmentTag: 'Floor 8 • Grand Room',
      description:
          'Six departments wrapped up the annual summit leaving stacks of notes, mugs, and laptops.',
      roomAsset: 'assets/images/rooms/room_meeting.jpg',
      zones: _meetingZones,
      seed: 909,
      coinReward: 70,
      baskets: [
        BasketBlueprint(categoryKey: 'm1', label: 'Sticky Notes', itemIds: ['sticky_notes', 'sticky_pink', 'sticky_mint', 'sticky_blue', 'envelope', 'envelope_blue'], count: 6),
        BasketBlueprint(categoryKey: 'm2', label: 'Binders', itemIds: ['folder', 'folder_mint', 'folder_coral', 'folder_sky', 'folder_lavender', 'clipboard'], count: 6),
        BasketBlueprint(categoryKey: 'm3', label: 'Coffee Bar', itemIds: ['coffee_mug', 'mug_mint', 'mug_coral', 'mug_mustard', 'takeaway_cup', 'takeaway_coral'], count: 6),
        BasketBlueprint(categoryKey: 'm4', label: 'Snacks', itemIds: ['donut', 'donut_choco', 'donut_matcha', 'donut_blueberry', 'lunch_bag', 'lunch_green'], count: 6),
        BasketBlueprint(categoryKey: 'm5', label: 'Stationery', itemIds: ['stapler', 'stapler_teal', 'scissors', 'tape_sky', 'pen_holder', 'pencup_mint'], count: 6),
        BasketBlueprint(categoryKey: 'm6', label: 'Tech Gear', itemIds: ['laptop', 'laptop_gold', 'headphones', 'smartphone', 'usb_cable', 'mouse_sky'], count: 6),
        BasketBlueprint(categoryKey: 'm7', label: 'Bags & Cases', itemIds: ['briefcase', 'briefcase_navy', 'briefcase_olive', 'briefcase_espresso'], count: 4),
      ],
    ),

    OfficeLevelDef(
      levelNumber: 10,
      roomTitle: 'Team Brunch Pantry',
      departmentTag: 'Floor 2 • Social Pantry',
      description:
          'Clear out the celebratory Friday brunch spread alongside forgotten laptops and ID badges.',
      roomAsset: 'assets/images/rooms/room_breakroom.jpg',
      zones: _breakroomZones,
      seed: 1010,
      coinReward: 75,
      baskets: [
        BasketBlueprint(categoryKey: 'p1', label: 'Sweet Treats', itemIds: ['donut', 'donut_choco', 'donut_matcha', 'donut_blueberry', 'lunch_bag', 'lunch_green'], count: 6),
        BasketBlueprint(categoryKey: 'p2', label: 'Mugs & Cups', itemIds: ['coffee_mug', 'mug_mint', 'mug_coral', 'mug_mustard', 'takeaway_cup', 'takeaway_mint'], count: 6),
        BasketBlueprint(categoryKey: 'p3', label: 'Water Bottles', itemIds: ['water_bottle', 'bottle_coral', 'bottle_sky', 'bottle_yellow', 'takeaway_coral'], count: 5),
        BasketBlueprint(categoryKey: 'p4', label: 'IDs & Phones', itemIds: ['id_badge', 'badge_coral', 'badge_mint', 'smartphone', 'smartphone_coral', 'smartphone_lavender'], count: 6),
        BasketBlueprint(categoryKey: 'p5', label: 'Work Papers', itemIds: ['folder_mint', 'folder_coral', 'notebook_sage', 'notebook_mustard', 'envelope', 'sticky_notes'], count: 6),
        BasketBlueprint(categoryKey: 'p6', label: 'Desk Items', itemIds: ['headphones_mint', 'calculator_coral', 'desk_clock', 'clock_coral', 'succulent', 'succulent_bluepot'], count: 6),
        BasketBlueprint(categoryKey: 'p7', label: 'Office Bags', itemIds: ['briefcase', 'briefcase_olive', 'briefcase_navy', 'laptop', 'keyboard_coral'], count: 5),
      ],
    ),

    OfficeLevelDef(
      levelNumber: 11,
      roomTitle: 'Brand Design Sprint',
      departmentTag: 'Floor 4 • Brand Lab',
      description:
          'Every craft tool, tape roll, lamp, notebook, and coffee cup came out during the sprint.',
      roomAsset: 'assets/images/rooms/room_studio.jpg',
      zones: _studioZones,
      seed: 1111,
      coinReward: 85,
      baskets: [
        BasketBlueprint(categoryKey: 's1', label: 'Cut & Tape', itemIds: ['scissors', 'scissors_coral', 'scissors_yellow', 'tape_dispenser', 'tape_coral', 'tape_sky'], count: 6),
        BasketBlueprint(categoryKey: 's2', label: 'Staple & Rule', itemIds: ['stapler', 'stapler_teal', 'stapler_mustard', 'ruler_pencil', 'ruler_mint', 'pen_holder'], count: 6),
        BasketBlueprint(categoryKey: 's3', label: 'Notebooks', itemIds: ['notebook', 'notebook_coral', 'notebook_sage', 'notebook_mustard', 'notebook_plum', 'clipboard'], count: 6),
        BasketBlueprint(categoryKey: 's4', label: 'Folders', itemIds: ['folder', 'folder_mint', 'folder_coral', 'folder_sky', 'folder_lavender', 'sticky_blue'], count: 6),
        BasketBlueprint(categoryKey: 's5', label: 'Studio Decor', itemIds: ['desk_lamp', 'lamp_mint', 'lamp_coral', 'desk_clock', 'succulent', 'succulent_bluepot'], count: 6),
        BasketBlueprint(categoryKey: 's6', label: 'Tech Tools', itemIds: ['laptop', 'keyboard', 'mouse', 'headphones_coral', 'usb_cable', 'pencup_sky'], count: 6),
        BasketBlueprint(categoryKey: 's7', label: 'Break Treats', itemIds: ['coffee_mug', 'mug_coral', 'water_bottle', 'donut', 'donut_blueberry', 'lunch_green'], count: 6),
      ],
    ),

    OfficeLevelDef(
      levelNumber: 12,
      roomTitle: 'Headquarters Floor',
      departmentTag: 'Floor 9 • Master Shift',
      description:
          'The biggest zero-duplicate office cleanup in the tower. Master every layer and basket.',
      roomAsset: 'assets/images/rooms/room_cubicle.jpg',
      zones: _cubicleZones,
      seed: 1212,
      coinReward: 100,
      baskets: [
        BasketBlueprint(categoryKey: 'h1', label: 'Folders', itemIds: ['folder', 'folder_mint', 'folder_coral', 'folder_sky', 'folder_lavender', 'clipboard'], count: 6),
        BasketBlueprint(categoryKey: 'h2', label: 'Notebooks', itemIds: ['notebook', 'notebook_coral', 'notebook_sage', 'notebook_mustard', 'notebook_plum', 'clipboard_slate'], count: 6),
        BasketBlueprint(categoryKey: 'h3', label: 'Stationery', itemIds: ['stapler', 'stapler_teal', 'scissors', 'scissors_coral', 'tape_dispenser', 'ruler_pencil'], count: 6),
        BasketBlueprint(categoryKey: 'h4', label: 'Tech Gear', itemIds: ['laptop', 'laptop_gold', 'keyboard', 'mouse_mint', 'headphones', 'usb_cable'], count: 6),
        BasketBlueprint(categoryKey: 'h5', label: 'Desk Gear', itemIds: ['calculator', 'calculator_mint', 'desk_lamp', 'lamp_mint', 'desk_clock', 'clock_yellow'], count: 6),
        BasketBlueprint(categoryKey: 'h6', label: 'Coffee & Cups', itemIds: ['coffee_mug', 'mug_mint', 'mug_coral', 'water_bottle', 'bottle_sky', 'takeaway_cup'], count: 6),
        BasketBlueprint(categoryKey: 'h7', label: 'Snacks', itemIds: ['donut', 'donut_choco', 'donut_matcha', 'donut_blueberry', 'lunch_bag', 'lunch_green'], count: 6),
        BasketBlueprint(categoryKey: 'h8', label: 'Office Bags', itemIds: ['briefcase', 'briefcase_navy', 'briefcase_olive', 'briefcase_espresso'], count: 4),
      ],
    ),
  ];

  static OfficeLevelDef getLevel(int levelNumber) {
    if (levelNumber <= levels.length) {
      return levels[levelNumber - 1];
    }
    final baseIdx = (levelNumber - 1) % levels.length;
    final cycle = (levelNumber - 1) ~/ levels.length;
    final template = levels[baseIdx];
    return OfficeLevelDef(
      levelNumber: levelNumber,
      roomTitle: '${template.roomTitle} ${cycle + 1}',
      departmentTag: 'Tower Shift • Level $levelNumber',
      description: template.description,
      roomAsset: template.roomAsset,
      zones: template.zones,
      seed: template.seed + levelNumber * 97,
      coinReward: template.coinReward + cycle * 15,
      baskets: template.baskets,
    );
  }

  /// Spawns zero-duplicate unique items placed naturally across real office furniture & floors.
  static List<PlacedItem> buildLevelItems(OfficeLevelDef level) {
    final rng = Random(level.seed);
    final rawItems = <_PendingSpawn>[];

    for (int bIdx = 0; bIdx < level.baskets.length; bIdx++) {
      final bp = level.baskets[bIdx];
      for (int i = 0; i < bp.count; i++) {
        final itemId = bp.itemIds[i % bp.itemIds.length];
        rawItems.add(_PendingSpawn(
          itemId: itemId,
          categoryKey: bp.categoryKey,
          basketPriority: bIdx,
        ));
      }
    }

    rawItems.shuffle(rng);
    rawItems.sort((a, b) {
      final scoreA = (level.baskets.length - a.basketPriority) * 0.42 + rng.nextDouble() * 2.1;
      final scoreB = (level.baskets.length - b.basketPriority) * 0.42 + rng.nextDouble() * 2.1;
      return scoreA.compareTo(scoreB);
    });

    final totalWeight = level.zones.fold<double>(0.0, (s, z) => s + z.weight);
    final placed = <PlacedItem>[];

    for (int i = 0; i < rawItems.length; i++) {
      final spawn = rawItems[i];
      double pick = rng.nextDouble() * totalWeight;
      RoomZone zone = level.zones.first;
      for (final z in level.zones) {
        pick -= z.weight;
        if (pick <= 0) {
          zone = z;
          break;
        }
      }

      // Spread smoothly across furniture & floor zones with natural gentle pile overlap
      final angle = rng.nextDouble() * pi * 2;
      final radius = pow(rng.nextDouble(), 0.58).toDouble();
      final nx = (zone.cx + cos(angle) * zone.rx * radius).clamp(0.11, 0.89);
      final ny = (zone.cy + sin(angle) * zone.ry * radius).clamp(0.36, 0.85);

      final itemDef = items[spawn.itemId]!;
      final rot = (rng.nextDouble() * 28.0) - 14.0;
      final jitterScale = itemDef.baseScale * (0.96 + rng.nextDouble() * 0.08);

      placed.add(PlacedItem(
        uid: 'L${level.levelNumber}_I${i}_${spawn.itemId}',
        itemId: spawn.itemId,
        categoryKey: spawn.categoryKey,
        normX: nx,
        normY: ny,
        rotationDeg: rot,
        scale: jitterScale,
        layer: i,
      ));
    }

    return placed;
  }

  static const List<AchievementDef> achievements = [
    AchievementDef(
      id: 'first_office',
      title: 'First Desk Cleared',
      description: 'Complete your very first office room cleanup.',
      target: 1,
      coinReward: 50,
      iconKey: 'folder',
    ),
    AchievementDef(
      id: 'tidy_50',
      title: 'Neat Starter',
      description: 'Sort 50 cluttered office items into baskets.',
      target: 50,
      coinReward: 60,
      iconKey: 'sticky_notes',
    ),
    AchievementDef(
      id: 'tidy_200',
      title: 'Supply Specialist',
      description: 'Sort 200 office supplies across any floors.',
      target: 200,
      coinReward: 120,
      iconKey: 'stapler',
    ),
    AchievementDef(
      id: 'tidy_500',
      title: 'Master of Order',
      description: 'Sort 500 office items and keep the building gleaming.',
      target: 500,
      coinReward: 250,
      iconKey: 'briefcase',
    ),
    AchievementDef(
      id: 'combo_5',
      title: 'On Fire Streak',
      description: 'Collect 5 matching items in a row without using the tray.',
      target: 5,
      coinReward: 65,
      iconKey: 'coffee_mug',
    ),
    AchievementDef(
      id: 'combo_10',
      title: 'Spotless Flow',
      description: 'Reach a 10-item uninterrupted matching combo streak.',
      target: 10,
      coinReward: 150,
      iconKey: 'desk_lamp',
    ),
    AchievementDef(
      id: 'levels_3',
      title: 'Boardroom Pro',
      description: 'Clear 3 distinct corporate office rooms.',
      target: 3,
      coinReward: 80,
      iconKey: 'donut',
    ),
    AchievementDef(
      id: 'levels_6',
      title: 'Building Manager',
      description: 'Clear all 6 unique office department rooms.',
      target: 6,
      coinReward: 180,
      iconKey: 'laptop',
    ),
    AchievementDef(
      id: 'levels_12',
      title: 'Chief Tidy Officer',
      description: 'Complete 12 full office shifts.',
      target: 12,
      coinReward: 350,
      iconKey: 'desk_clock',
    ),
    AchievementDef(
      id: 'zero_overflow',
      title: 'Calm Organizer',
      description: 'Finish 3 offices without ever overflowing the tray.',
      target: 3,
      coinReward: 100,
      iconKey: 'succulent',
    ),
  ];

  static const List<DailyRewardDef> dailyRewards = [
    DailyRewardDef(day: 1, title: 'Day 1', coins: 40),
    DailyRewardDef(day: 2, title: 'Day 2', coins: 60, hints: 1),
    DailyRewardDef(day: 3, title: 'Day 3', coins: 85),
    DailyRewardDef(day: 4, title: 'Day 4', coins: 100, gloves: 1),
    DailyRewardDef(day: 5, title: 'Day 5', coins: 125, hints: 2),
    DailyRewardDef(day: 6, title: 'Day 6', coins: 160, gloves: 1),
    DailyRewardDef(day: 7, title: 'Day 7', coins: 300, hints: 2, gloves: 2),
  ];
}

class _PendingSpawn {
  final String itemId;
  final String categoryKey;
  final int basketPriority;

  _PendingSpawn({
    required this.itemId,
    required this.categoryKey,
    required this.basketPriority,
  });
}
