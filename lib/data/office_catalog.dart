import 'dart:math';
import '../models/office_models.dart';

class OfficeCatalog {
  /// 83 warm room-matched office sprites with TRUE-TO-LIFE 2.7x scale ratios
  /// (tiny mouse 0.44 / mug 0.48 / donut 0.52 -> folder 0.72 -> laptop 1.04 -> briefcase 1.18)
  /// and strict real-world surface rules (no donuts/mugs/keyboards/lamps on the floor!).
  static const Map<String, OfficeItemDef> items = {
    // --- FOLDERS & FILES (flat-lying on desks or rug/floor) ---
    'folder': OfficeItemDef(
      id: 'folder',
      name: 'Manila Folder',
      categoryKey: 'folders',
      categoryLabel: 'Folders',
      assetPath: 'assets/images/items/folder.png',
      baseScale: 0.72,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),
    'folder_mint': OfficeItemDef(
      id: 'folder_mint',
      name: 'Sage Project Folder',
      categoryKey: 'folders',
      categoryLabel: 'Folders',
      assetPath: 'assets/images/items/folder_mint.png',
      baseScale: 0.72,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),
    'folder_coral': OfficeItemDef(
      id: 'folder_coral',
      name: 'Terracotta Folder',
      categoryKey: 'folders',
      categoryLabel: 'Folders',
      assetPath: 'assets/images/items/folder_coral.png',
      baseScale: 0.72,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),
    'folder_sky': OfficeItemDef(
      id: 'folder_sky',
      name: 'Slate Blue Folder',
      categoryKey: 'folders',
      categoryLabel: 'Folders',
      assetPath: 'assets/images/items/folder_sky.png',
      baseScale: 0.72,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),
    'folder_lavender': OfficeItemDef(
      id: 'folder_lavender',
      name: 'Plum Archive Folder',
      categoryKey: 'folders',
      categoryLabel: 'Folders',
      assetPath: 'assets/images/items/folder_lavender.png',
      baseScale: 0.72,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),

    // --- NOTEBOOKS ---
    'notebook': OfficeItemDef(
      id: 'notebook',
      name: 'Blue Spiral Notebook',
      categoryKey: 'notebooks',
      categoryLabel: 'Notebooks',
      assetPath: 'assets/images/items/notebook.png',
      baseScale: 0.68,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),
    'notebook_coral': OfficeItemDef(
      id: 'notebook_coral',
      name: 'Coral Spiral Notebook',
      categoryKey: 'notebooks',
      categoryLabel: 'Notebooks',
      assetPath: 'assets/images/items/notebook_coral.png',
      baseScale: 0.68,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),
    'notebook_sage': OfficeItemDef(
      id: 'notebook_sage',
      name: 'Sage Journal',
      categoryKey: 'notebooks',
      categoryLabel: 'Notebooks',
      assetPath: 'assets/images/items/notebook_sage.png',
      baseScale: 0.68,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),
    'notebook_mustard': OfficeItemDef(
      id: 'notebook_mustard',
      name: 'Mustard Planner',
      categoryKey: 'notebooks',
      categoryLabel: 'Notebooks',
      assetPath: 'assets/images/items/notebook_mustard.png',
      baseScale: 0.68,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),
    'notebook_plum': OfficeItemDef(
      id: 'notebook_plum',
      name: 'Plum Meeting Pad',
      categoryKey: 'notebooks',
      categoryLabel: 'Notebooks',
      assetPath: 'assets/images/items/notebook_plum.png',
      baseScale: 0.68,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),

    // --- STICKY NOTES (strictly on desks/tables!) ---
    'sticky_notes': OfficeItemDef(
      id: 'sticky_notes',
      name: 'Yellow Sticky Notes',
      categoryKey: 'sticky_notes',
      categoryLabel: 'Sticky Notes',
      assetPath: 'assets/images/items/sticky_notes.png',
      baseScale: 0.46,
      isUpright: false,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.72,
    ),
    'sticky_pink': OfficeItemDef(
      id: 'sticky_pink',
      name: 'Rose Sticky Notes',
      categoryKey: 'sticky_notes',
      categoryLabel: 'Sticky Notes',
      assetPath: 'assets/images/items/sticky_pink.png',
      baseScale: 0.46,
      isUpright: false,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.72,
    ),
    'sticky_mint': OfficeItemDef(
      id: 'sticky_mint',
      name: 'Sage Sticky Notes',
      categoryKey: 'sticky_notes',
      categoryLabel: 'Sticky Notes',
      assetPath: 'assets/images/items/sticky_mint.png',
      baseScale: 0.46,
      isUpright: false,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.72,
    ),
    'sticky_blue': OfficeItemDef(
      id: 'sticky_blue',
      name: 'Slate Sticky Notes',
      categoryKey: 'sticky_notes',
      categoryLabel: 'Sticky Notes',
      assetPath: 'assets/images/items/sticky_blue.png',
      baseScale: 0.46,
      isUpright: false,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.72,
    ),

    // --- STATIONERY TOOLS ---
    'stapler': OfficeItemDef(
      id: 'stapler',
      name: 'Red Stapler',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/stapler.png',
      baseScale: 0.50,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.74,
    ),
    'stapler_teal': OfficeItemDef(
      id: 'stapler_teal',
      name: 'Teal Stapler',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/stapler_teal.png',
      baseScale: 0.50,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.74,
    ),
    'stapler_mustard': OfficeItemDef(
      id: 'stapler_mustard',
      name: 'Mustard Stapler',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/stapler_mustard.png',
      baseScale: 0.50,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.74,
    ),
    'scissors': OfficeItemDef(
      id: 'scissors',
      name: 'Teal Office Scissors',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/scissors.png',
      baseScale: 0.56,
      isUpright: false,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.68,
    ),
    'scissors_coral': OfficeItemDef(
      id: 'scissors_coral',
      name: 'Coral Scissors',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/scissors_coral.png',
      baseScale: 0.56,
      isUpright: false,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.68,
    ),
    'scissors_yellow': OfficeItemDef(
      id: 'scissors_yellow',
      name: 'Yellow Scissors',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/scissors_yellow.png',
      baseScale: 0.56,
      isUpright: false,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.68,
    ),
    'ruler_pencil': OfficeItemDef(
      id: 'ruler_pencil',
      name: 'Wooden Ruler & Pencil',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/ruler_pencil.png',
      baseScale: 0.64,
      isUpright: false,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.70,
    ),
    'ruler_mint': OfficeItemDef(
      id: 'ruler_mint',
      name: 'Sage Ruler Set',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/ruler_mint.png',
      baseScale: 0.64,
      isUpright: false,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.70,
    ),
    'tape_dispenser': OfficeItemDef(
      id: 'tape_dispenser',
      name: 'Mint Tape Dispenser',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/tape_dispenser.png',
      baseScale: 0.50,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.74,
    ),
    'tape_coral': OfficeItemDef(
      id: 'tape_coral',
      name: 'Coral Tape Dispenser',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/tape_coral.png',
      baseScale: 0.50,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.74,
    ),
    'tape_sky': OfficeItemDef(
      id: 'tape_sky',
      name: 'Sky Tape Dispenser',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/tape_sky.png',
      baseScale: 0.50,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.74,
    ),
    'pen_holder': OfficeItemDef(
      id: 'pen_holder',
      name: 'Coral Pen Cup',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/pen_holder.png',
      baseScale: 0.52,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.54,
    ),
    'pencup_sky': OfficeItemDef(
      id: 'pencup_sky',
      name: 'Sky Pen Cup',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/pencup_sky.png',
      baseScale: 0.52,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.54,
    ),
    'pencup_mint': OfficeItemDef(
      id: 'pencup_mint',
      name: 'Mint Pen Cup',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/pencup_mint.png',
      baseScale: 0.52,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.54,
    ),

    // --- PAPERWORK & MAIL ---
    'clipboard': OfficeItemDef(
      id: 'clipboard',
      name: 'Oak Clipboard',
      categoryKey: 'paperwork',
      categoryLabel: 'Paperwork',
      assetPath: 'assets/images/items/clipboard.png',
      baseScale: 0.72,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),
    'clipboard_slate': OfficeItemDef(
      id: 'clipboard_slate',
      name: 'Slate Clipboard',
      categoryKey: 'paperwork',
      categoryLabel: 'Paperwork',
      assetPath: 'assets/images/items/clipboard_slate.png',
      baseScale: 0.72,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.76,
    ),
    'envelope': OfficeItemDef(
      id: 'envelope',
      name: 'Sealed Envelope',
      categoryKey: 'paperwork',
      categoryLabel: 'Paperwork',
      assetPath: 'assets/images/items/envelope.png',
      baseScale: 0.62,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.74,
    ),
    'envelope_blue': OfficeItemDef(
      id: 'envelope_blue',
      name: 'Express Mail Envelope',
      categoryKey: 'paperwork',
      categoryLabel: 'Paperwork',
      assetPath: 'assets/images/items/envelope_blue.png',
      baseScale: 0.62,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.74,
    ),

    // --- TECH & ELECTRONICS (true real-world ratio: mouse 0.44 vs keyboard 0.88 vs laptop 1.04!) ---
    'laptop': OfficeItemDef(
      id: 'laptop',
      name: 'Silver Work Laptop',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/laptop.png',
      baseScale: 1.04,
      isUpright: true,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.84,
    ),
    'laptop_gold': OfficeItemDef(
      id: 'laptop_gold',
      name: 'Champagne Laptop',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/laptop_gold.png',
      baseScale: 1.04,
      isUpright: true,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.84,
    ),
    'keyboard': OfficeItemDef(
      id: 'keyboard',
      name: 'Blue Mechanical Keyboard',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/keyboard.png',
      baseScale: 0.88,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.84,
    ),
    'keyboard_coral': OfficeItemDef(
      id: 'keyboard_coral',
      name: 'Coral Wireless Keyboard',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/keyboard_coral.png',
      baseScale: 0.88,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.84,
    ),
    'mouse': OfficeItemDef(
      id: 'mouse',
      name: 'Coral Wireless Mouse',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/mouse.png',
      baseScale: 0.44,
      isUpright: false,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.70,
    ),
    'mouse_mint': OfficeItemDef(
      id: 'mouse_mint',
      name: 'Mint Wireless Mouse',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/mouse_mint.png',
      baseScale: 0.44,
      isUpright: false,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.70,
    ),
    'mouse_sky': OfficeItemDef(
      id: 'mouse_sky',
      name: 'Sky Wireless Mouse',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/mouse_sky.png',
      baseScale: 0.44,
      isUpright: false,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.70,
    ),
    'headphones': OfficeItemDef(
      id: 'headphones',
      name: 'Sky Office Headphones',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/headphones.png',
      baseScale: 0.70,
      isUpright: true,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.66,
    ),
    'headphones_coral': OfficeItemDef(
      id: 'headphones_coral',
      name: 'Coral Studio Headset',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/headphones_coral.png',
      baseScale: 0.70,
      isUpright: true,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.66,
    ),
    'headphones_mint': OfficeItemDef(
      id: 'headphones_mint',
      name: 'Mint Call Headset',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/headphones_mint.png',
      baseScale: 0.70,
      isUpright: true,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.66,
    ),
    'smartphone': OfficeItemDef(
      id: 'smartphone',
      name: 'Teal Work Phone',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/smartphone.png',
      baseScale: 0.47,
      isUpright: false,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.70,
    ),
    'smartphone_coral': OfficeItemDef(
      id: 'smartphone_coral',
      name: 'Coral Work Phone',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/smartphone_coral.png',
      baseScale: 0.47,
      isUpright: false,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.70,
    ),
    'smartphone_lavender': OfficeItemDef(
      id: 'smartphone_lavender',
      name: 'Lavender Work Phone',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/smartphone_lavender.png',
      baseScale: 0.47,
      isUpright: false,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.70,
    ),
    'usb_cable': OfficeItemDef(
      id: 'usb_cable',
      name: 'Blue USB-C Cable',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/usb_cable.png',
      baseScale: 0.54,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.74,
    ),
    'cable_coral': OfficeItemDef(
      id: 'cable_coral',
      name: 'Coral Charger Cable',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/cable_coral.png',
      baseScale: 0.54,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.74,
    ),
    'cable_mint': OfficeItemDef(
      id: 'cable_mint',
      name: 'Mint Sync Cable',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/cable_mint.png',
      baseScale: 0.54,
      isUpright: false,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.74,
    ),

    // --- DESK ACCESSORIES & DECOR (strictly on desks/tables!) ---
    'calculator': OfficeItemDef(
      id: 'calculator',
      name: 'Lavender Calculator',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/calculator.png',
      baseScale: 0.54,
      isUpright: false,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.72,
    ),
    'calculator_mint': OfficeItemDef(
      id: 'calculator_mint',
      name: 'Mint Finance Calculator',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/calculator_mint.png',
      baseScale: 0.54,
      isUpright: false,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.72,
    ),
    'calculator_coral': OfficeItemDef(
      id: 'calculator_coral',
      name: 'Coral Pocket Calculator',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/calculator_coral.png',
      baseScale: 0.54,
      isUpright: false,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.72,
    ),
    'desk_lamp': OfficeItemDef(
      id: 'desk_lamp',
      name: 'Brass Desk Lamp',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/desk_lamp.png',
      baseScale: 0.82,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.52,
    ),
    'lamp_mint': OfficeItemDef(
      id: 'lamp_mint',
      name: 'Mint Desk Lamp',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/lamp_mint.png',
      baseScale: 0.82,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.52,
    ),
    'lamp_coral': OfficeItemDef(
      id: 'lamp_coral',
      name: 'Coral Task Lamp',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/lamp_coral.png',
      baseScale: 0.82,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.52,
    ),
    'desk_clock': OfficeItemDef(
      id: 'desk_clock',
      name: 'Mint Desk Clock',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/desk_clock.png',
      baseScale: 0.54,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.60,
    ),
    'clock_coral': OfficeItemDef(
      id: 'clock_coral',
      name: 'Coral Desk Clock',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/clock_coral.png',
      baseScale: 0.54,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.60,
    ),
    'clock_yellow': OfficeItemDef(
      id: 'clock_yellow',
      name: 'Mustard Desk Clock',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/clock_yellow.png',
      baseScale: 0.54,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.60,
    ),
    'succulent': OfficeItemDef(
      id: 'succulent',
      name: 'Terracotta Succulent',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/succulent.png',
      baseScale: 0.50,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.54,
    ),
    'succulent_bluepot': OfficeItemDef(
      id: 'succulent_bluepot',
      name: 'Blue-Pot Succulent',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/succulent_bluepot.png',
      baseScale: 0.50,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.54,
    ),
    'id_badge': OfficeItemDef(
      id: 'id_badge',
      name: 'Blue Office ID Badge',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/id_badge.png',
      baseScale: 0.50,
      isUpright: false,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.66,
    ),
    'badge_coral': OfficeItemDef(
      id: 'badge_coral',
      name: 'Visitor Coral Badge',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/badge_coral.png',
      baseScale: 0.50,
      isUpright: false,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.66,
    ),
    'badge_mint': OfficeItemDef(
      id: 'badge_mint',
      name: 'Staff Mint Badge',
      categoryKey: 'desk_gear',
      categoryLabel: 'Desk Gear',
      assetPath: 'assets/images/items/badge_mint.png',
      baseScale: 0.50,
      isUpright: false,
      surfacePref: SurfacePreference.deskPreferred,
      shadowWidthFactor: 0.66,
    ),

    // --- COFFEE, MUGS & DRINKWARE (open mugs/cups strictly on desks/tables/counters!) ---
    'coffee_mug': OfficeItemDef(
      id: 'coffee_mug',
      name: 'Blue-Striped Mug',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/coffee_mug.png',
      baseScale: 0.48,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.60,
    ),
    'mug_mint': OfficeItemDef(
      id: 'mug_mint',
      name: 'Mint-Striped Mug',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/mug_mint.png',
      baseScale: 0.48,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.60,
    ),
    'mug_coral': OfficeItemDef(
      id: 'mug_coral',
      name: 'Coral-Striped Mug',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/mug_coral.png',
      baseScale: 0.48,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.60,
    ),
    'mug_mustard': OfficeItemDef(
      id: 'mug_mustard',
      name: 'Gold-Striped Mug',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/mug_mustard.png',
      baseScale: 0.48,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.60,
    ),
    'water_bottle': OfficeItemDef(
      id: 'water_bottle',
      name: 'Mint Water Bottle',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/water_bottle.png',
      baseScale: 0.62,
      isUpright: true,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.46,
    ),
    'bottle_coral': OfficeItemDef(
      id: 'bottle_coral',
      name: 'Coral Flask',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/bottle_coral.png',
      baseScale: 0.62,
      isUpright: true,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.46,
    ),
    'bottle_sky': OfficeItemDef(
      id: 'bottle_sky',
      name: 'Sky Tumbler',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/bottle_sky.png',
      baseScale: 0.62,
      isUpright: true,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.46,
    ),
    'bottle_yellow': OfficeItemDef(
      id: 'bottle_yellow',
      name: 'Sunny Bottle',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/bottle_yellow.png',
      baseScale: 0.62,
      isUpright: true,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.46,
    ),
    'takeaway_cup': OfficeItemDef(
      id: 'takeaway_cup',
      name: 'Kraft Coffee Cup',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/takeaway_cup.png',
      baseScale: 0.48,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.52,
    ),
    'takeaway_mint': OfficeItemDef(
      id: 'takeaway_mint',
      name: 'Mint Latte Cup',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/takeaway_mint.png',
      baseScale: 0.48,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.52,
    ),
    'takeaway_coral': OfficeItemDef(
      id: 'takeaway_coral',
      name: 'Roast Coffee Cup',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee & Drinks',
      assetPath: 'assets/images/items/takeaway_coral.png',
      baseScale: 0.48,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.52,
    ),

    // --- OFFICE SNACKS & LUNCH (donuts on plates NEVER on the floor!) ---
    'donut': OfficeItemDef(
      id: 'donut',
      name: 'Strawberry Donut',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/donut.png',
      baseScale: 0.52,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.78,
    ),
    'donut_choco': OfficeItemDef(
      id: 'donut_choco',
      name: 'Chocolate Donut',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/donut_choco.png',
      baseScale: 0.52,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.78,
    ),
    'donut_matcha': OfficeItemDef(
      id: 'donut_matcha',
      name: 'Matcha Donut',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/donut_matcha.png',
      baseScale: 0.52,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.78,
    ),
    'donut_blueberry': OfficeItemDef(
      id: 'donut_blueberry',
      name: 'Blueberry Donut',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/donut_blueberry.png',
      baseScale: 0.52,
      isUpright: true,
      surfacePref: SurfacePreference.deskOnly,
      shadowWidthFactor: 0.78,
    ),
    'lunch_bag': OfficeItemDef(
      id: 'lunch_bag',
      name: 'Kraft Lunch & Apple',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/lunch_bag.png',
      baseScale: 0.74,
      isUpright: true,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.72,
    ),
    'lunch_green': OfficeItemDef(
      id: 'lunch_green',
      name: 'Green-Apple Lunch Pack',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/lunch_green.png',
      baseScale: 0.74,
      isUpright: true,
      surfacePref: SurfacePreference.anySurface,
      shadowWidthFactor: 0.72,
    ),

    // --- OFFICE BRIEFCASES (ALWAYS upright on carpet/floor!) ---
    'briefcase': OfficeItemDef(
      id: 'briefcase',
      name: 'Tan Leather Briefcase',
      categoryKey: 'bags',
      categoryLabel: 'Briefcases',
      assetPath: 'assets/images/items/briefcase.png',
      baseScale: 1.18,
      isUpright: true,
      surfacePref: SurfacePreference.floorOnly,
      shadowWidthFactor: 0.80,
    ),
    'briefcase_navy': OfficeItemDef(
      id: 'briefcase_navy',
      name: 'Navy Executive Case',
      categoryKey: 'bags',
      categoryLabel: 'Briefcases',
      assetPath: 'assets/images/items/briefcase_navy.png',
      baseScale: 1.18,
      isUpright: true,
      surfacePref: SurfacePreference.floorOnly,
      shadowWidthFactor: 0.80,
    ),
    'briefcase_olive': OfficeItemDef(
      id: 'briefcase_olive',
      name: 'Olive Canvas Satchel',
      categoryKey: 'bags',
      categoryLabel: 'Briefcases',
      assetPath: 'assets/images/items/briefcase_olive.png',
      baseScale: 1.18,
      isUpright: true,
      surfacePref: SurfacePreference.floorOnly,
      shadowWidthFactor: 0.80,
    ),
    'briefcase_espresso': OfficeItemDef(
      id: 'briefcase_espresso',
      name: 'Espresso Briefcase',
      categoryKey: 'bags',
      categoryLabel: 'Briefcases',
      assetPath: 'assets/images/items/briefcase_espresso.png',
      baseScale: 1.18,
      isUpright: true,
      surfacePref: SurfacePreference.floorOnly,
      shadowWidthFactor: 0.80,
    ),
  };

  // =========================================================================
  // SAFE-MARGINED INTERIOR SURFACE ANCHOR TABLES (Zero edge overhangs!)
  // =========================================================================

  static const List<SurfaceSlot> _executiveSlots = [
    // Executive Desk Safe Interior (10 well-spaced slots on flat mahogany top)
    SurfaceSlot(0.36, 0.53, SurfaceKind.deskTop, flatTiltDeg: -8),
    SurfaceSlot(0.45, 0.50, SurfaceKind.deskTop, flatTiltDeg: -6),
    SurfaceSlot(0.55, 0.47, SurfaceKind.deskTop, flatTiltDeg: -5),
    SurfaceSlot(0.64, 0.45, SurfaceKind.deskTop, flatTiltDeg: 4),
    SurfaceSlot(0.71, 0.48, SurfaceKind.deskTop, flatTiltDeg: 5),
    SurfaceSlot(0.44, 0.55, SurfaceKind.deskTop, flatTiltDeg: -5),
    SurfaceSlot(0.54, 0.52, SurfaceKind.deskTop, flatTiltDeg: 4),
    SurfaceSlot(0.63, 0.49, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.49, 0.53, SurfaceKind.deskTop, flatTiltDeg: 3),
    SurfaceSlot(0.59, 0.50, SurfaceKind.deskTop, flatTiltDeg: -3),
    // Low Coffee Table Center Safe Interior (strictly centered!)
    SurfaceSlot(0.14, 0.77, SurfaceKind.lowTable, flatTiltDeg: 6),
    // Cream Oval Carpet Safe Interior (zero near desk pedestal or chair!)
    SurfaceSlot(0.59, 0.75, SurfaceKind.rugFloor, flatTiltDeg: -5),
    SurfaceSlot(0.69, 0.72, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.79, 0.71, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.86, 0.74, SurfaceKind.rugFloor, flatTiltDeg: 5),
    SurfaceSlot(0.63, 0.80, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.73, 0.78, SurfaceKind.rugFloor, flatTiltDeg: -5),
    SurfaceSlot(0.82, 0.79, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.70, 0.84, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.79, 0.83, SurfaceKind.rugFloor, flatTiltDeg: 5),
    SurfaceSlot(0.54, 0.82, SurfaceKind.rugFloor, flatTiltDeg: -3),
    SurfaceSlot(0.86, 0.62, SurfaceKind.rugFloor, flatTiltDeg: 4),
  ];

  static const List<SurfaceSlot> _techhubSlots = [
    // Left L-Desk Flat Wood Top (6 interior slots)
    SurfaceSlot(0.24, 0.42, SurfaceKind.deskTop, flatTiltDeg: -7),
    SurfaceSlot(0.34, 0.39, SurfaceKind.deskTop, flatTiltDeg: -6),
    SurfaceSlot(0.43, 0.36, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.52, 0.34, SurfaceKind.deskTop, flatTiltDeg: 4),
    SurfaceSlot(0.32, 0.43, SurfaceKind.deskTop, flatTiltDeg: -5),
    SurfaceSlot(0.44, 0.39, SurfaceKind.deskTop, flatTiltDeg: 3),
    // Right L-Desk Flat Wood Top (cleanly behind/right of navy chair!)
    SurfaceSlot(0.64, 0.37, SurfaceKind.deskTop, flatTiltDeg: 6),
    SurfaceSlot(0.73, 0.40, SurfaceKind.deskTop, flatTiltDeg: 7),
    SurfaceSlot(0.82, 0.43, SurfaceKind.deskTop, flatTiltDeg: 6),
    SurfaceSlot(0.89, 0.46, SurfaceKind.deskTop, flatTiltDeg: 5),
    SurfaceSlot(0.79, 0.46, SurfaceKind.deskTop, flatTiltDeg: 4),
    // Large Round Pale-Blue Office Rug Safe Interior
    SurfaceSlot(0.24, 0.78, SurfaceKind.rugFloor, flatTiltDeg: -5),
    SurfaceSlot(0.34, 0.74, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.45, 0.73, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.56, 0.73, SurfaceKind.rugFloor, flatTiltDeg: 5),
    SurfaceSlot(0.67, 0.75, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.76, 0.78, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.31, 0.82, SurfaceKind.rugFloor, flatTiltDeg: 5),
    SurfaceSlot(0.42, 0.80, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.53, 0.80, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.64, 0.82, SurfaceKind.rugFloor, flatTiltDeg: -5),
    SurfaceSlot(0.73, 0.83, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.48, 0.85, SurfaceKind.rugFloor, flatTiltDeg: -3),
    SurfaceSlot(0.34, 0.63, SurfaceKind.rugFloor, flatTiltDeg: -4),
  ];

  static const List<SurfaceSlot> _meetingSlots = [
    // Grand Oval Conference Table Safe Interior (16 slots strictly inside oak top!)
    SurfaceSlot(0.18, 0.52, SurfaceKind.deskTop, flatTiltDeg: 6),
    SurfaceSlot(0.28, 0.52, SurfaceKind.deskTop, flatTiltDeg: 7),
    SurfaceSlot(0.39, 0.55, SurfaceKind.deskTop, flatTiltDeg: 6),
    SurfaceSlot(0.50, 0.58, SurfaceKind.deskTop, flatTiltDeg: 7),
    SurfaceSlot(0.61, 0.61, SurfaceKind.deskTop, flatTiltDeg: 6),
    SurfaceSlot(0.72, 0.64, SurfaceKind.deskTop, flatTiltDeg: 7),
    SurfaceSlot(0.81, 0.67, SurfaceKind.deskTop, flatTiltDeg: 5),
    SurfaceSlot(0.26, 0.57, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.37, 0.60, SurfaceKind.deskTop, flatTiltDeg: 5),
    SurfaceSlot(0.48, 0.63, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.59, 0.66, SurfaceKind.deskTop, flatTiltDeg: 5),
    SurfaceSlot(0.69, 0.69, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.78, 0.70, SurfaceKind.deskTop, flatTiltDeg: 4),
    SurfaceSlot(0.45, 0.54, SurfaceKind.deskTop, flatTiltDeg: 5),
    SurfaceSlot(0.57, 0.58, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.68, 0.62, SurfaceKind.deskTop, flatTiltDeg: 4),
    // Credenza Top Surface (strictly on top, away from front drawers!)
    SurfaceSlot(0.78, 0.37, SurfaceKind.lowTable, flatTiltDeg: 6),
    SurfaceSlot(0.86, 0.40, SurfaceKind.lowTable, flatTiltDeg: 6),
    // Clean Open Wood Floor (strictly clear of chair wheels!)
    SurfaceSlot(0.14, 0.85, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.74, 0.85, SurfaceKind.rugFloor, flatTiltDeg: -5),
    SurfaceSlot(0.85, 0.83, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.90, 0.80, SurfaceKind.rugFloor, flatTiltDeg: -3),
  ];

  static const List<SurfaceSlot> _breakroomSlots = [
    // White Stone Countertop (strictly ON the flat white top!)
    SurfaceSlot(0.21, 0.37, SurfaceKind.deskTop, flatTiltDeg: -5),
    SurfaceSlot(0.29, 0.39, SurfaceKind.deskTop, flatTiltDeg: 4),
    SurfaceSlot(0.35, 0.41, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.24, 0.41, SurfaceKind.deskTop, flatTiltDeg: 4),
    // Wooden Office Lunch Table Safe Interior (12 slots strictly inside oak rectangle!)
    SurfaceSlot(0.46, 0.73, SurfaceKind.deskTop, flatTiltDeg: -6),
    SurfaceSlot(0.55, 0.70, SurfaceKind.deskTop, flatTiltDeg: -7),
    SurfaceSlot(0.65, 0.67, SurfaceKind.deskTop, flatTiltDeg: -6),
    SurfaceSlot(0.75, 0.64, SurfaceKind.deskTop, flatTiltDeg: -7),
    SurfaceSlot(0.83, 0.63, SurfaceKind.deskTop, flatTiltDeg: -5),
    SurfaceSlot(0.56, 0.75, SurfaceKind.deskTop, flatTiltDeg: 4),
    SurfaceSlot(0.66, 0.72, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.76, 0.69, SurfaceKind.deskTop, flatTiltDeg: 4),
    SurfaceSlot(0.84, 0.67, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.62, 0.77, SurfaceKind.deskTop, flatTiltDeg: -5),
    SurfaceSlot(0.72, 0.74, SurfaceKind.deskTop, flatTiltDeg: 4),
    SurfaceSlot(0.51, 0.72, SurfaceKind.deskTop, flatTiltDeg: -4),
    // Open Checkered Tile Floor (strictly for bags, bottles & folders — NEVER donuts!)
    SurfaceSlot(0.15, 0.75, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.24, 0.74, SurfaceKind.rugFloor, flatTiltDeg: 5),
    SurfaceSlot(0.17, 0.82, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.26, 0.82, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.82, 0.54, SurfaceKind.rugFloor, flatTiltDeg: -4),
  ];

  static const List<SurfaceSlot> _studioSlots = [
    // Drafting & Layout Desk Flat Tops
    SurfaceSlot(0.19, 0.38, SurfaceKind.deskTop, flatTiltDeg: -7),
    SurfaceSlot(0.29, 0.35, SurfaceKind.deskTop, flatTiltDeg: -6),
    SurfaceSlot(0.38, 0.34, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.26, 0.42, SurfaceKind.deskTop, flatTiltDeg: -5),
    SurfaceSlot(0.36, 0.40, SurfaceKind.deskTop, flatTiltDeg: 4),
    SurfaceSlot(0.45, 0.39, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.56, 0.36, SurfaceKind.deskTop, flatTiltDeg: 5),
    SurfaceSlot(0.67, 0.40, SurfaceKind.deskTop, flatTiltDeg: 7),
    SurfaceSlot(0.77, 0.43, SurfaceKind.deskTop, flatTiltDeg: 6),
    SurfaceSlot(0.87, 0.46, SurfaceKind.deskTop, flatTiltDeg: 6),
    SurfaceSlot(0.73, 0.45, SurfaceKind.deskTop, flatTiltDeg: -4),
    // Open Wood Studio Floor & Geometric Rug
    SurfaceSlot(0.19, 0.71, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.31, 0.69, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.45, 0.68, SurfaceKind.rugFloor, flatTiltDeg: -5),
    SurfaceSlot(0.59, 0.69, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.74, 0.68, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.23, 0.78, SurfaceKind.rugFloor, flatTiltDeg: 5),
    SurfaceSlot(0.36, 0.76, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.49, 0.75, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.65, 0.76, SurfaceKind.rugFloor, flatTiltDeg: -5),
    SurfaceSlot(0.78, 0.75, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.58, 0.82, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.70, 0.83, SurfaceKind.rugFloor, flatTiltDeg: -4),
  ];

  static const List<SurfaceSlot> _cubicleSlots = [
    // Monitor Desk Flat Wood Top
    SurfaceSlot(0.67, 0.46, SurfaceKind.deskTop, flatTiltDeg: 6),
    SurfaceSlot(0.77, 0.48, SurfaceKind.deskTop, flatTiltDeg: 7),
    SurfaceSlot(0.86, 0.50, SurfaceKind.deskTop, flatTiltDeg: 5),
    SurfaceSlot(0.72, 0.52, SurfaceKind.deskTop, flatTiltDeg: -4),
    SurfaceSlot(0.82, 0.54, SurfaceKind.deskTop, flatTiltDeg: 4),
    SurfaceSlot(0.90, 0.55, SurfaceKind.deskTop, flatTiltDeg: -3),
    // Large Round Sage Rug & Open Wood Floor
    SurfaceSlot(0.20, 0.74, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.31, 0.71, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.43, 0.69, SurfaceKind.rugFloor, flatTiltDeg: -5),
    SurfaceSlot(0.55, 0.69, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.23, 0.81, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.35, 0.78, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.47, 0.76, SurfaceKind.rugFloor, flatTiltDeg: 5),
    SurfaceSlot(0.59, 0.76, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.70, 0.77, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.81, 0.78, SurfaceKind.rugFloor, flatTiltDeg: -5),
    SurfaceSlot(0.33, 0.84, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.45, 0.84, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.57, 0.84, SurfaceKind.rugFloor, flatTiltDeg: 5),
    SurfaceSlot(0.69, 0.84, SurfaceKind.rugFloor, flatTiltDeg: -4),
    SurfaceSlot(0.80, 0.83, SurfaceKind.rugFloor, flatTiltDeg: 4),
    SurfaceSlot(0.29, 0.64, SurfaceKind.rugFloor, flatTiltDeg: 3),
  ];

  /// 12 handcrafted zero-clone corporate office levels!
  static const List<OfficeLevelDef> levels = [
    OfficeLevelDef(
      levelNumber: 1,
      roomTitle: 'Executive Office',
      departmentTag: 'Floor 6 • Management',
      description:
          'Sort scattered folders, mugs, stationery, tech gear, and briefcases into the blue office baskets.',
      roomAsset: 'assets/images/rooms/room_executive.jpg',
      slots: _executiveSlots,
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
    OfficeLevelDef(
      levelNumber: 2,
      roomTitle: 'IT Tech Hub',
      departmentTag: 'Floor 5 • Engineering',
      description:
          'Untangle keyboards, headsets, USB cables, notebooks, and desk tools across the engineering floor.',
      roomAsset: 'assets/images/rooms/room_techhub.jpg',
      slots: _techhubSlots,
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
    OfficeLevelDef(
      levelNumber: 3,
      roomTitle: 'Strategy Boardroom',
      departmentTag: 'Floor 3 • Conference',
      description:
          'After an all-hands review, clear sticky notes, badges, folders, coffee cups, and briefcases.',
      roomAsset: 'assets/images/rooms/room_meeting.jpg',
      slots: _meetingSlots,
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
    OfficeLevelDef(
      levelNumber: 4,
      roomTitle: 'Office Break Room',
      departmentTag: 'Floor 2 • Pantry',
      description:
          'Morning coffee break left donuts, lunch bags, striped mugs, and bottles across every counter.',
      roomAsset: 'assets/images/rooms/room_breakroom.jpg',
      slots: _breakroomSlots,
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
    OfficeLevelDef(
      levelNumber: 5,
      roomTitle: 'Creative Studio',
      departmentTag: 'Floor 4 • Design',
      description:
          'Organize cutting tools, tape dispensers, colorful folders, desk lamps, and sketch notebooks.',
      roomAsset: 'assets/images/rooms/room_studio.jpg',
      slots: _studioSlots,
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
    OfficeLevelDef(
      levelNumber: 6,
      roomTitle: 'Operations Desk',
      departmentTag: 'Floor 1 • Operations',
      description:
          'Quarter-end paperwork, calculators, staplers, and electronics piled up around the workstation.',
      roomAsset: 'assets/images/rooms/room_cubicle.jpg',
      slots: _cubicleSlots,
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
    OfficeLevelDef(
      levelNumber: 7,
      roomTitle: 'Director Suite',
      departmentTag: 'Floor 7 • Leadership',
      description:
          'Client dossiers, lamps, executive briefcases, and tech devices fill the corner suite.',
      roomAsset: 'assets/images/rooms/room_executive.jpg',
      slots: _executiveSlots,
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
      slots: _techhubSlots,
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
      slots: _meetingSlots,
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
      slots: _breakroomSlots,
      seed: 1010,
      coinReward: 75,
      baskets: [
        BasketBlueprint(categoryKey: 'p1', label: 'Sweet Treats', itemIds: ['donut', 'donut_choco', 'donut_matcha', 'donut_blueberry', 'lunch_bag', 'lunch_green'], count: 6),
        BasketBlueprint(categoryKey: 'p2', label: 'Mugs & Cups', itemIds: ['coffee_mug', 'mug_mint', 'mug_coral', 'mug_mustard', 'takeaway_cup', 'takeaway_mint'], count: 6),
        BasketBlueprint(categoryKey: 'p3', label: 'Bottles', itemIds: ['water_bottle', 'bottle_coral', 'bottle_sky', 'bottle_yellow', 'takeaway_coral'], count: 5),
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
      slots: _studioSlots,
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
      slots: _cubicleSlots,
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
      slots: template.slots,
      seed: template.seed + levelNumber * 97,
      coinReward: template.coinReward + cycle * 15,
      baskets: template.baskets,
    );
  }

  /// Strict Real-World Office Placement Engine:
  /// - `deskOnly` items (donuts, mugs, lamps, keyboards, mice, staplers, clocks, succulents)
  ///   NEVER spill onto the floor — they ALWAYS sit cleanly on desks/tables/counters!
  /// - `floorOnly` items (briefcases) ALWAYS stand upright inside the open carpet/floor!
  /// - Upright objects stay strictly 0 deg; flat items align to surface contours.
  /// - Overflow creates natural overlapping desk/rug piles strictly on matching surface types.
  static List<PlacedItem> buildLevelItems(OfficeLevelDef level) {
    final rng = Random(level.seed);
    final rawSpawns = <_PendingSpawn>[];

    for (int bIdx = 0; bIdx < level.baskets.length; bIdx++) {
      final bp = level.baskets[bIdx];
      for (int i = 0; i < bp.count; i++) {
        final itemId = bp.itemIds[i % bp.itemIds.length];
        rawSpawns.add(_PendingSpawn(
          itemId: itemId,
          categoryKey: bp.categoryKey,
          basketPriority: bIdx,
        ));
      }
    }

    final allDeskSlots = level.slots
        .where((s) => s.kind == SurfaceKind.deskTop || s.kind == SurfaceKind.lowTable)
        .toList();
    final allFloorSlots = level.slots
        .where((s) => s.kind == SurfaceKind.rugFloor)
        .toList();

    final freeDesk = List<SurfaceSlot>.from(allDeskSlots)..shuffle(rng);
    final freeFloor = List<SurfaceSlot>.from(allFloorSlots)..shuffle(rng);

    final deskOnlyItems = <_PendingSpawn>[];
    final floorOnlyItems = <_PendingSpawn>[];
    final deskPrefItems = <_PendingSpawn>[];
    final anyItems = <_PendingSpawn>[];

    for (final s in rawSpawns) {
      final pref = items[s.itemId]!.surfacePref;
      switch (pref) {
        case SurfacePreference.deskOnly:
          deskOnlyItems.add(s);
          break;
        case SurfacePreference.floorOnly:
          floorOnlyItems.add(s);
          break;
        case SurfacePreference.deskPreferred:
          deskPrefItems.add(s);
          break;
        case SurfacePreference.anySurface:
          anyItems.add(s);
          break;
      }
    }
    deskOnlyItems.shuffle(rng);
    floorOnlyItems.shuffle(rng);
    deskPrefItems.shuffle(rng);
    anyItems.shuffle(rng);

    final assigned = <_PlacedAnchor>[];
    final slotUsage = <SurfaceSlot, int>{};

    void placeOnSlot(_PendingSpawn sp, SurfaceSlot slot) {
      final def = items[sp.itemId]!;
      final usedCount = slotUsage[slot] ?? 0;
      slotUsage[slot] = usedCount + 1;

      // Subtle natural pile offset when sharing a desk/rug slot (stays strictly INSIDE contour!)
      final dxPile = usedCount == 0 ? 0.0 : ((usedCount.isOdd ? 1 : -1) * 0.018);
      final dyPile = usedCount == 0 ? 0.0 : (-usedCount * 0.011);
      final jx = (rng.nextDouble() - 0.5) * 0.010;
      final jy = (rng.nextDouble() - 0.5) * 0.008;

      final nx = (slot.x + dxPile + jx).clamp(0.11, 0.90);
      final ny = (slot.y + dyPile + jy).clamp(0.32, 0.86);

      final double rot = def.isUpright
          ? 0.0
          : (slot.flatTiltDeg + (rng.nextDouble() - 0.5) * 6.0).clamp(-10.0, 10.0);

      assigned.add(_PlacedAnchor(
        spawn: sp,
        slot: slot,
        x: nx,
        y: ny,
        rot: rot,
        scale: def.baseScale,
        stackLevel: usedCount,
      ));
    }

    // 1. STRICT deskOnly items ALWAYS go on desks/tables/counters (never floor!)
    int deskWrapIdx = 0;
    for (final sp in deskOnlyItems) {
      final slot = freeDesk.isNotEmpty
          ? freeDesk.removeAt(0)
          : allDeskSlots[deskWrapIdx++ % allDeskSlots.length];
      placeOnSlot(sp, slot);
    }

    // 2. STRICT floorOnly items (briefcases) ALWAYS go on rug/floor!
    int floorWrapIdx = 0;
    for (final sp in floorOnlyItems) {
      final slot = freeFloor.isNotEmpty
          ? freeFloor.removeAt(0)
          : allFloorSlots[floorWrapIdx++ % allFloorSlots.length];
      placeOnSlot(sp, slot);
    }

    // 3. deskPreferred items (laptops, phones, scissors, rulers, badges) take remaining desk slots first
    for (final sp in deskPrefItems) {
      final slot = freeDesk.isNotEmpty
          ? freeDesk.removeAt(0)
          : (freeFloor.isNotEmpty
              ? freeFloor.removeAt(0)
              : allDeskSlots[deskWrapIdx++ % allDeskSlots.length]);
      placeOnSlot(sp, slot);
    }

    // 4. anySurface items (folders, notebooks, clipboards, envelopes, bottles, lunch bags, cables, headphones)
    for (final sp in anyItems) {
      final slot = freeFloor.isNotEmpty
          ? freeFloor.removeAt(0)
          : (freeDesk.isNotEmpty
              ? freeDesk.removeAt(0)
              : allFloorSlots[floorWrapIdx++ % allFloorSlots.length]);
      placeOnSlot(sp, slot);
    }

    // 5. True 2.5D back-to-front isometric depth sort (stack level, then normY)
    assigned.sort((a, b) {
      final sCmp = a.stackLevel.compareTo(b.stackLevel);
      if (sCmp != 0) return sCmp;
      return a.y.compareTo(b.y);
    });

    return List<PlacedItem>.generate(assigned.length, (i) {
      final a = assigned[i];
      return PlacedItem(
        uid: 'L${level.levelNumber}_I${i}_${a.spawn.itemId}',
        itemId: a.spawn.itemId,
        categoryKey: a.spawn.categoryKey,
        normX: a.x,
        normY: a.y,
        rotationDeg: a.rot,
        scale: a.scale,
        layer: i,
      );
    });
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

class _PlacedAnchor {
  final _PendingSpawn spawn;
  final SurfaceSlot slot;
  final double x;
  final double y;
  final double rot;
  final double scale;
  final int stackLevel;

  _PlacedAnchor({
    required this.spawn,
    required this.slot,
    required this.x,
    required this.y,
    required this.rot,
    required this.scale,
    required this.stackLevel,
  });
}
