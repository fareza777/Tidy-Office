import 'dart:math';
import '../models/office_models.dart';

class OfficeCatalog {
  static const Map<String, OfficeItemDef> items = {
    // Sheet 1 — Documents & Stationery
    'folder': OfficeItemDef(
      id: 'folder',
      name: 'Document Folder',
      categoryKey: 'folders',
      categoryLabel: 'Folders',
      assetPath: 'assets/images/items/folder.png',
      baseScale: 1.05,
    ),
    'notebook': OfficeItemDef(
      id: 'notebook',
      name: 'Spiral Notebook',
      categoryKey: 'notebooks',
      categoryLabel: 'Notebooks',
      assetPath: 'assets/images/items/notebook.png',
      baseScale: 1.0,
    ),
    'sticky_notes': OfficeItemDef(
      id: 'sticky_notes',
      name: 'Sticky Notes',
      categoryKey: 'sticky_notes',
      categoryLabel: 'Sticky Notes',
      assetPath: 'assets/images/items/sticky_notes.png',
      baseScale: 0.92,
    ),
    'stapler': OfficeItemDef(
      id: 'stapler',
      name: 'Red Stapler',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/stapler.png',
      baseScale: 0.95,
    ),
    'clipboard': OfficeItemDef(
      id: 'clipboard',
      name: 'Clipboard',
      categoryKey: 'documents',
      categoryLabel: 'Documents',
      assetPath: 'assets/images/items/clipboard.png',
      baseScale: 1.05,
    ),
    'envelope': OfficeItemDef(
      id: 'envelope',
      name: 'Mail Envelope',
      categoryKey: 'mail',
      categoryLabel: 'Office Mail',
      assetPath: 'assets/images/items/envelope.png',
      baseScale: 0.95,
    ),
    'scissors': OfficeItemDef(
      id: 'scissors',
      name: 'Office Scissors',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/scissors.png',
      baseScale: 0.96,
    ),
    'ruler_pencil': OfficeItemDef(
      id: 'ruler_pencil',
      name: 'Ruler & Pencil',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/ruler_pencil.png',
      baseScale: 1.0,
    ),
    'tape_dispenser': OfficeItemDef(
      id: 'tape_dispenser',
      name: 'Tape Dispenser',
      categoryKey: 'stationery',
      categoryLabel: 'Stationery',
      assetPath: 'assets/images/items/tape_dispenser.png',
      baseScale: 0.92,
    ),

    // Sheet 2 — Tech & Desk Gear
    'laptop': OfficeItemDef(
      id: 'laptop',
      name: 'Work Laptop',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/laptop.png',
      baseScale: 1.18,
    ),
    'keyboard': OfficeItemDef(
      id: 'keyboard',
      name: 'Wireless Keyboard',
      categoryKey: 'tech',
      categoryLabel: 'Tech Gear',
      assetPath: 'assets/images/items/keyboard.png',
      baseScale: 1.12,
    ),
    'mouse': OfficeItemDef(
      id: 'mouse',
      name: 'Wireless Mouse',
      categoryKey: 'accessories',
      categoryLabel: 'Accessories',
      assetPath: 'assets/images/items/mouse.png',
      baseScale: 0.85,
    ),
    'headphones': OfficeItemDef(
      id: 'headphones',
      name: 'Office Headphones',
      categoryKey: 'headphones',
      categoryLabel: 'Headphones',
      assetPath: 'assets/images/items/headphones.png',
      baseScale: 1.04,
    ),
    'calculator': OfficeItemDef(
      id: 'calculator',
      name: 'Pocket Calculator',
      categoryKey: 'desk_tools',
      categoryLabel: 'Desk Tools',
      assetPath: 'assets/images/items/calculator.png',
      baseScale: 0.92,
    ),
    'smartphone': OfficeItemDef(
      id: 'smartphone',
      name: 'Work Phone',
      categoryKey: 'phones',
      categoryLabel: 'Work Phones',
      assetPath: 'assets/images/items/smartphone.png',
      baseScale: 0.88,
    ),
    'desk_lamp': OfficeItemDef(
      id: 'desk_lamp',
      name: 'Desk Lamp',
      categoryKey: 'decor',
      categoryLabel: 'Desk Decor',
      assetPath: 'assets/images/items/desk_lamp.png',
      baseScale: 1.08,
    ),
    'desk_clock': OfficeItemDef(
      id: 'desk_clock',
      name: 'Desk Clock',
      categoryKey: 'clocks',
      categoryLabel: 'Desk Clocks',
      assetPath: 'assets/images/items/desk_clock.png',
      baseScale: 0.96,
    ),
    'usb_cable': OfficeItemDef(
      id: 'usb_cable',
      name: 'Charging Cable',
      categoryKey: 'cables',
      categoryLabel: 'Cables',
      assetPath: 'assets/images/items/usb_cable.png',
      baseScale: 0.92,
    ),

    // Sheet 3 — Pantry, Storage & Office Life
    'coffee_mug': OfficeItemDef(
      id: 'coffee_mug',
      name: 'Coffee Mug',
      categoryKey: 'mugs',
      categoryLabel: 'Coffee Mugs',
      assetPath: 'assets/images/items/coffee_mug.png',
      baseScale: 0.92,
    ),
    'water_bottle': OfficeItemDef(
      id: 'water_bottle',
      name: 'Water Bottle',
      categoryKey: 'drinks',
      categoryLabel: 'Drinkware',
      assetPath: 'assets/images/items/water_bottle.png',
      baseScale: 0.98,
    ),
    'takeaway_cup': OfficeItemDef(
      id: 'takeaway_cup',
      name: 'Coffee Cup',
      categoryKey: 'drinks',
      categoryLabel: 'Coffee Cups',
      assetPath: 'assets/images/items/takeaway_cup.png',
      baseScale: 0.92,
    ),
    'donut': OfficeItemDef(
      id: 'donut',
      name: 'Break Donut',
      categoryKey: 'snacks',
      categoryLabel: 'Office Snacks',
      assetPath: 'assets/images/items/donut.png',
      baseScale: 0.94,
    ),
    'lunch_bag': OfficeItemDef(
      id: 'lunch_bag',
      name: 'Lunch Bag',
      categoryKey: 'snacks',
      categoryLabel: 'Lunch Packs',
      assetPath: 'assets/images/items/lunch_bag.png',
      baseScale: 1.04,
    ),
    'briefcase': OfficeItemDef(
      id: 'briefcase',
      name: 'Leather Briefcase',
      categoryKey: 'bags',
      categoryLabel: 'Briefcases',
      assetPath: 'assets/images/items/briefcase.png',
      baseScale: 1.15,
    ),
    'succulent': OfficeItemDef(
      id: 'succulent',
      name: 'Desk Succulent',
      categoryKey: 'plants',
      categoryLabel: 'Desk Plants',
      assetPath: 'assets/images/items/succulent.png',
      baseScale: 0.94,
    ),
    'id_badge': OfficeItemDef(
      id: 'id_badge',
      name: 'Office ID Badge',
      categoryKey: 'badges',
      categoryLabel: 'ID Badges',
      assetPath: 'assets/images/items/id_badge.png',
      baseScale: 0.95,
    ),
    'pen_holder': OfficeItemDef(
      id: 'pen_holder',
      name: 'Pen Cup',
      categoryKey: 'pen_cups',
      categoryLabel: 'Pen Cups',
      assetPath: 'assets/images/items/pen_holder.png',
      baseScale: 0.95,
    ),
  };

  // Calibrated isometric interior zones for each of our 6 generated rooms
  static const List<RoomZone> _cubicleZones = [
    RoomZone(cx: 0.47, cy: 0.65, rx: 0.16, ry: 0.06, weight: 2.4), // Center round rug
    RoomZone(cx: 0.64, cy: 0.54, rx: 0.12, ry: 0.05, weight: 2.0), // Wooden desk surface
    RoomZone(cx: 0.30, cy: 0.61, rx: 0.08, ry: 0.05, weight: 1.3), // Floor near cabinet
    RoomZone(cx: 0.21, cy: 0.56, rx: 0.05, ry: 0.03, weight: 0.8), // Drawer top
    RoomZone(cx: 0.72, cy: 0.62, rx: 0.09, ry: 0.04, weight: 1.2), // Front right floor
  ];

  static const List<RoomZone> _executiveZones = [
    RoomZone(cx: 0.60, cy: 0.65, rx: 0.14, ry: 0.055, weight: 2.3), // Oval carpet
    RoomZone(cx: 0.51, cy: 0.54, rx: 0.11, ry: 0.045, weight: 2.0), // Executive desk
    RoomZone(cx: 0.34, cy: 0.65, rx: 0.09, ry: 0.045, weight: 1.4), // Coffee table
    RoomZone(cx: 0.48, cy: 0.71, rx: 0.12, ry: 0.04, weight: 1.5),  // Foreground parquet
    RoomZone(cx: 0.73, cy: 0.59, rx: 0.08, ry: 0.04, weight: 1.0),  // Right sunlit floor
  ];

  static const List<RoomZone> _breakroomZones = [
    RoomZone(cx: 0.56, cy: 0.62, rx: 0.13, ry: 0.055, weight: 2.4), // Lunch table
    RoomZone(cx: 0.28, cy: 0.53, rx: 0.10, ry: 0.045, weight: 1.8), // Kitchen counter
    RoomZone(cx: 0.45, cy: 0.69, rx: 0.14, ry: 0.05, weight: 2.0),  // Checkered tile floor
    RoomZone(cx: 0.69, cy: 0.63, rx: 0.09, ry: 0.045, weight: 1.3), // Right floor near window
    RoomZone(cx: 0.36, cy: 0.62, rx: 0.08, ry: 0.04, weight: 1.2),  // Between counter & table
  ];

  static const List<RoomZone> _meetingZones = [
    RoomZone(cx: 0.48, cy: 0.58, rx: 0.16, ry: 0.06, weight: 2.6), // Oval conference table
    RoomZone(cx: 0.64, cy: 0.49, rx: 0.09, ry: 0.04, weight: 1.5), // Credenza top
    RoomZone(cx: 0.48, cy: 0.70, rx: 0.14, ry: 0.045, weight: 1.8), // Foreground floor
    RoomZone(cx: 0.29, cy: 0.62, rx: 0.09, ry: 0.04, weight: 1.2),  // Left floor
    RoomZone(cx: 0.72, cy: 0.61, rx: 0.08, ry: 0.04, weight: 1.2),  // Right sunlit floor
  ];

  static const List<RoomZone> _studioZones = [
    RoomZone(cx: 0.44, cy: 0.50, rx: 0.12, ry: 0.045, weight: 2.1), // Drafting desk
    RoomZone(cx: 0.61, cy: 0.53, rx: 0.10, ry: 0.045, weight: 1.8), // Side layout desk
    RoomZone(cx: 0.57, cy: 0.67, rx: 0.14, ry: 0.055, weight: 2.3), // Geometric rug
    RoomZone(cx: 0.36, cy: 0.63, rx: 0.11, ry: 0.05, weight: 1.6),  // Center wood floor
    RoomZone(cx: 0.21, cy: 0.54, rx: 0.06, ry: 0.035, weight: 0.9), // Cubby shelf top
  ];

  static const List<RoomZone> _techhubZones = [
    RoomZone(cx: 0.49, cy: 0.64, rx: 0.15, ry: 0.055, weight: 2.5), // Round pale-blue rug
    RoomZone(cx: 0.60, cy: 0.52, rx: 0.11, ry: 0.045, weight: 2.0), // Right workbench
    RoomZone(cx: 0.44, cy: 0.49, rx: 0.09, ry: 0.04, weight: 1.6),  // Back workbench
    RoomZone(cx: 0.69, cy: 0.61, rx: 0.09, ry: 0.045, weight: 1.4), // Right floor
    RoomZone(cx: 0.31, cy: 0.63, rx: 0.08, ry: 0.04, weight: 1.2),  // Left floor near racks
  ];

  static const List<OfficeLevelDef> levels = [
    // Level 1: Gentle warm intro (20 items, 4 baskets)
    OfficeLevelDef(
      levelNumber: 1,
      roomTitle: 'Sunny Cubicle',
      departmentTag: 'Floor 1 • Operations',
      description:
          'Morning mail and project folders have taken over your sunlit starter desk. Sort matching supplies into each blue organizer basket to restore a calm workspace.',
      roomAsset: 'assets/images/rooms/room_cubicle.jpg',
      zones: _cubicleZones,
      seed: 101,
      coinReward: 25,
      baskets: [
        BasketBlueprint(categoryKey: 'mugs', label: 'Coffee Mug', itemIds: ['coffee_mug'], count: 4),
        BasketBlueprint(categoryKey: 'folders', label: 'Folder', itemIds: ['folder'], count: 5),
        BasketBlueprint(categoryKey: 'stationery', label: 'Stationery', itemIds: ['stapler', 'scissors', 'ruler_pencil'], count: 6),
        BasketBlueprint(categoryKey: 'notebooks', label: 'Notebook', itemIds: ['notebook'], count: 5),
      ],
    ),
    // Level 2: Executive Office (26 items, 5 baskets)
    OfficeLevelDef(
      levelNumber: 2,
      roomTitle: 'Corner Executive',
      departmentTag: 'Floor 2 • Management',
      description:
          'Before the afternoon board review begins, clear the mahogany desk and parquet floor of scattered briefcases, reports, desk clocks, and stray espresso cups.',
      roomAsset: 'assets/images/rooms/room_executive.jpg',
      zones: _executiveZones,
      seed: 202,
      coinReward: 30,
      baskets: [
        BasketBlueprint(categoryKey: 'briefcases', label: 'Briefcase', itemIds: ['briefcase'], count: 4),
        BasketBlueprint(categoryKey: 'documents', label: 'Clipboard', itemIds: ['clipboard'], count: 5),
        BasketBlueprint(categoryKey: 'clocks', label: 'Desk Clock', itemIds: ['desk_clock'], count: 5),
        BasketBlueprint(categoryKey: 'mail', label: 'Envelope', itemIds: ['envelope'], count: 6),
        BasketBlueprint(categoryKey: 'tech', label: 'Laptop', itemIds: ['laptop'], count: 6),
      ],
    ),
    // Level 3: Pantry & Break Room (30 items, 5 baskets)
    OfficeLevelDef(
      levelNumber: 3,
      roomTitle: 'Office Break Room',
      departmentTag: 'Floor 2 • Pantry',
      description:
          'The mid-morning coffee rush left donuts, lunch bags, mugs, and reusable bottles piled across every counter. Sort the break room back to spotless shine.',
      roomAsset: 'assets/images/rooms/room_breakroom.jpg',
      zones: _breakroomZones,
      seed: 303,
      coinReward: 35,
      baskets: [
        BasketBlueprint(categoryKey: 'donuts', label: 'Donut', itemIds: ['donut'], count: 6),
        BasketBlueprint(categoryKey: 'cups', label: 'Coffee Cup', itemIds: ['takeaway_cup'], count: 6),
        BasketBlueprint(categoryKey: 'bottles', label: 'Water Bottle', itemIds: ['water_bottle'], count: 6),
        BasketBlueprint(categoryKey: 'lunch', label: 'Lunch Bag', itemIds: ['lunch_bag'], count: 6),
        BasketBlueprint(categoryKey: 'mugs', label: 'Coffee Mug', itemIds: ['coffee_mug'], count: 6),
      ],
    ),
    // Level 4: Conference & Meeting Room (33 items, 6 baskets)
    OfficeLevelDef(
      levelNumber: 4,
      roomTitle: 'Strategy Boardroom',
      departmentTag: 'Floor 3 • Conference',
      description:
          'A marathon planning session left sticky notes, clipboards, ID badges, and work phones stacked high around the conference table. Dig through the piles carefully.',
      roomAsset: 'assets/images/rooms/room_meeting.jpg',
      zones: _meetingZones,
      seed: 404,
      coinReward: 40,
      baskets: [
        BasketBlueprint(categoryKey: 'sticky', label: 'Sticky Notes', itemIds: ['sticky_notes'], count: 6),
        BasketBlueprint(categoryKey: 'badges', label: 'ID Badge', itemIds: ['id_badge'], count: 5),
        BasketBlueprint(categoryKey: 'phones', label: 'Work Phone', itemIds: ['smartphone'], count: 6),
        BasketBlueprint(categoryKey: 'folders', label: 'Folder', itemIds: ['folder'], count: 5),
        BasketBlueprint(categoryKey: 'cups', label: 'Coffee Cup', itemIds: ['takeaway_cup'], count: 5),
        BasketBlueprint(categoryKey: 'notebooks', label: 'Notebook', itemIds: ['notebook'], count: 6),
      ],
    ),
    // Level 5: Creative Design Studio (36 items, 6 baskets)
    OfficeLevelDef(
      levelNumber: 5,
      roomTitle: 'Creative Studio',
      departmentTag: 'Floor 4 • Design',
      description:
          'Drafting tools, tape dispensers, scissors, pen cups, and potted succulents are tangled across the sunlit studio loft. Restore clean creative harmony.',
      roomAsset: 'assets/images/rooms/room_studio.jpg',
      zones: _studioZones,
      seed: 505,
      coinReward: 45,
      baskets: [
        BasketBlueprint(categoryKey: 'scissors', label: 'Scissors', itemIds: ['scissors'], count: 6),
        BasketBlueprint(categoryKey: 'tape', label: 'Tape', itemIds: ['tape_dispenser'], count: 6),
        BasketBlueprint(categoryKey: 'rulers', label: 'Ruler Set', itemIds: ['ruler_pencil'], count: 6),
        BasketBlueprint(categoryKey: 'plants', label: 'Succulent', itemIds: ['succulent'], count: 6),
        BasketBlueprint(categoryKey: 'pencups', label: 'Pen Cup', itemIds: ['pen_holder'], count: 6),
        BasketBlueprint(categoryKey: 'lamps', label: 'Desk Lamp', itemIds: ['desk_lamp'], count: 6),
      ],
    ),
    // Level 6: IT Tech Hub (38 items, 6 baskets)
    OfficeLevelDef(
      levelNumber: 6,
      roomTitle: 'IT Tech Hub',
      departmentTag: 'Floor 5 • Engineering',
      description:
          'New workstation rollouts buried the engineering benches in keyboards, cables, headphones, and mice. Plan every tap so your holding tray never overflows.',
      roomAsset: 'assets/images/rooms/room_techhub.jpg',
      zones: _techhubZones,
      seed: 606,
      coinReward: 50,
      baskets: [
        BasketBlueprint(categoryKey: 'cables', label: 'USB Cable', itemIds: ['usb_cable'], count: 7),
        BasketBlueprint(categoryKey: 'mice', label: 'Mouse', itemIds: ['mouse'], count: 6),
        BasketBlueprint(categoryKey: 'keyboards', label: 'Keyboard', itemIds: ['keyboard'], count: 6),
        BasketBlueprint(categoryKey: 'headphones', label: 'Headphones', itemIds: ['headphones'], count: 6),
        BasketBlueprint(categoryKey: 'laptops', label: 'Laptop', itemIds: ['laptop'], count: 6),
        BasketBlueprint(categoryKey: 'calculators', label: 'Calculator', itemIds: ['calculator'], count: 7),
      ],
    ),
    // Level 7: Quarter-End Cubicle Rush (42 items, 7 baskets)
    OfficeLevelDef(
      levelNumber: 7,
      roomTitle: 'Quarter-End Desk',
      departmentTag: 'Floor 1 • Finance Wing',
      description:
          'Quarterly reporting has doubled the paper trail across the cubicle rug and filing cabinets. Peel back upper layers to uncover the buried calculators and stamps.',
      roomAsset: 'assets/images/rooms/room_cubicle.jpg',
      zones: _cubicleZones,
      seed: 707,
      coinReward: 55,
      baskets: [
        BasketBlueprint(categoryKey: 'staplers', label: 'Stapler', itemIds: ['stapler'], count: 6),
        BasketBlueprint(categoryKey: 'calculators', label: 'Calculator', itemIds: ['calculator'], count: 6),
        BasketBlueprint(categoryKey: 'envelopes', label: 'Envelope', itemIds: ['envelope'], count: 6),
        BasketBlueprint(categoryKey: 'sticky', label: 'Sticky Notes', itemIds: ['sticky_notes'], count: 6),
        BasketBlueprint(categoryKey: 'clipboards', label: 'Clipboard', itemIds: ['clipboard'], count: 6),
        BasketBlueprint(categoryKey: 'mugs', label: 'Coffee Mug', itemIds: ['coffee_mug'], count: 6),
        BasketBlueprint(categoryKey: 'folders', label: 'Folder', itemIds: ['folder'], count: 6),
      ],
    ),
    // Level 8: Director's Archive (44 items, 7 baskets)
    OfficeLevelDef(
      levelNumber: 8,
      roomTitle: 'Director Suite',
      departmentTag: 'Floor 6 • Leadership',
      description:
          'Client binders, desk lamps, briefcases, and presentation gear cover the executive floor. Organize every single group cleanly from top layer to bottom.',
      roomAsset: 'assets/images/rooms/room_executive.jpg',
      zones: _executiveZones,
      seed: 808,
      coinReward: 60,
      baskets: [
        BasketBlueprint(categoryKey: 'lamps', label: 'Desk Lamp', itemIds: ['desk_lamp'], count: 6),
        BasketBlueprint(categoryKey: 'briefcases', label: 'Briefcase', itemIds: ['briefcase'], count: 6),
        BasketBlueprint(categoryKey: 'phones', label: 'Work Phone', itemIds: ['smartphone'], count: 6),
        BasketBlueprint(categoryKey: 'notebooks', label: 'Notebook', itemIds: ['notebook'], count: 7),
        BasketBlueprint(categoryKey: 'plants', label: 'Succulent', itemIds: ['succulent'], count: 6),
        BasketBlueprint(categoryKey: 'badges', label: 'ID Badge', itemIds: ['id_badge'], count: 6),
        BasketBlueprint(categoryKey: 'clocks', label: 'Desk Clock', itemIds: ['desk_clock'], count: 7),
      ],
    ),
    // Level 9: Friday Team Brunch (46 items, 7 baskets)
    OfficeLevelDef(
      levelNumber: 9,
      roomTitle: 'Team Brunch Pantry',
      departmentTag: 'Floor 2 • Social Pantry',
      description:
          'After the whole department celebrated a milestone lunch, pastries, tumblers, mugs, and misplaced office badges need careful sorting into the bins.',
      roomAsset: 'assets/images/rooms/room_breakroom.jpg',
      zones: _breakroomZones,
      seed: 909,
      coinReward: 65,
      baskets: [
        BasketBlueprint(categoryKey: 'donuts', label: 'Donut', itemIds: ['donut'], count: 7),
        BasketBlueprint(categoryKey: 'bottles', label: 'Water Bottle', itemIds: ['water_bottle'], count: 7),
        BasketBlueprint(categoryKey: 'lunch', label: 'Lunch Bag', itemIds: ['lunch_bag'], count: 6),
        BasketBlueprint(categoryKey: 'cups', label: 'Coffee Cup', itemIds: ['takeaway_cup'], count: 7),
        BasketBlueprint(categoryKey: 'badges', label: 'ID Badge', itemIds: ['id_badge'], count: 6),
        BasketBlueprint(categoryKey: 'phones', label: 'Work Phone', itemIds: ['smartphone'], count: 6),
        BasketBlueprint(categoryKey: 'mugs', label: 'Coffee Mug', itemIds: ['coffee_mug'], count: 7),
      ],
    ),
    // Level 10: Annual Summit Hall (48 items, 8 baskets)
    OfficeLevelDef(
      levelNumber: 10,
      roomTitle: 'Annual Summit Hall',
      departmentTag: 'Floor 7 • Grand Room',
      description:
          'Delegates from six teams wrapped up the annual strategy summit. Untangle deep overlapping stacks of folders, laptops, cables, and headsets across the hall.',
      roomAsset: 'assets/images/rooms/room_meeting.jpg',
      zones: _meetingZones,
      seed: 1010,
      coinReward: 75,
      baskets: [
        BasketBlueprint(categoryKey: 'laptops', label: 'Laptop', itemIds: ['laptop'], count: 6),
        BasketBlueprint(categoryKey: 'headphones', label: 'Headphones', itemIds: ['headphones'], count: 6),
        BasketBlueprint(categoryKey: 'cables', label: 'USB Cable', itemIds: ['usb_cable'], count: 6),
        BasketBlueprint(categoryKey: 'clipboards', label: 'Clipboard', itemIds: ['clipboard'], count: 6),
        BasketBlueprint(categoryKey: 'sticky', label: 'Sticky Notes', itemIds: ['sticky_notes'], count: 6),
        BasketBlueprint(categoryKey: 'pencups', label: 'Pen Cup', itemIds: ['pen_holder'], count: 6),
        BasketBlueprint(categoryKey: 'envelopes', label: 'Envelope', itemIds: ['envelope'], count: 6),
        BasketBlueprint(categoryKey: 'folders', label: 'Folder', itemIds: ['folder'], count: 6),
      ],
    ),
    // Level 11: Print & Craft Sprint (50 items, 8 baskets)
    OfficeLevelDef(
      levelNumber: 11,
      roomTitle: 'Sprint Loft Studio',
      departmentTag: 'Floor 4 • Brand Lab',
      description:
          'Mockup boards, cutting tools, tape, notebooks, and coffee cups formed dense mountains overnight. Zoom in on tricky piles and master the tray.',
      roomAsset: 'assets/images/rooms/room_studio.jpg',
      zones: _studioZones,
      seed: 1111,
      coinReward: 80,
      baskets: [
        BasketBlueprint(categoryKey: 'rulers', label: 'Ruler Set', itemIds: ['ruler_pencil'], count: 6),
        BasketBlueprint(categoryKey: 'tape', label: 'Tape', itemIds: ['tape_dispenser'], count: 6),
        BasketBlueprint(categoryKey: 'scissors', label: 'Scissors', itemIds: ['scissors'], count: 7),
        BasketBlueprint(categoryKey: 'staplers', label: 'Stapler', itemIds: ['stapler'], count: 6),
        BasketBlueprint(categoryKey: 'notebooks', label: 'Notebook', itemIds: ['notebook'], count: 7),
        BasketBlueprint(categoryKey: 'donuts', label: 'Donut', itemIds: ['donut'], count: 6),
        BasketBlueprint(categoryKey: 'plants', label: 'Succulent', itemIds: ['succulent'], count: 6),
        BasketBlueprint(categoryKey: 'pencups', label: 'Pen Cup', itemIds: ['pen_holder'], count: 6),
      ],
    ),
    // Level 12: Server Migration Master (54 items, 8 baskets)
    OfficeLevelDef(
      levelNumber: 12,
      roomTitle: 'Cloud Ops Center',
      departmentTag: 'Floor 8 • Master Suite',
      description:
          'The flagship server upgrade is complete, leaving the biggest tech-and-stationery pile in the building. Prove your mastery and bring crisp order to every corner.',
      roomAsset: 'assets/images/rooms/room_techhub.jpg',
      zones: _techhubZones,
      seed: 1212,
      coinReward: 100,
      baskets: [
        BasketBlueprint(categoryKey: 'keyboards', label: 'Keyboard', itemIds: ['keyboard'], count: 7),
        BasketBlueprint(categoryKey: 'mice', label: 'Mouse', itemIds: ['mouse'], count: 7),
        BasketBlueprint(categoryKey: 'cables', label: 'USB Cable', itemIds: ['usb_cable'], count: 7),
        BasketBlueprint(categoryKey: 'headphones', label: 'Headphones', itemIds: ['headphones'], count: 7),
        BasketBlueprint(categoryKey: 'calculators', label: 'Calculator', itemIds: ['calculator'], count: 6),
        BasketBlueprint(categoryKey: 'clocks', label: 'Desk Clock', itemIds: ['desk_clock'], count: 6),
        BasketBlueprint(categoryKey: 'briefcases', label: 'Briefcase', itemIds: ['briefcase'], count: 7),
        BasketBlueprint(categoryKey: 'bottles', label: 'Water Bottle', itemIds: ['water_bottle'], count: 7),
      ],
    ),
  ];

  /// Supports infinite levels beyond Level 12 with escalating seeded mixes across all 6 rooms
  static OfficeLevelDef getLevel(int levelNumber) {
    if (levelNumber <= levels.length) {
      return levels[levelNumber - 1];
    }
    final baseIdx = (levelNumber - 1) % levels.length;
    final cycle = (levelNumber - 1) ~/ levels.length;
    final template = levels[baseIdx];
    final extraPerBasket = min(2, cycle);
    return OfficeLevelDef(
      levelNumber: levelNumber,
      roomTitle: '${template.roomTitle} ${cycle + 1}',
      departmentTag: 'Tower Shift • Level $levelNumber',
      description: template.description,
      roomAsset: template.roomAsset,
      zones: template.zones,
      seed: template.seed + levelNumber * 97,
      coinReward: template.coinReward + cycle * 15,
      baskets: template.baskets
          .map((b) => BasketBlueprint(
                categoryKey: b.categoryKey,
                label: b.label,
                itemIds: b.itemIds,
                count: b.count + extraPerBasket,
              ))
          .toList(),
    );
  }

  /// Deterministically builds rich overlapping piles inside the room's furniture/floor zones.
  /// Intentionally mixes some later-basket items above earlier-basket items for Tidy Room's
  /// authentic layered digging & tray-planning puzzle feel while keeping every level solvable.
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

    // Shuffle gently so early baskets appear mostly mid-to-upper layers,
    // with occasional later items on top to create engaging pile-digging strategy!
    rawItems.shuffle(rng);
    rawItems.sort((a, b) {
      // Lower basketPriority items skew slightly higher layer (accessible) with randomness
      final scoreA = (level.baskets.length - a.basketPriority) * 0.45 + rng.nextDouble() * 2.2;
      final scoreB = (level.baskets.length - b.basketPriority) * 0.45 + rng.nextDouble() * 2.2;
      return scoreA.compareTo(scoreB);
    });

    final totalWeight = level.zones.fold<double>(0.0, (s, z) => s + z.weight);
    final placed = <PlacedItem>[];

    for (int i = 0; i < rawItems.length; i++) {
      final spawn = rawItems[i];
      // Weighted random zone selection
      double pick = rng.nextDouble() * totalWeight;
      RoomZone zone = level.zones.first;
      for (final z in level.zones) {
        pick -= z.weight;
        if (pick <= 0) {
          zone = z;
          break;
        }
      }

      // Sample elliptical offset inside zone with clustering for authentic overlapping piles
      final angle = rng.nextDouble() * pi * 2;
      final radius = pow(rng.nextDouble(), 0.65).toDouble();
      final nx = (zone.cx + cos(angle) * zone.rx * radius).clamp(0.16, 0.84);
      final ny = (zone.cy + sin(angle) * zone.ry * radius).clamp(0.41, 0.74);

      final itemDef = items[spawn.itemId]!;
      final rot = (rng.nextDouble() * 34.0) - 17.0;
      final jitterScale = itemDef.baseScale * (0.93 + rng.nextDouble() * 0.14);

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
      title: 'Pantry Pro',
      description: 'Clear 3 distinct office rooms.',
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
