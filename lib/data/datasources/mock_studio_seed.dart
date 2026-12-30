import '../../core/utils/date_formatter.dart';
import '../../domain/entities/blocked_date.dart';
import '../../domain/entities/booking.dart';
import '../../domain/entities/faq_item.dart';
import '../../domain/entities/photography_package.dart';
import '../../domain/entities/portfolio_item.dart';
import '../../domain/entities/studio_special.dart';
import '../../domain/entities/testimonial.dart';

/// Curated editorial placeholder seed data for Gemini Photography (priced in NAD).
///
/// Swap or feed from a real CMS/API later via the repository interfaces.
abstract final class MockStudioSeed {
  static const List<PhotographyPackage> packages = [
    PhotographyPackage(
      id: 'pkg-essentials',
      title: 'The Essentials Portrait',
      subtitle:
          'Focused natural-light portrait or personal brand session in-studio or on location.',
      category: 'Portrait · 1 Hour',
      priceCents: 280000, // N$2,800
      durationMinutes: 60,
      deliverableCount: 25,
      turnaroundDays: 7,
      imageAssetKey: 'pkg_essentials',
      features: [
        '60-minute guided natural-light session',
        '25 hand-retouched high-resolution photographs',
        'Pre-session wardrobe & styling guide',
        'Private online gallery with print store access',
      ],
      addOns: [
        PackageAddOn(
          id: 'addon-rush',
          title: '48-Hour Rush Gallery Delivery',
          priceCents: 75000, // N$750
          description: 'Priority color grading and delivery within two business days.',
        ),
        PackageAddOn(
          id: 'addon-extra-looks',
          title: 'Additional 15 Retouched Frames',
          priceCents: 95000, // N$950
          description: 'Expand your final curated gallery with 15 extra edited frames.',
        ),
      ],
    ),
    PhotographyPackage(
      id: 'pkg-signature',
      title: 'Signature Lifestyle Story',
      subtitle:
          'Our most requested session for couples, creative founders, and intimate family stories.',
      category: 'Lifestyle · 2 Hours',
      priceCents: 550000, // N$5,500
      durationMinutes: 120,
      deliverableCount: 65,
      turnaroundDays: 10,
      imageAssetKey: 'pkg_signature',
      isPopular: true,
      features: [
        '2-hour unhurried session across up to two locations',
        '65 editorial-graded high-resolution images',
        'Creative moodboard & location scouting consultation',
        'Complimentary sneak-peek gallery within 72 hours',
        'Curated linen-bound 8×10 archival print (1 included)',
      ],
      addOns: [
        PackageAddOn(
          id: 'addon-rush',
          title: '48-Hour Rush Gallery Delivery',
          priceCents: 110000, // N$1,100
          description: 'Full gallery color graded and delivered in 48 hours.',
        ),
        PackageAddOn(
          id: 'addon-film',
          title: '35mm Analog Film Roll Add-On',
          priceCents: 95000, // N$950
          description: 'One roll of Kodak Portra 400 shot, developed, and scanned.',
        ),
        PackageAddOn(
          id: 'addon-print-box',
          title: 'Heirloom Linen Print Box (20 Prints)',
          priceCents: 165000, // N$1,650
          description: 'Handcrafted archival linen box with 20 museum-grade matte prints.',
        ),
      ],
    ),
    PhotographyPackage(
      id: 'pkg-editorial',
      title: 'Full-Day Editorial Collection',
      subtitle:
          'Comprehensive visual storytelling for intimate weddings, brand lookbooks, and campaigns.',
      category: 'Editorial · 4 Hours',
      priceCents: 1150000, // N$11,500
      durationMinutes: 240,
      deliverableCount: 150,
      turnaroundDays: 14,
      imageAssetKey: 'pkg_editorial',
      features: [
        'Half-day (4 hours) art-directed editorial coverage',
        '150+ fully retouched images with commercial/personal rights',
        'Dedicated lighting & styling assistant on set',
        'Two rolls of 35mm analog film included',
        'Custom hardcover 40-page editorial monograph album',
      ],
      addOns: [
        PackageAddOn(
          id: 'addon-second-shooter',
          title: 'Associate Second Photographer',
          priceCents: 280000, // N$2,800
          description: 'Dual-perspective candid & detail coverage throughout the session.',
        ),
        PackageAddOn(
          id: 'addon-extra-hour',
          title: 'Additional Coverage Hour',
          priceCents: 190000, // N$1,900
          description: 'Extend your session by 60 minutes including golden-hour wrap.',
        ),
        PackageAddOn(
          id: 'addon-rush',
          title: '72-Hour Priority Campaign Delivery',
          priceCents: 160000, // N$1,600
          description: 'Expedited editorial retouching for press or launch deadlines.',
        ),
      ],
    ),
  ];

  static const List<PortfolioItem> portfolioItems = [
    PortfolioItem(
      id: 'pf-1',
      title: 'Milestone Editorial',
      category: PortfolioCategory.editorial,
      location: 'Windhoek',
      year: '2026',
      caption: 'Bold ochre tailoring and crisp graduation framing under soft overcast skies.',
      imageAssetKey: 'portfolio_1',
    ),
    PortfolioItem(
      id: 'pf-2',
      title: 'Golden Bokeh Garden',
      category: PortfolioCategory.lifestyle,
      location: 'Klein Windhoek',
      year: '2026',
      caption: 'Radiant natural-light outdoor portrait with lush shallow-depth greenery.',
      imageAssetKey: 'portfolio_2',
    ),
    PortfolioItem(
      id: 'pf-3',
      title: 'Crimson Satin Study',
      category: PortfolioCategory.portraits,
      location: 'Gemini Studio',
      year: '2026',
      caption: 'Warm, expressive studio portrait capturing quiet confidence and rich tones.',
      imageAssetKey: 'portfolio_3',
    ),
    PortfolioItem(
      id: 'pf-4',
      title: 'After Hours in Noir',
      category: PortfolioCategory.couples,
      location: 'Evening Studio',
      year: '2026',
      caption: 'Dramatic low-key couple portrait highlighting sleek monochrome elegance.',
      imageAssetKey: 'portfolio_4',
    ),
    PortfolioItem(
      id: 'pf-5',
      title: 'The First Embrace',
      category: PortfolioCategory.couples,
      location: 'Garden Pavilion',
      year: '2026',
      caption: 'Intimate celebration frame bathed in warm golden-hour backlighting.',
      imageAssetKey: 'portfolio_5',
    ),
    PortfolioItem(
      id: 'pf-6',
      title: 'Sunlit Drapery',
      category: PortfolioCategory.lifestyle,
      location: 'The Terrace Hall',
      year: '2026',
      caption: 'Joyful, unscripted movement framed by glowing golden window curtains.',
      imageAssetKey: 'portfolio_6',
    ),
    PortfolioItem(
      id: 'pf-7',
      title: 'Tailored Presence',
      category: PortfolioCategory.editorial,
      location: 'Heritage Venue',
      year: '2026',
      caption: 'Refined formal menswear portrait with warm architectural depth.',
      imageAssetKey: 'portfolio_7',
    ),
    PortfolioItem(
      id: 'pf-8',
      title: 'Golden Hallway',
      category: PortfolioCategory.portraits,
      location: 'Windhoek Lounge',
      year: '2026',
      caption: 'Relaxed full-length portrait balancing deep tones with sunlit interior warmth.',
      imageAssetKey: 'portfolio_8',
    ),
  ];

  static const List<Testimonial> testimonials = [
    Testimonial(
      id: 't-1',
      quote:
          'We usually feel awkward in front of a camera, yet within five minutes it felt like spending an afternoon with a thoughtful friend. Every single frame looks like it belongs in a magazine.',
      clientName: 'Elena & Marcus Thorne',
      sessionType: 'Signature Lifestyle Story',
      location: 'Dune Session',
    ),
    Testimonial(
      id: 't-2',
      quote:
          'Gemini Photography transformed our seasonal ceramics launch. The lighting direction, calm pacing on set, and seamless mobile booking made the entire experience effortless.',
      clientName: 'Nadia Okafor',
      sessionType: 'Full-Day Editorial Collection',
      location: 'Atelier Lookbook',
    ),
    Testimonial(
      id: 't-3',
      quote:
          'From picking a date on my phone to receiving our linen-toned gallery a week later, every touchpoint felt curated, warm, and deeply personal.',
      clientName: 'Hannah Vermeulen',
      sessionType: 'The Essentials Portrait',
      location: 'Studio 4B',
    ),
  ];

  static const List<FaqItem> faqItems = [
    FaqItem(
      id: 'faq-1',
      question: 'How does booking and securing my session date work?',
      answer:
          'Choose your preferred package, select an open date and time on our live calendar, and submit your session details. A 30% studio retainer invoice in NAD is sent upon confirmation to lock in your date, with the remaining balance due 7 days before your shoot.',
    ),
    FaqItem(
      id: 'faq-2',
      question: 'What happens if the weather turns poor for an outdoor shoot?',
      answer:
          'Light overcast skies actually produce gorgeous soft editorial light. If rain or heavy wind is forecasted, we offer complimentary rescheduling to the next mutually open date or can seamlessly move your session into our sunlit Studio 4B loft.',
    ),
    FaqItem(
      id: 'faq-3',
      question: 'How long does it take to receive my finished gallery?',
      answer:
          'Essentials Portrait galleries arrive within 7 days, Signature Lifestyle Stories within 10 days (with a 72-hour sneak peek), and Full-Day Editorial Collections within 14 days. Need images sooner? Add 48-hour rush delivery during checkout.',
    ),
    FaqItem(
      id: 'faq-4',
      question: 'Can we customize a package or include analog 35mm film?',
      answer:
          'Absolutely. You can attach optional add-ons—such as 35mm Kodak Portra film rolls, heirloom linen print boxes, or extra shooting hours—directly inside the booking studio, or include custom art-direction notes in your brief.',
    ),
  ];

  static const List<StudioSpecial> initialSpecials = [
    StudioSpecial(
      id: 'sp-1',
      title: 'Portrait Season Special',
      code: 'PORTRAIT10',
      discountPercent: 10,
      targetPackageId: 'pkg-essentials',
      validUntilLabel: 'Limited weekday sessions',
      isActive: true,
    ),
    StudioSpecial(
      id: 'sp-2',
      title: 'Golden Hour All-Packages Offer',
      code: 'GOLDEN15',
      discountPercent: 15,
      targetPackageId: null,
      validUntilLabel: 'Toggle active anytime in Studio CMS',
      isActive: false,
    ),
  ];

  static List<BlockedDate> initialBlockedDates({DateTime? referenceDate}) {
    final base = DateFormatter.dateOnly(referenceDate ?? DateTime.now());
    DateTime openOffset(int days) {
      var candidate = base.add(Duration(days: days));
      if (candidate.weekday == DateTime.sunday) {
        candidate = candidate.add(const Duration(days: 1));
      }
      return candidate;
    }

    return [
      BlockedDate(
        date: openOffset(6),
        reason: 'Destination editorial shoot — Swakopmund',
      ),
      BlockedDate(
        date: openOffset(12),
        reason: 'Personal leave & gallery archiving',
      ),
    ];
  }

  /// Generates realistic mock client bookings anchored around [referenceDate]
  /// so both the booking calendar availability and the Photographer CMS
  /// look immediately alive and realistic.
  static List<Booking> initialBookings({DateTime? referenceDate}) {
    final base = DateFormatter.dateOnly(referenceDate ?? DateTime.now());

    DateTime nextOpenDay(int offsetDays) {
      var candidate = base.add(Duration(days: offsetDays));
      if (candidate.weekday == DateTime.sunday) {
        candidate = candidate.add(const Duration(days: 1));
      }
      return candidate;
    }

    final day1 = nextOpenDay(1);
    final day2 = nextOpenDay(3);
    final day3 = nextOpenDay(5);
    final day4 = nextOpenDay(8);
    final pastDay = base.subtract(const Duration(days: 4));

    return [
      Booking(
        id: 'bk-101',
        referenceCode: 'GEM-${day1.year}-0101',
        packageId: 'pkg-signature',
        packageTitle: 'Signature Lifestyle Story',
        date: day1,
        startHour: 9,
        startMinute: 0,
        timeSlotLabel: '09:00',
        durationMinutes: 120,
        totalPriceCents: 645000, // N$6,450 (N$5,500 + N$950 film)
        addOnIds: const ['addon-film'],
        clientName: 'Amara Khumalo',
        clientEmail: 'amara.khumalo@example.com',
        clientPhone: '+264 81 412 8834',
        locationNotes: 'Warm indoor linen loft + golden-hour terrace portraits.',
        status: BookingStatus.confirmed,
        createdAt: base.subtract(const Duration(days: 3)),
      ),
      Booking(
        id: 'bk-102',
        referenceCode: 'GEM-${day2.year}-0102',
        packageId: 'pkg-editorial',
        packageTitle: 'Full-Day Editorial Collection',
        date: day2,
        startHour: 11,
        startMinute: 0,
        timeSlotLabel: '11:00',
        durationMinutes: 240,
        totalPriceCents: 1430000, // N$14,300 (N$11,500 + N$2,800 2nd shooter)
        addOnIds: const ['addon-second-shooter'],
        clientName: 'Soren Lindqvist',
        clientEmail: 'soren@ateliernord.example',
        clientPhone: '+264 81 604 2190',
        locationNotes: 'Autumn knitwear lookbook — 2 models, natural stone backdrop.',
        status: BookingStatus.pending,
        createdAt: base.subtract(const Duration(days: 1)),
      ),
      Booking(
        id: 'bk-103',
        referenceCode: 'GEM-${day3.year}-0103',
        packageId: 'pkg-essentials',
        packageTitle: 'The Essentials Portrait',
        date: day3,
        startHour: 15,
        startMinute: 30,
        timeSlotLabel: '15:30',
        durationMinutes: 60,
        totalPriceCents: 355000, // N$3,550 (N$2,800 + N$750 rush)
        addOnIds: const ['addon-rush'],
        clientName: 'Camille Laurent',
        clientEmail: 'camille.laurent@example.com',
        clientPhone: '+264 81 788 3011',
        locationNotes: 'Editorial author headshots for upcoming book jacket.',
        status: BookingStatus.confirmed,
        createdAt: base.subtract(const Duration(days: 2)),
      ),
      Booking(
        id: 'bk-104',
        referenceCode: 'GEM-${day4.year}-0104',
        packageId: 'pkg-signature',
        packageTitle: 'Signature Lifestyle Story',
        date: day4,
        startHour: 17,
        startMinute: 0,
        timeSlotLabel: '17:00',
        durationMinutes: 120,
        totalPriceCents: 550000, // N$5,500
        addOnIds: const [],
        clientName: 'Daniel & Priya Patel',
        clientEmail: 'priya.patel@example.com',
        clientPhone: '+264 81 309 7745',
        locationNotes: 'Sunset engagement session at coastal dunes.',
        status: BookingStatus.pending,
        createdAt: base,
      ),
      Booking(
        id: 'bk-100',
        referenceCode: 'GEM-${pastDay.year}-0100',
        packageId: 'pkg-essentials',
        packageTitle: 'The Essentials Portrait',
        date: pastDay,
        startHour: 11,
        startMinute: 0,
        timeSlotLabel: '11:00',
        durationMinutes: 60,
        totalPriceCents: 280000, // N$2,800
        addOnIds: const [],
        clientName: 'Amara Khumalo',
        clientEmail: 'amara.khumalo@example.com',
        clientPhone: '+264 81 412 8834',
        locationNotes: 'Studio founder portraits (delivered).',
        status: BookingStatus.completed,
        createdAt: pastDay.subtract(const Duration(days: 6)),
      ),
    ];
  }
}
