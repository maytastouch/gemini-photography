import 'package:jaspr/dom.dart';

import 'design_tokens.dart';

/// Complete type-safe Dart CSS stylesheet for Gemini Photography.
///
/// Rendered by Jaspr's [Style] component at the root of [App], so every
/// storefront and CMS rule compiles cleanly with zero external CSS tooling.
List<StyleRule> get globalStyles => [
  css('*, *::before, *::after').styles(
    boxSizing: BoxSizing.borderBox,
  ),
  css('html').styles(
    raw: {
      'scroll-behavior': 'smooth',
      '-webkit-font-smoothing': 'antialiased',
      '-moz-osx-font-smoothing': 'grayscale',
    },
  ),
  css('html, body').styles(
    margin: Margin.zero,
    padding: Padding.zero,
    minHeight: 100.vh,
    backgroundColor: DesignTokens.canvas,
    color: DesignTokens.inkPrimary,
    fontFamily: DesignTokens.sansFont,
    fontSize: 16.px,
    lineHeight: 1.6.em,
    raw: {'overflow-x': 'clip'},
  ),
  css('h1, h2, h3, h4').styles(
    margin: Margin.zero,
    fontFamily: DesignTokens.serifFont,
    fontWeight: FontWeight.w500,
    color: DesignTokens.inkPrimary,
    raw: {'letter-spacing': '-0.015em'},
  ),
  css('p').styles(
    margin: Margin.zero,
  ),
  css('a, button').styles(
    raw: {'touch-action': 'manipulation', '-webkit-tap-highlight-color': 'transparent'},
  ),
  css('a').styles(
    color: Color.inherit,
    textDecoration: TextDecoration.none,
  ),
  css('button, input, textarea').styles(
    fontFamily: DesignTokens.sansFont,
  ),
  css('img').styles(
    display: Display.block,
    maxWidth: 100.percent,
  ),

  // Shared layout helpers
  css('.container').styles(
    width: 100.percent,
    maxWidth: DesignTokens.maxContentWidth,
    margin: const Margin.symmetric(horizontal: Unit.auto),
    padding: Padding.symmetric(horizontal: 24.px),
  ),
  css('.eyebrow').styles(
    display: Display.inlineBlock,
    fontFamily: DesignTokens.sansFont,
    fontSize: 11.px,
    fontWeight: FontWeight.w600,
    textTransform: TextTransform.upperCase,
    letterSpacing: 0.16.em,
    color: DesignTokens.accent,
  ),
  css('.section-block').styles(
    padding: Padding.symmetric(vertical: 92.px),
  ),
  css('.section-block--warm').styles(
    backgroundColor: DesignTokens.surfaceWarm,
    border: Border.symmetric(
      vertical: BorderSide.solid(color: DesignTokens.border, width: 1.px),
    ),
  ),
  css('.section-header').styles(
    display: Display.flex,
    flexDirection: FlexDirection.column,
    gap: Gap.all(14.px),
    maxWidth: 660.px,
    margin: Margin.only(bottom: 48.px),
  ),
  css('.section-header--center').styles(
    margin: Margin.only(left: Unit.auto, right: Unit.auto, bottom: 48.px),
    textAlign: TextAlign.center,
    alignItems: AlignItems.center,
  ),
  css('.section-title').styles(
    raw: {
      'font-size': 'clamp(2.1rem, 3.6vw, 3.15rem)',
      'line-height': '1.08',
    },
  ),
  css('.section-subtitle').styles(
    fontSize: 15.5.px,
    color: DesignTokens.inkSecondary,
    lineHeight: 1.65.em,
  ),

  // Editorial buttons
  css('.btn', [
    css('&').styles(
      display: Display.inlineFlex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
      gap: Gap.all(8.px),
      padding: Padding.symmetric(horizontal: 24.px, vertical: 13.px),
      radius: BorderRadius.circular(999.px),
      border: Border.all(style: BorderStyle.solid, color: Colors.transparent, width: 1.px),
      fontSize: 13.5.px,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.03.em,
      cursor: Cursor.pointer,
      raw: {'transition': 'all 180ms ease'},
    ),
    css('&:disabled').styles(
      opacity: 0.45,
      cursor: Cursor.notAllowed,
    ),
  ]),
  css('.btn--primary', [
    css('&').styles(
      backgroundColor: DesignTokens.obsidian,
      color: DesignTokens.boneText,
    ),
    css('&:hover:not(:disabled)').styles(
      backgroundColor: DesignTokens.accent,
      raw: {'transform': 'translateY(-1px)'},
    ),
  ]),
  css('.btn--accent', [
    css('&').styles(
      backgroundColor: DesignTokens.accent,
      color: DesignTokens.surface,
    ),
    css('&:hover:not(:disabled)').styles(
      backgroundColor: DesignTokens.accentDark,
      raw: {'transform': 'translateY(-1px)'},
    ),
  ]),
  css('.btn--outline', [
    css('&').styles(
      backgroundColor: Colors.transparent,
      color: DesignTokens.inkPrimary,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
    ),
    css('&:hover:not(:disabled)').styles(
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.inkPrimary, width: 1.px),
      backgroundColor: DesignTokens.surface,
    ),
  ]),
  css('.btn--sm').styles(
    padding: Padding.symmetric(horizontal: 14.px, vertical: 8.px),
    fontSize: 12.5.px,
  ),
  css('.btn--full').styles(
    width: 100.percent,
  ),

  // Sticky editorial Navbar
  css('.site-header', [
    css('&').styles(
      position: Position.sticky(top: 0.px),
      zIndex: const ZIndex(40),
      border: Border.only(
        bottom: BorderSide.solid(color: DesignTokens.border, width: 1.px),
      ),
      raw: {
        'background': 'rgba(250, 247, 242, 0.90)',
        'backdrop-filter': 'blur(12px)',
      },
    ),
    css('.site-header__inner').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
      gap: Gap.all(20.px),
      height: 76.px,
    ),
    css('.brand-lockup').styles(
      display: Display.inlineFlex,
      alignItems: AlignItems.center,
      gap: Gap.all(12.px),
      cursor: Cursor.pointer,
      border: Border.none,
      backgroundColor: Colors.transparent,
      padding: Padding.zero,
    ),
    css('.brand-monogram').styles(
      display: Display.inlineFlex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
      width: 36.px,
      height: 36.px,
      radius: BorderRadius.circular(999.px),
      backgroundColor: DesignTokens.obsidian,
      color: DesignTokens.boneText,
      fontFamily: DesignTokens.serifFont,
      fontSize: 15.px,
      letterSpacing: 0.08.em,
    ),
    css('.brand-name').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 22.px,
      fontWeight: FontWeight.w500,
      color: DesignTokens.inkPrimary,
      letterSpacing: 0.01.em,
    ),
    css('.nav-links').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      gap: Gap.all(28.px),
    ),
    css('.nav-link', [
      css('&').styles(
        fontSize: 13.5.px,
        fontWeight: FontWeight.w500,
        color: DesignTokens.inkSecondary,
        raw: {'transition': 'color 160ms ease'},
      ),
      css('&:hover').styles(
        color: DesignTokens.inkPrimary,
      ),
    ]),
    css('.nav-actions').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      gap: Gap.all(10.px),
    ),
    css('.cms-pill', [
      css('&').styles(
        display: Display.inlineFlex,
        alignItems: AlignItems.center,
        gap: Gap.all(8.px),
        padding: Padding.symmetric(horizontal: 14.px, vertical: 9.px),
        radius: BorderRadius.circular(999.px),
        backgroundColor: DesignTokens.surfaceWarm,
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
        color: DesignTokens.inkPrimary,
        fontSize: 12.5.px,
        fontWeight: FontWeight.w600,
        cursor: Cursor.pointer,
        raw: {'transition': 'all 160ms ease'},
      ),
      css('&:hover').styles(
        backgroundColor: DesignTokens.surface,
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.px),
      ),
    ]),
    css('.cms-pill__badge').styles(
      display: Display.inlineFlex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
      minWidth: 20.px,
      height: 20.px,
      padding: Padding.symmetric(horizontal: 6.px),
      radius: BorderRadius.circular(999.px),
      backgroundColor: DesignTokens.accent,
      color: DesignTokens.surface,
      fontSize: 11.px,
      fontWeight: FontWeight.w600,
    ),
    css('.mobile-menu-btn').styles(
      display: Display.none,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
      width: 44.px,
      height: 44.px,
      radius: BorderRadius.circular(999.px),
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
      backgroundColor: DesignTokens.surface,
      color: DesignTokens.inkPrimary,
      fontSize: 18.px,
      cursor: Cursor.pointer,
    ),
    css('.mobile-nav-drawer').styles(
      backgroundColor: DesignTokens.canvas,
      border: Border.only(
        top: BorderSide.solid(color: DesignTokens.border, width: 1.px),
        bottom: BorderSide.solid(color: DesignTokens.border, width: 1.px),
      ),
      raw: {'box-shadow': '0 18px 40px rgba(31, 27, 24, 0.12)'},
    ),
    css('.mobile-nav-drawer__inner').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      padding: Padding.symmetric(horizontal: 20.px, vertical: 16.px),
    ),
    css('.mobile-nav-link').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      minHeight: 48.px,
      fontSize: 16.px,
      fontWeight: FontWeight.w500,
      color: DesignTokens.inkPrimary,
      border: Border.only(
        bottom: BorderSide.solid(color: DesignTokens.border, width: 1.px),
      ),
    ),
    css('.mobile-nav-drawer__footer').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(10.px),
      padding: Padding.only(top: 16.px, bottom: 4.px),
    ),
  ]),

  // Sticky Mobile Bottom Booking Bar (hidden on desktop)
  css('.mobile-booking-bar', [
    css('&').styles(
      display: Display.none,
      position: Position.fixed(right: 0.px, bottom: 0.px, left: 0.px),
      zIndex: const ZIndex(50),
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
      gap: Gap.all(12.px),
      border: Border.only(
        top: BorderSide.solid(color: DesignTokens.border, width: 1.px),
      ),
      raw: {
        'background': 'rgba(250, 247, 242, 0.96)',
        'backdrop-filter': 'blur(14px)',
        'padding': '12px 16px calc(12px + env(safe-area-inset-bottom, 0px))',
        'box-shadow': '0 -10px 28px rgba(31, 27, 24, 0.10)',
      },
    ),
    css('.mobile-booking-bar__info').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      raw: {'min-width': '0'},
    ),
    css('.mobile-booking-bar__pkg').styles(
      fontSize: 12.px,
      color: DesignTokens.inkMuted,
      whiteSpace: WhiteSpace.noWrap,
      overflow: Overflow.hidden,
      textOverflow: TextOverflow.ellipsis,
    ),
    css('.mobile-booking-bar__price').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 23.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
      lineHeight: 1.1.em,
    ),
    css('.mobile-booking-bar__code').styles(
      fontFamily: DesignTokens.sansFont,
      fontSize: 11.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.accent,
      letterSpacing: 0.08.em,
    ),
    css('.mobile-booking-bar__cta').styles(
      minHeight: 46.px,
      padding: Padding.symmetric(horizontal: 22.px, vertical: 12.px),
      raw: {'flex-shrink': '0'},
    ),
  ]),

  // Editorial Hero
  css('.hero', [
    css('&').styles(
      padding: Padding.only(top: 56.px, bottom: 84.px),
    ),
    css('.hero__grid').styles(
      display: Display.grid,
      alignItems: AlignItems.center,
      gap: Gap.all(56.px),
      raw: {'grid-template-columns': 'minmax(0, 1.15fr) minmax(0, 0.85fr)'},
    ),
    css('.hero__content').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(24.px),
    ),
    css('.hero__headline').styles(
      raw: {
        'font-size': 'clamp(2.7rem, 5vw, 4.35rem)',
        'line-height': '1.03',
        'font-weight': '400',
      },
    ),
    css('.hero__subheadline').styles(
      fontSize: 16.5.px,
      lineHeight: 1.7.em,
      color: DesignTokens.inkSecondary,
      maxWidth: 540.px,
    ),
    css('.hero__cta-row').styles(
      display: Display.flex,
      flexWrap: FlexWrap.wrap,
      gap: Gap.all(14.px),
      padding: Padding.only(top: 6.px),
    ),
    css('.hero__metrics').styles(
      display: Display.grid,
      gap: Gap.all(20.px),
      padding: Padding.only(top: 28.px),
      margin: Margin.only(top: 12.px),
      border: Border.only(
        top: BorderSide.solid(color: DesignTokens.border, width: 1.px),
      ),
      raw: {'grid-template-columns': 'repeat(3, minmax(0, 1fr))'},
    ),
    css('.hero__metric-val').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 28.px,
      fontWeight: FontWeight.w500,
      color: DesignTokens.inkPrimary,
      lineHeight: 1.1.em,
    ),
    css('.hero__metric-label').styles(
      fontSize: 12.px,
      color: DesignTokens.inkMuted,
      margin: Margin.only(top: 4.px),
    ),
    css('.hero__media-wrap').styles(
      position: const Position.relative(),
    ),
    css('.hero__frame').styles(
      overflow: Overflow.hidden,
      radius: BorderRadius.circular(18.px),
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      backgroundColor: DesignTokens.surfaceWarm,
      raw: {'box-shadow': '0 24px 60px rgba(31, 27, 24, 0.08)'},
    ),
    css('.hero__img').styles(
      width: 100.percent,
      raw: {'aspect-ratio': '4 / 5', 'object-fit': 'cover', 'object-position': 'center 20%'},
    ),
    css('.hero__floating-card').styles(
      position: Position.absolute(bottom: 24.px, left: (-24).px),
      backgroundColor: DesignTokens.surface,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      radius: BorderRadius.circular(14.px),
      padding: Padding.symmetric(horizontal: 18.px, vertical: 14.px),
      raw: {'box-shadow': '0 14px 36px rgba(31, 27, 24, 0.10)'},
    ),
    css('.hero__floating-status').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      gap: Gap.all(8.px),
      fontSize: 12.5.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
    ),
    css('.status-dot').styles(
      width: 8.px,
      height: 8.px,
      radius: BorderRadius.circular(999.px),
      backgroundColor: DesignTokens.success,
    ),
    css('.hero__floating-sub').styles(
      fontSize: 12.px,
      color: DesignTokens.inkMuted,
      margin: Margin.only(top: 3.px),
    ),
  ]),

  // Packages Showcase
  css('.packages-grid').styles(
    display: Display.grid,
    gap: Gap.all(28.px),
    raw: {'grid-template-columns': 'repeat(3, minmax(0, 1fr))'},
  ),
  css('.package-card', [
    css('&').styles(
      position: const Position.relative(),
      display: Display.flex,
      flexDirection: FlexDirection.column,
      backgroundColor: DesignTokens.surface,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      radius: BorderRadius.circular(18.px),
      overflow: Overflow.hidden,
      raw: {
        'transition': 'transform 200ms ease, box-shadow 200ms ease, border-color 200ms ease',
      },
    ),
    css('&:hover').styles(
      raw: {
        'transform': 'translateY(-4px)',
        'box-shadow': '0 22px 44px rgba(31, 27, 24, 0.08)',
      },
    ),
    css('&.package-card--featured').styles(
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.5.px),
      raw: {'box-shadow': '0 18px 40px rgba(154, 91, 64, 0.11)'},
    ),
    css('&.package-card--selected').styles(
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.obsidian, width: 2.px),
    ),
    css('.package-card__media').styles(
      position: const Position.relative(),
      overflow: Overflow.hidden,
      backgroundColor: DesignTokens.surfaceWarm,
    ),
    css('.package-card__img').styles(
      width: 100.percent,
      raw: {'aspect-ratio': '4 / 3', 'object-fit': 'cover', 'object-position': 'center 20%'},
    ),
    css('.package-card__badge').styles(
      position: Position.absolute(top: 14.px, left: 14.px),
      padding: Padding.symmetric(horizontal: 12.px, vertical: 5.px),
      radius: BorderRadius.circular(999.px),
      backgroundColor: DesignTokens.obsidian,
      color: DesignTokens.boneText,
      fontSize: 11.px,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.08.em,
      textTransform: TextTransform.upperCase,
    ),
    css('.package-card__body').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      flex: const Flex(grow: 1),
      padding: Padding.all(26.px),
      gap: Gap.all(14.px),
    ),
    css('.package-card__category').styles(
      fontSize: 11.5.px,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.12.em,
      textTransform: TextTransform.upperCase,
      color: DesignTokens.accent,
    ),
    css('.package-card__title').styles(
      fontSize: 27.px,
      lineHeight: 1.15.em,
    ),
    css('.package-card__subtitle').styles(
      fontSize: 14.px,
      color: DesignTokens.inkSecondary,
      lineHeight: 1.6.em,
    ),
    css('.package-card__price-row').styles(
      display: Display.flex,
      alignItems: AlignItems.baseline,
      justifyContent: JustifyContent.spaceBetween,
      padding: Padding.symmetric(vertical: 14.px),
      border: Border.symmetric(
        vertical: BorderSide.solid(color: DesignTokens.border, width: 1.px),
      ),
    ),
    css('.package-card__price').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 34.px,
      fontWeight: FontWeight.w500,
      color: DesignTokens.inkPrimary,
    ),
    css('.package-card__meta').styles(
      fontSize: 12.5.px,
      color: DesignTokens.inkMuted,
    ),
    css('.package-card__features').styles(
      listStyle: ListStyle.none,
      margin: Margin.zero,
      padding: Padding.zero,
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(9.px),
      flex: const Flex(grow: 1),
    ),
    css('.package-card__feature').styles(
      display: Display.flex,
      alignItems: AlignItems.start,
      gap: Gap.all(10.px),
      fontSize: 13.5.px,
      color: DesignTokens.inkSecondary,
      lineHeight: 1.5.em,
    ),
    css('.package-card__check').styles(
      color: DesignTokens.accent,
      fontWeight: FontWeight.w700,
      raw: {'flex-shrink': '0'},
    ),
    css('.package-card__footer').styles(
      padding: Padding.only(top: 12.px),
    ),
  ]),

  // Booking Studio (Split-Pane Interactive Experience)
  css('.booking-layout').styles(
    display: Display.grid,
    alignItems: AlignItems.start,
    gap: Gap.all(36.px),
    raw: {'grid-template-columns': 'minmax(0, 1.35fr) minmax(0, 0.85fr)'},
  ),
  css('.booking-steps-column').styles(
    display: Display.flex,
    flexDirection: FlexDirection.column,
    gap: Gap.all(26.px),
  ),
  css('.booking-card').styles(
    backgroundColor: DesignTokens.surface,
    border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
    radius: BorderRadius.circular(18.px),
    padding: Padding.all(28.px),
  ),
  css('.booking-card__head').styles(
    display: Display.flex,
    alignItems: AlignItems.baseline,
    justifyContent: JustifyContent.spaceBetween,
    gap: Gap.all(12.px),
    margin: Margin.only(bottom: 20.px),
  ),
  css('.booking-step-num').styles(
    fontSize: 11.px,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.14.em,
    textTransform: TextTransform.upperCase,
    color: DesignTokens.accent,
  ),
  css('.booking-card__title').styles(
    fontSize: 24.px,
    margin: Margin.only(top: 4.px),
  ),
  css('.pkg-selector-grid').styles(
    display: Display.grid,
    gap: Gap.all(12.px),
    raw: {'grid-template-columns': 'repeat(3, minmax(0, 1fr))'},
  ),
  css('.pkg-pill', [
    css('&').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      alignItems: AlignItems.start,
      gap: Gap.all(4.px),
      padding: Padding.all(15.px),
      radius: BorderRadius.circular(14.px),
      backgroundColor: DesignTokens.canvas,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      cursor: Cursor.pointer,
      textAlign: TextAlign.left,
      raw: {'transition': 'all 160ms ease'},
    ),
    css('&:hover').styles(
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.px),
    ),
    css('&.pkg-pill--active').styles(
      backgroundColor: DesignTokens.accentSoft,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.5.px),
    ),
    css('.pkg-pill__name').styles(
      fontSize: 13.5.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
    ),
    css('.pkg-pill__price').styles(
      fontSize: 13.px,
      color: DesignTokens.accentDark,
      fontWeight: FontWeight.w600,
    ),
    css('.pkg-pill__dur').styles(
      fontSize: 11.5.px,
      color: DesignTokens.inkMuted,
    ),
  ]),
  css('.addons-list').styles(
    display: Display.flex,
    flexDirection: FlexDirection.column,
    gap: Gap.all(10.px),
    margin: Margin.only(top: 18.px),
  ),
  css('.addons-label').styles(
    fontSize: 12.px,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1.em,
    textTransform: TextTransform.upperCase,
    color: DesignTokens.inkMuted,
    margin: Margin.only(top: 20.px, bottom: 10.px),
  ),
  css('.addon-item', [
    css('&').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
      gap: Gap.all(16.px),
      width: 100.percent,
      padding: Padding.symmetric(horizontal: 16.px, vertical: 13.px),
      radius: BorderRadius.circular(12.px),
      backgroundColor: DesignTokens.canvas,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      cursor: Cursor.pointer,
      textAlign: TextAlign.left,
      raw: {'transition': 'all 150ms ease'},
    ),
    css('&:hover').styles(
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
    ),
    css('&.addon-item--selected').styles(
      backgroundColor: DesignTokens.accentSoft,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.5.px),
    ),
    css('.addon-item__left').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      gap: Gap.all(12.px),
    ),
    css('.addon-item__check').styles(
      display: Display.inlineFlex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
      width: 20.px,
      height: 20.px,
      radius: BorderRadius.circular(6.px),
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.5.px),
      fontSize: 12.px,
      fontWeight: FontWeight.w700,
      color: DesignTokens.surface,
      backgroundColor: DesignTokens.surface,
      raw: {'flex-shrink': '0'},
    ),
    css('&.addon-item--selected .addon-item__check').styles(
      backgroundColor: DesignTokens.accent,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.5.px),
    ),
    css('.addon-item__title').styles(
      fontSize: 13.5.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
    ),
    css('.addon-item__desc').styles(
      fontSize: 12.px,
      color: DesignTokens.inkMuted,
    ),
    css('.addon-item__price').styles(
      fontSize: 13.5.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
      raw: {'white-space': 'nowrap'},
    ),
  ]),

  // Calendar + Time Slots Split
  css('.datetime-grid').styles(
    display: Display.grid,
    gap: Gap.all(24.px),
    raw: {'grid-template-columns': 'minmax(0, 1.15fr) minmax(0, 0.85fr)'},
  ),
  css('.calendar-box', [
    css('&').styles(
      backgroundColor: DesignTokens.canvas,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      radius: BorderRadius.circular(14.px),
      padding: Padding.all(18.px),
    ),
    css('.calendar-box__header').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
      margin: Margin.only(bottom: 16.px),
    ),
    css('.calendar-box__month').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 21.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
    ),
    css('.calendar-box__nav').styles(
      display: Display.flex,
      gap: Gap.all(6.px),
    ),
    css('.cal-nav-btn', [
      css('&').styles(
        display: Display.inlineFlex,
        alignItems: AlignItems.center,
        justifyContent: JustifyContent.center,
        width: 32.px,
        height: 32.px,
        radius: BorderRadius.circular(999.px),
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
        backgroundColor: DesignTokens.surface,
        color: DesignTokens.inkPrimary,
        cursor: Cursor.pointer,
        fontSize: 14.px,
      ),
      css('&:hover').styles(
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.inkPrimary, width: 1.px),
      ),
    ]),
    css('.calendar-weekdays').styles(
      display: Display.grid,
      margin: Margin.only(bottom: 8.px),
      raw: {'grid-template-columns': 'repeat(7, minmax(0, 1fr))'},
    ),
    css('.calendar-weekday').styles(
      textAlign: TextAlign.center,
      fontSize: 11.px,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.08.em,
      textTransform: TextTransform.upperCase,
      color: DesignTokens.inkMuted,
      padding: Padding.symmetric(vertical: 4.px),
    ),
    css('.calendar-days').styles(
      display: Display.grid,
      gap: Gap.all(4.px),
      raw: {'grid-template-columns': 'repeat(7, minmax(0, 1fr))'},
    ),
    css('.cal-day', [
      css('&').styles(
        position: const Position.relative(),
        display: Display.flex,
        flexDirection: FlexDirection.column,
        alignItems: AlignItems.center,
        justifyContent: JustifyContent.center,
        height: 40.px,
        radius: BorderRadius.circular(10.px),
        border: Border.all(style: BorderStyle.solid, color: Colors.transparent, width: 1.px),
        backgroundColor: Colors.transparent,
        color: DesignTokens.inkPrimary,
        fontSize: 13.5.px,
        fontWeight: FontWeight.w500,
        cursor: Cursor.pointer,
        raw: {'transition': 'all 140ms ease'},
      ),
      css('&:hover:not(:disabled):not(.cal-day--selected)').styles(
        backgroundColor: DesignTokens.surface,
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.px),
      ),
      css('&.cal-day--today').styles(
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
      ),
      css(
        '&.cal-day--selected, &.cal-day--selected:hover, &.cal-day--selected:active, &.cal-day--selected:focus-visible',
      ).styles(
        backgroundColor: DesignTokens.obsidian,
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.obsidian, width: 1.px),
        color: DesignTokens.boneText,
        fontWeight: FontWeight.w600,
        raw: {'box-shadow': '0 4px 12px rgba(27, 24, 21, 0.24)'},
      ),
      css('&.cal-day--selected span').styles(
        color: DesignTokens.boneText,
      ),
      css('&.cal-day--disabled').styles(
        color: DesignTokens.inkMuted,
        opacity: 0.38,
        cursor: Cursor.notAllowed,
      ),
    ]),
    css('.cal-day__dot').styles(
      width: 4.px,
      height: 4.px,
      radius: BorderRadius.circular(999.px),
      backgroundColor: DesignTokens.accent,
      margin: Margin.only(top: 2.px),
    ),
    css('.cal-day--selected .cal-day__dot').styles(
      backgroundColor: DesignTokens.boneText,
    ),
    css('.calendar-legend').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
      margin: Margin.only(top: 14.px),
      padding: Padding.only(top: 12.px),
      border: Border.only(
        top: BorderSide.solid(color: DesignTokens.border, width: 1.px),
      ),
      fontSize: 11.5.px,
      color: DesignTokens.inkMuted,
    ),
  ]),

  // Time Slots
  css('.slots-panel', [
    css('&').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(12.px),
    ),
    css('.slots-panel__date').styles(
      fontSize: 14.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
    ),
    css('.slots-panel__tz').styles(
      fontSize: 12.px,
      color: DesignTokens.inkMuted,
    ),
    css('.slots-grid').styles(
      display: Display.grid,
      gap: Gap.all(10.px),
      margin: Margin.only(top: 4.px),
      raw: {'grid-template-columns': 'repeat(2, minmax(0, 1fr))'},
    ),
    css('.slot-btn', [
      css('&').styles(
        display: Display.flex,
        flexDirection: FlexDirection.column,
        alignItems: AlignItems.center,
        justifyContent: JustifyContent.center,
        padding: Padding.symmetric(horizontal: 12.px, vertical: 12.px),
        radius: BorderRadius.circular(11.px),
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
        backgroundColor: DesignTokens.canvas,
        color: DesignTokens.inkPrimary,
        fontSize: 14.px,
        fontWeight: FontWeight.w600,
        cursor: Cursor.pointer,
        raw: {'transition': 'all 140ms ease'},
      ),
      css('&:hover:not(:disabled):not(.slot-btn--selected)').styles(
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.px),
        backgroundColor: DesignTokens.surface,
        color: DesignTokens.inkPrimary,
      ),
      css(
        '&.slot-btn--selected, &.slot-btn--selected:hover, &.slot-btn--selected:active, &.slot-btn--selected:focus-visible',
      ).styles(
        backgroundColor: DesignTokens.accent,
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.5.px),
        color: DesignTokens.surface,
        raw: {'box-shadow': '0 6px 16px rgba(154, 91, 64, 0.28)'},
      ),
      css('&.slot-btn--selected span').styles(
        color: DesignTokens.surface,
      ),
      css('&.slot-btn--booked').styles(
        backgroundColor: DesignTokens.surfaceWarm,
        color: DesignTokens.inkMuted,
        opacity: 0.6,
        cursor: Cursor.notAllowed,
        raw: {'text-decoration': 'line-through'},
      ),
    ]),
    css('.slot-btn__sub').styles(
      fontSize: 10.5.px,
      fontWeight: FontWeight.w500,
      margin: Margin.only(top: 2.px),
      raw: {'text-decoration': 'none'},
    ),
  ]),

  // Client Intake Form
  css('.form-grid').styles(
    display: Display.grid,
    gap: Gap.all(16.px),
    raw: {'grid-template-columns': 'repeat(2, minmax(0, 1fr))'},
  ),
  css('.form-field').styles(
    display: Display.flex,
    flexDirection: FlexDirection.column,
    gap: Gap.all(6.px),
  ),
  css('.form-field--full').styles(
    raw: {'grid-column': '1 / -1'},
  ),
  css('.form-label').styles(
    fontSize: 12.5.px,
    fontWeight: FontWeight.w600,
    color: DesignTokens.inkSecondary,
  ),
  css('.form-input', [
    css('&').styles(
      width: 100.percent,
      padding: Padding.symmetric(horizontal: 14.px, vertical: 12.px),
      radius: BorderRadius.circular(11.px),
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
      backgroundColor: DesignTokens.canvas,
      color: DesignTokens.inkPrimary,
      fontSize: 14.px,
      raw: {
        'outline': 'none',
        'transition': 'border-color 150ms ease, background-color 150ms ease',
      },
    ),
    css('&:focus').styles(
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.5.px),
      backgroundColor: DesignTokens.surface,
    ),
  ]),
  css('.form-textarea').styles(
    minHeight: 92.px,
    raw: {'resize': 'vertical'},
  ),
  css('.form-error').styles(
    fontSize: 12.px,
    color: DesignTokens.danger,
    fontWeight: FontWeight.w500,
  ),

  // Sticky Summary Receipt Card
  css('.summary-card', [
    css('&').styles(
      position: Position.sticky(top: 96.px),
      backgroundColor: DesignTokens.surface,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      radius: BorderRadius.circular(18.px),
      padding: Padding.all(28.px),
      raw: {'box-shadow': '0 18px 44px rgba(31, 27, 24, 0.06)'},
    ),
    css('.summary-card__preview').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      gap: Gap.all(14.px),
      padding: Padding.only(bottom: 18.px),
      margin: Margin.only(bottom: 18.px),
      border: Border.only(
        bottom: BorderSide.solid(color: DesignTokens.border, width: 1.px),
      ),
    ),
    css('.summary-card__thumb').styles(
      width: 68.px,
      height: 54.px,
      radius: BorderRadius.circular(10.px),
      raw: {'object-fit': 'cover', 'object-position': 'center 20%', 'flex-shrink': '0'},
    ),
    css('.summary-row').styles(
      display: Display.flex,
      justifyContent: JustifyContent.spaceBetween,
      alignItems: AlignItems.baseline,
      gap: Gap.all(12.px),
      padding: Padding.symmetric(vertical: 7.px),
      fontSize: 13.5.px,
      color: DesignTokens.inkSecondary,
    ),
    css('.summary-row strong').styles(
      color: DesignTokens.inkPrimary,
      fontWeight: FontWeight.w600,
    ),
    css('.summary-divider').styles(
      height: 1.px,
      backgroundColor: DesignTokens.border,
      margin: Margin.symmetric(vertical: 14.px),
    ),
    css('.summary-total').styles(
      display: Display.flex,
      justifyContent: JustifyContent.spaceBetween,
      alignItems: AlignItems.baseline,
      padding: Padding.symmetric(vertical: 6.px),
    ),
    css('.summary-total__amount').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 32.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
    ),
    css('.summary-deposit').styles(
      display: Display.flex,
      justifyContent: JustifyContent.spaceBetween,
      padding: Padding.symmetric(horizontal: 14.px, vertical: 10.px),
      margin: Margin.only(top: 10.px, bottom: 20.px),
      radius: BorderRadius.circular(10.px),
      backgroundColor: DesignTokens.surfaceWarm,
      fontSize: 12.5.px,
      color: DesignTokens.inkSecondary,
    ),
    css('.summary-note').styles(
      fontSize: 12.px,
      color: DesignTokens.inkMuted,
      textAlign: TextAlign.center,
      margin: Margin.only(top: 12.px),
    ),
  ]),

  // Booking Confirmation Receipt State
  css('.confirmation-card', [
    css('&').styles(
      backgroundColor: DesignTokens.surface,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.5.px),
      radius: BorderRadius.circular(20.px),
      padding: Padding.all(40.px),
      maxWidth: 740.px,
      margin: const Margin.symmetric(horizontal: Unit.auto),
      raw: {'box-shadow': '0 22px 54px rgba(31, 27, 24, 0.08)'},
    ),
    css('.confirmation-badge').styles(
      display: Display.inlineFlex,
      alignItems: AlignItems.center,
      gap: Gap.all(8.px),
      padding: Padding.symmetric(horizontal: 14.px, vertical: 6.px),
      radius: BorderRadius.circular(999.px),
      backgroundColor: DesignTokens.successSoft,
      color: DesignTokens.success,
      fontSize: 12.px,
      fontWeight: FontWeight.w600,
      margin: Margin.only(bottom: 16.px),
    ),
    css('.confirmation-ref').styles(
      display: Display.inlineBlock,
      padding: Padding.symmetric(horizontal: 12.px, vertical: 6.px),
      radius: BorderRadius.circular(8.px),
      backgroundColor: DesignTokens.surfaceWarm,
      fontFamily: FontFamilies.monospace,
      fontSize: 13.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
    ),
    css('.confirmation-grid').styles(
      display: Display.grid,
      gap: Gap.all(16.px),
      margin: Margin.symmetric(vertical: 24.px),
      padding: Padding.all(20.px),
      radius: BorderRadius.circular(14.px),
      backgroundColor: DesignTokens.canvas,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      raw: {'grid-template-columns': 'repeat(2, minmax(0, 1fr))'},
    ),
    css('.confirmation-actions').styles(
      display: Display.flex,
      flexWrap: FlexWrap.wrap,
      gap: Gap.all(12.px),
    ),
  ]),

  // Portfolio Gallery & Lightbox
  css('.filter-bar').styles(
    display: Display.flex,
    flexWrap: FlexWrap.wrap,
    gap: Gap.all(10.px),
    margin: Margin.only(bottom: 32.px),
  ),
  css('.filter-pill', [
    css('&').styles(
      padding: Padding.symmetric(horizontal: 18.px, vertical: 9.px),
      radius: BorderRadius.circular(999.px),
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
      backgroundColor: Colors.transparent,
      color: DesignTokens.inkSecondary,
      fontSize: 13.px,
      fontWeight: FontWeight.w500,
      cursor: Cursor.pointer,
      raw: {'transition': 'all 160ms ease'},
    ),
    css('&:hover:not(.filter-pill--active)').styles(
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.inkPrimary, width: 1.px),
      color: DesignTokens.inkPrimary,
    ),
    css('&.filter-pill--active, &.filter-pill--active:hover').styles(
      backgroundColor: DesignTokens.obsidian,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.obsidian, width: 1.px),
      color: DesignTokens.boneText,
    ),
  ]),
  css('.portfolio-grid').styles(
    display: Display.grid,
    gap: Gap.all(24.px),
    raw: {'grid-template-columns': 'repeat(3, minmax(0, 1fr))'},
  ),
  css('.portfolio-card', [
    css('&').styles(
      position: const Position.relative(),
      display: Display.flex,
      flexDirection: FlexDirection.column,
      padding: Padding.zero,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      radius: BorderRadius.circular(16.px),
      overflow: Overflow.hidden,
      backgroundColor: DesignTokens.surface,
      cursor: Cursor.pointer,
      textAlign: TextAlign.left,
      raw: {'transition': 'transform 220ms ease, box-shadow 220ms ease'},
    ),
    css('&:hover').styles(
      raw: {
        'transform': 'translateY(-3px)',
        'box-shadow': '0 18px 36px rgba(31, 27, 24, 0.09)',
      },
    ),
    css('.portfolio-card__img').styles(
      width: 100.percent,
      raw: {
        'aspect-ratio': '4 / 5',
        'object-fit': 'cover',
        'object-position': 'center 18%',
        'transition': 'transform 320ms ease',
      },
    ),
    css('&:hover .portfolio-card__img').styles(
      raw: {'transform': 'scale(1.03)'},
    ),
    css('.portfolio-card__meta').styles(
      padding: Padding.symmetric(horizontal: 18.px, vertical: 15.px),
      backgroundColor: DesignTokens.surface,
    ),
    css('.portfolio-card__title').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 21.px,
      fontWeight: FontWeight.w500,
      color: DesignTokens.inkPrimary,
    ),
    css('.portfolio-card__sub').styles(
      fontSize: 12.px,
      color: DesignTokens.inkMuted,
      margin: Margin.only(top: 3.px),
    ),
  ]),
  css('.lightbox-backdrop', [
    css('&').styles(
      position: Position.fixed(top: 0.px, right: 0.px, bottom: 0.px, left: 0.px),
      zIndex: const ZIndex(100),
      display: Display.flex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
      padding: Padding.all(24.px),
      raw: {
        'background': 'rgba(20, 17, 15, 0.88)',
        'backdrop-filter': 'blur(8px)',
      },
    ),
    css('.lightbox-dialog').styles(
      display: Display.grid,
      width: 100.percent,
      maxWidth: 960.px,
      overflow: Overflow.hidden,
      radius: BorderRadius.circular(20.px),
      backgroundColor: DesignTokens.surface,
      raw: {'grid-template-columns': 'minmax(0, 1.15fr) minmax(0, 0.85fr)'},
    ),
    css('.lightbox-media').styles(
      backgroundColor: DesignTokens.obsidian,
      display: Display.flex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
    ),
    css('.lightbox-img').styles(
      width: 100.percent,
      maxHeight: 78.vh,
      raw: {'object-fit': 'contain'},
    ),
    css('.lightbox-info').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      justifyContent: JustifyContent.spaceBetween,
      padding: Padding.all(32.px),
      gap: Gap.all(20.px),
    ),
    css('.lightbox-controls').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
      gap: Gap.all(10.px),
      padding: Padding.only(top: 16.px),
      border: Border.only(
        top: BorderSide.solid(color: DesignTokens.border, width: 1.px),
      ),
    ),
  ]),

  // Testimonials
  css('.testimonials-grid').styles(
    display: Display.grid,
    gap: Gap.all(24.px),
    raw: {'grid-template-columns': 'repeat(3, minmax(0, 1fr))'},
  ),
  css('.testimonial-card', [
    css('&').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      justifyContent: JustifyContent.spaceBetween,
      gap: Gap.all(22.px),
      padding: Padding.all(30.px),
      radius: BorderRadius.circular(18.px),
      backgroundColor: DesignTokens.surface,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
    ),
    css('.testimonial-quote-mark').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 46.px,
      lineHeight: 0.7.em,
      color: DesignTokens.accent,
    ),
    css('.testimonial-quote').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 21.px,
      lineHeight: 1.45.em,
      color: DesignTokens.inkPrimary,
      fontStyle: FontStyle.italic,
    ),
    css('.testimonial-author').styles(
      fontSize: 13.5.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
    ),
    css('.testimonial-meta').styles(
      fontSize: 12.px,
      color: DesignTokens.inkMuted,
      margin: Margin.only(top: 2.px),
    ),
  ]),

  // FAQ Accordion
  css('.faq-list').styles(
    display: Display.flex,
    flexDirection: FlexDirection.column,
    maxWidth: 820.px,
    margin: const Margin.symmetric(horizontal: Unit.auto),
    border: Border.only(
      top: BorderSide.solid(color: DesignTokens.border, width: 1.px),
    ),
  ),
  css('.faq-item', [
    css('&').styles(
      border: Border.only(
        bottom: BorderSide.solid(color: DesignTokens.border, width: 1.px),
      ),
    ),
    css('.faq-trigger').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
      gap: Gap.all(16.px),
      width: 100.percent,
      padding: Padding.symmetric(vertical: 22.px),
      backgroundColor: Colors.transparent,
      border: Border.none,
      cursor: Cursor.pointer,
      textAlign: TextAlign.left,
    ),
    css('.faq-question').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 23.px,
      fontWeight: FontWeight.w500,
      color: DesignTokens.inkPrimary,
    ),
    css('.faq-icon').styles(
      display: Display.inlineFlex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
      width: 30.px,
      height: 30.px,
      radius: BorderRadius.circular(999.px),
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
      fontSize: 16.px,
      color: DesignTokens.inkPrimary,
      raw: {'flex-shrink': '0'},
    ),
    css('.faq-answer').styles(
      padding: Padding.only(bottom: 22.px, right: 36.px),
      fontSize: 14.5.px,
      color: DesignTokens.inkSecondary,
      lineHeight: 1.7.em,
    ),
  ]),

  // Editorial Footer
  css('.site-footer', [
    css('&').styles(
      backgroundColor: DesignTokens.obsidian,
      color: DesignTokens.boneText,
      padding: Padding.only(top: 68.px, bottom: 40.px),
    ),
    css('.footer-grid').styles(
      display: Display.grid,
      gap: Gap.all(40.px),
      padding: Padding.only(bottom: 44.px),
      border: Border.only(
        bottom: BorderSide.solid(color: DesignTokens.obsidianSoft, width: 1.px),
      ),
      raw: {'grid-template-columns': 'minmax(0, 1.4fr) minmax(0, 1fr) minmax(0, 1fr)'},
    ),
    css('.footer-heading').styles(
      fontSize: 11.px,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.16.em,
      textTransform: TextTransform.upperCase,
      color: DesignTokens.inkMuted,
      margin: Margin.only(bottom: 14.px),
    ),
    css('.footer-text').styles(
      fontSize: 14.px,
      color: const Color('#C9C0B5'),
      lineHeight: 1.7.em,
    ),
    css('.footer-bottom').styles(
      display: Display.flex,
      flexWrap: FlexWrap.wrap,
      justifyContent: JustifyContent.spaceBetween,
      gap: Gap.all(12.px),
      padding: Padding.only(top: 24.px),
      fontSize: 12.5.px,
      color: DesignTokens.inkMuted,
    ),
  ]),

  // Active Special Announcement Ribbon (Storefront)
  css('.promo-banner', [
    css('&').styles(
      backgroundColor: DesignTokens.obsidian,
      color: DesignTokens.boneText,
      padding: Padding.symmetric(vertical: 10.px),
      fontSize: 13.px,
    ),
    css('.promo-banner__inner').styles(
      display: Display.flex,
      flexWrap: FlexWrap.wrap,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
      gap: Gap.all(14.px),
      textAlign: TextAlign.center,
    ),
    css('.promo-banner__link').styles(
      color: const Color('#E8B79E'),
      fontWeight: FontWeight.w600,
      raw: {'white-space': 'nowrap'},
    ),
  ]),
  css('.status-dot--waitlist').styles(
    backgroundColor: DesignTokens.warning,
  ),
  css('.package-card__promo-badge').styles(
    position: Position.absolute(top: 14.px, right: 14.px),
    padding: Padding.symmetric(horizontal: 11.px, vertical: 5.px),
    radius: BorderRadius.circular(999.px),
    backgroundColor: DesignTokens.accent,
    color: DesignTokens.surface,
    fontSize: 11.px,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.06.em,
  ),
  css('.package-card__price-group').styles(
    display: Display.flex,
    alignItems: AlignItems.baseline,
    gap: Gap.all(8.px),
  ),
  css('.price-strike').styles(
    fontSize: 15.px,
    color: DesignTokens.inkMuted,
    raw: {'text-decoration': 'line-through'},
  ),
  css('.pkg-pill__tag').styles(
    fontSize: 11.5.px,
    fontWeight: FontWeight.w600,
    color: DesignTokens.success,
  ),
  css('.summary-row--discount').styles(
    color: DesignTokens.success,
    fontWeight: FontWeight.w600,
  ),
  css('.summary-row--discount strong').styles(
    color: DesignTokens.success,
  ),

  // =========================================================================
  // PHOTOGRAPHER CMS DASHBOARD
  // =========================================================================
  css('.cms-shell', [
    css('&').styles(
      display: Display.grid,
      minHeight: 100.vh,
      raw: {'grid-template-columns': '260px minmax(0, 1fr)'},
    ),
    css('.cms-sidebar').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      justifyContent: JustifyContent.spaceBetween,
      backgroundColor: DesignTokens.obsidian,
      color: DesignTokens.boneText,
      padding: Padding.all(26.px),
      border: Border.only(
        right: BorderSide.solid(color: DesignTokens.obsidianSoft, width: 1.px),
      ),
    ),
    css('.cms-sidebar__brand').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(4.px),
      padding: Padding.only(bottom: 24.px),
      border: Border.only(
        bottom: BorderSide.solid(color: DesignTokens.obsidianSoft, width: 1.px),
      ),
    ),
    css('.cms-sidebar__title').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 23.px,
      color: DesignTokens.boneText,
    ),
    css('.cms-sidebar__sub').styles(
      fontSize: 11.px,
      letterSpacing: 0.14.em,
      textTransform: TextTransform.upperCase,
      color: DesignTokens.accent,
      fontWeight: FontWeight.w600,
    ),
    css('.cms-mobile-exit').styles(
      display: Display.none,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
      minHeight: 36.px,
      padding: Padding.symmetric(horizontal: 12.px, vertical: 6.px),
      radius: BorderRadius.circular(999.px),
      border: Border.all(style: BorderStyle.solid, color: const Color('#453E38'), width: 1.px),
      backgroundColor: DesignTokens.obsidianSoft,
      color: DesignTokens.boneText,
      fontSize: 12.5.px,
      fontWeight: FontWeight.w600,
      cursor: Cursor.pointer,
      raw: {'white-space': 'nowrap', 'flex-shrink': '0'},
    ),
    css('.cms-page-title').styles(
      fontSize: 34.px,
      margin: Margin.only(top: 4.px),
    ),
    css('.cms-nav').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(8.px),
      margin: Margin.only(top: 24.px),
    ),
    css('.cms-nav-btn', [
      css('&').styles(
        display: Display.flex,
        alignItems: AlignItems.center,
        justifyContent: JustifyContent.spaceBetween,
        width: 100.percent,
        padding: Padding.symmetric(horizontal: 14.px, vertical: 11.px),
        radius: BorderRadius.circular(11.px),
        backgroundColor: Colors.transparent,
        border: Border.none,
        color: const Color('#C9C0B5'),
        fontSize: 13.5.px,
        fontWeight: FontWeight.w500,
        cursor: Cursor.pointer,
        textAlign: TextAlign.left,
        raw: {'transition': 'all 150ms ease'},
      ),
      css('&:hover:not(.cms-nav-btn--active)').styles(
        backgroundColor: DesignTokens.obsidianSoft,
        color: DesignTokens.boneText,
      ),
      css(
        '&.cms-nav-btn--active, &.cms-nav-btn--active:hover, &.cms-nav-btn--active:active',
      ).styles(
        backgroundColor: DesignTokens.accent,
        color: DesignTokens.surface,
        fontWeight: FontWeight.w600,
      ),
    ]),
    css('.cms-main').styles(
      padding: Padding.all(36.px),
      backgroundColor: DesignTokens.canvas,
      overflow: Overflow.auto,
    ),
    css('.cms-topbar').styles(
      display: Display.flex,
      flexWrap: FlexWrap.wrap,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
      gap: Gap.all(16.px),
      margin: Margin.only(bottom: 28.px),
    ),
    css('.cms-stats-grid').styles(
      display: Display.grid,
      gap: Gap.all(18.px),
      margin: Margin.only(bottom: 28.px),
      raw: {'grid-template-columns': 'repeat(4, minmax(0, 1fr))'},
    ),
    css('.cms-stat-card').styles(
      backgroundColor: DesignTokens.surface,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      radius: BorderRadius.circular(15.px),
      padding: Padding.all(20.px),
    ),
    css('.cms-stat-label').styles(
      fontSize: 11.5.px,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1.em,
      textTransform: TextTransform.upperCase,
      color: DesignTokens.inkMuted,
    ),
    css('.cms-stat-val').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 32.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
      margin: Margin.only(top: 6.px),
      lineHeight: 1.1.em,
    ),
    css('.cms-panel').styles(
      backgroundColor: DesignTokens.surface,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      radius: BorderRadius.circular(16.px),
      padding: Padding.all(24.px),
    ),
    css('.cms-toolbar').styles(
      display: Display.flex,
      flexWrap: FlexWrap.wrap,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
      gap: Gap.all(14.px),
      margin: Margin.only(bottom: 20.px),
    ),
    css('.cms-search').styles(
      minWidth: 260.px,
      padding: Padding.symmetric(horizontal: 14.px, vertical: 10.px),
      radius: BorderRadius.circular(999.px),
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
      backgroundColor: DesignTokens.canvas,
      fontSize: 13.5.px,
      color: DesignTokens.inkPrimary,
      raw: {'outline': 'none'},
    ),
    css('.cms-table-wrap').styles(
      overflow: Overflow.auto,
    ),
    css('.cms-table', [
      css('&').styles(
        width: 100.percent,
        raw: {'border-collapse': 'collapse'},
      ),
      css('th').styles(
        textAlign: TextAlign.left,
        fontSize: 11.px,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.1.em,
        textTransform: TextTransform.upperCase,
        color: DesignTokens.inkMuted,
        padding: Padding.symmetric(horizontal: 12.px, vertical: 12.px),
        border: Border.only(
          bottom: BorderSide.solid(color: DesignTokens.border, width: 1.px),
        ),
      ),
      css('td').styles(
        padding: Padding.symmetric(horizontal: 12.px, vertical: 14.px),
        fontSize: 13.5.px,
        color: DesignTokens.inkPrimary,
        border: Border.only(
          bottom: BorderSide.solid(color: DesignTokens.surfaceWarm, width: 1.px),
        ),
        raw: {'vertical-align': 'middle'},
      ),
      css('tbody tr:hover').styles(
        backgroundColor: DesignTokens.canvas,
      ),
    ]),
    css('.cms-cell-stack').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(2.px),
      raw: {'min-width': '0'},
    ),
    css('.cms-client-name').styles(
      fontSize: 14.5.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
      lineHeight: 1.3.em,
    ),
    css('.cms-client-email').styles(
      fontSize: 12.px,
      color: DesignTokens.inkMuted,
      overflow: Overflow.hidden,
      textOverflow: TextOverflow.ellipsis,
    ),
    css('.cms-session-date').styles(
      fontSize: 13.5.px,
      fontWeight: FontWeight.w500,
      color: DesignTokens.inkPrimary,
    ),
    css('.cms-session-meta').styles(
      fontSize: 12.px,
      color: DesignTokens.inkMuted,
    ),
    css('.cms-booking-total').styles(
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
    ),
    css('.cms-calendar-split').styles(
      display: Display.grid,
      gap: Gap.all(24.px),
      raw: {'grid-template-columns': 'minmax(0, 1fr) minmax(0, 1fr)'},
    ),
    css('.cms-clients-grid').styles(
      display: Display.grid,
      gap: Gap.all(18.px),
      raw: {'grid-template-columns': 'repeat(3, minmax(0, 1fr))'},
    ),
    css('.cms-client-card').styles(
      backgroundColor: DesignTokens.canvas,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      radius: BorderRadius.circular(14.px),
      padding: Padding.all(20.px),
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(10.px),
    ),
    css('.cms-stack').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(20.px),
      raw: {'min-width': '0'},
    ),
    css('.cms-stack-sm').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(12.px),
      raw: {'min-width': '0'},
    ),
    css('.cms-two-col').styles(
      display: Display.grid,
      gap: Gap.all(20.px),
      alignItems: AlignItems.start,
      raw: {'grid-template-columns': 'repeat(2, minmax(0, 1fr))'},
    ),
    css('.cms-subcard').styles(
      backgroundColor: DesignTokens.canvas,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      radius: BorderRadius.circular(14.px),
      padding: Padding.all(18.px),
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(12.px),
    ),
    css('.cms-list-row').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
      gap: Gap.all(12.px),
      padding: Padding.all(14.px),
      radius: BorderRadius.circular(12.px),
      backgroundColor: DesignTokens.canvas,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
    ),
    css('.cms-chip-grid').styles(
      display: Display.flex,
      flexWrap: FlexWrap.wrap,
      gap: Gap.all(8.px),
    ),
    css('.cms-chip', [
      css('&').styles(
        minHeight: 38.px,
        padding: Padding.symmetric(horizontal: 13.px, vertical: 7.px),
        radius: BorderRadius.circular(999.px),
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
        backgroundColor: DesignTokens.surface,
        color: DesignTokens.inkPrimary,
        fontSize: 12.5.px,
        fontWeight: FontWeight.w500,
        cursor: Cursor.pointer,
      ),
      css('&.cms-chip--active, &.cms-chip--active:hover').styles(
        backgroundColor: DesignTokens.accent,
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 1.px),
        color: DesignTokens.surface,
        fontWeight: FontWeight.w600,
      ),
      css('&.cms-chip--closed, &.cms-chip--closed:hover').styles(
        backgroundColor: DesignTokens.dangerSoft,
        border: Border.all(style: BorderStyle.solid, color: DesignTokens.danger, width: 1.px),
        color: DesignTokens.danger,
        fontWeight: FontWeight.w600,
      ),
    ]),
  ]),
  css('.cms-quick-contact').styles(
    display: Display.inlineFlex,
    alignItems: AlignItems.center,
    minHeight: 32.px,
    padding: Padding.symmetric(horizontal: 11.px, vertical: 4.px),
    radius: BorderRadius.circular(999.px),
    border: Border.all(style: BorderStyle.solid, color: DesignTokens.borderStrong, width: 1.px),
    backgroundColor: DesignTokens.canvas,
    color: DesignTokens.inkPrimary,
    fontSize: 12.px,
    fontWeight: FontWeight.w600,
  ),
  css('.cms-toast').styles(
    padding: Padding.symmetric(horizontal: 16.px, vertical: 12.px),
    radius: BorderRadius.circular(12.px),
    backgroundColor: DesignTokens.successSoft,
    border: Border.all(style: BorderStyle.solid, color: DesignTokens.success, width: 1.px),
    color: DesignTokens.success,
    fontSize: 13.5.px,
    fontWeight: FontWeight.w600,
  ),
  css('.cms-media-slots-grid').styles(
    display: Display.grid,
    gap: Gap.all(18.px),
    raw: {'grid-template-columns': 'repeat(2, minmax(0, 1fr))'},
  ),
  css('.cms-media-gallery-grid').styles(
    display: Display.grid,
    gap: Gap.all(18.px),
    raw: {'grid-template-columns': 'repeat(3, minmax(0, 1fr))'},
  ),
  css('.cms-media-card', [
    css('&').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      backgroundColor: DesignTokens.canvas,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      radius: BorderRadius.circular(14.px),
      overflow: Overflow.hidden,
    ),
    css('.cms-media-card__thumb-wrap').styles(
      position: const Position.relative(),
      backgroundColor: DesignTokens.surfaceWarm,
      overflow: Overflow.hidden,
    ),
    css('.cms-media-card__thumb').styles(
      width: 100.percent,
      raw: {'aspect-ratio': '4 / 3', 'object-fit': 'cover', 'object-position': 'center 20%'},
    ),
    css('.cms-media-card__ratio').styles(
      position: Position.absolute(top: 10.px, left: 10.px),
      padding: Padding.symmetric(horizontal: 10.px, vertical: 4.px),
      radius: BorderRadius.circular(999.px),
      color: DesignTokens.boneText,
      fontSize: 11.px,
      fontWeight: FontWeight.w600,
      raw: {'background': 'rgba(27, 24, 21, 0.78)', 'backdrop-filter': 'blur(6px)'},
    ),
    css('.cms-media-card__custom').styles(
      position: Position.absolute(top: 10.px, right: 10.px),
      padding: Padding.symmetric(horizontal: 10.px, vertical: 4.px),
      radius: BorderRadius.circular(999.px),
      backgroundColor: DesignTokens.accent,
      color: DesignTokens.surface,
      fontSize: 11.px,
      fontWeight: FontWeight.w700,
    ),
    css('.cms-media-card__body').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(12.px),
      padding: Padding.all(16.px),
    ),
    css('.cms-media-card__actions').styles(
      display: Display.flex,
      flexWrap: FlexWrap.wrap,
      gap: Gap.all(8.px),
    ),
  ]),
  css('.cms-file-trigger').styles(
    position: const Position.relative(),
    cursor: Cursor.pointer,
  ),
  css('.cms-file-input').styles(
    display: Display.none,
  ),
  css('.cms-upload-box', [
    css('&').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(14.px),
      padding: Padding.all(18.px),
      radius: BorderRadius.circular(14.px),
      backgroundColor: DesignTokens.canvas,
      border: Border.all(
        style: BorderStyle.dashed,
        color: DesignTokens.borderStrong,
        width: 1.5.px,
      ),
    ),
    css('.cms-upload-box__preview').styles(
      width: 100.percent,
      radius: BorderRadius.circular(10.px),
      raw: {'aspect-ratio': '4 / 3', 'object-fit': 'cover', 'object-position': 'center 20%'},
    ),
    css('.cms-upload-box__empty').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
      gap: Gap.all(6.px),
      padding: Padding.symmetric(horizontal: 16.px, vertical: 28.px),
      textAlign: TextAlign.center,
    ),
    css('.cms-upload-box__icon').styles(
      display: Display.inlineFlex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.center,
      width: 44.px,
      height: 44.px,
      radius: BorderRadius.circular(999.px),
      backgroundColor: DesignTokens.accentSoft,
      color: DesignTokens.accent,
      fontSize: 22.px,
      fontWeight: FontWeight.w600,
    ),
    css('.cms-upload-presets').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(8.px),
    ),
  ]),
  css('.cms-preset-strip').styles(
    display: Display.flex,
    gap: Gap.all(8.px),
    padding: Padding.only(top: 4.px, bottom: 2.px),
    raw: {
      'overflow-x': 'auto',
      '-webkit-overflow-scrolling': 'touch',
      'scrollbar-width': 'none',
    },
  ),
  css('.cms-preset-thumb', [
    css('&').styles(
      padding: Padding.zero,
      width: 56.px,
      height: 56.px,
      radius: BorderRadius.circular(10.px),
      overflow: Overflow.hidden,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 2.px),
      backgroundColor: DesignTokens.surfaceWarm,
      cursor: Cursor.pointer,
      raw: {'flex-shrink': '0'},
    ),
    css('&.cms-preset-thumb--active').styles(
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.accent, width: 2.5.px),
    ),
    css('img').styles(
      width: 100.percent,
      height: 100.percent,
      raw: {'object-fit': 'cover', 'object-position': 'center 20%'},
    ),
  ]),

  // Status badges
  css('.status-badge').styles(
    display: Display.inlineFlex,
    alignItems: AlignItems.center,
    padding: Padding.symmetric(horizontal: 10.px, vertical: 4.px),
    radius: BorderRadius.circular(999.px),
    fontSize: 11.5.px,
    fontWeight: FontWeight.w600,
  ),
  css('.status-badge--pending').styles(
    backgroundColor: DesignTokens.warningSoft,
    color: DesignTokens.warning,
  ),
  css('.status-badge--confirmed').styles(
    backgroundColor: DesignTokens.successSoft,
    color: DesignTokens.success,
  ),
  css('.status-badge--completed').styles(
    backgroundColor: DesignTokens.infoSoft,
    color: DesignTokens.info,
  ),
  css('.status-badge--cancelled').styles(
    backgroundColor: DesignTokens.dangerSoft,
    color: DesignTokens.danger,
  ),

  // CMS Slide-Over Drawer
  css('.drawer-backdrop', [
    css('&').styles(
      position: Position.fixed(top: 0.px, right: 0.px, bottom: 0.px, left: 0.px),
      zIndex: const ZIndex(90),
      display: Display.flex,
      justifyContent: JustifyContent.end,
      raw: {'background': 'rgba(20, 17, 15, 0.45)'},
    ),
    css('.drawer-panel').styles(
      width: 100.percent,
      maxWidth: 460.px,
      height: 100.percent,
      backgroundColor: DesignTokens.surface,
      padding: Padding.all(32.px),
      overflow: Overflow.auto,
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(20.px),
      raw: {'box-shadow': '-16px 0 40px rgba(20, 17, 15, 0.16)'},
    ),
  ]),

  // Responsive Breakpoints (Tablet & Mobile-First Ergonomics)
  css.media(MediaQuery.screen(maxWidth: 1024.px), [
    css('.hero .hero__grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    css('.hero .hero__floating-card').styles(
      position: Position.static,
      margin: Margin.only(top: 14.px),
    ),
    css('.packages-grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    css('.booking-layout').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    css('.summary-card').styles(
      position: Position.static,
    ),
    css('.portfolio-grid').styles(
      raw: {'grid-template-columns': 'repeat(2, minmax(0, 1fr))'},
    ),
    css('.testimonials-grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    // Switch CMS shell to flex column on tablet/mobile to prevent CSS Grid 1fr horizontal blowout
    css('.cms-shell').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      width: 100.percent,
      maxWidth: 100.percent,
      raw: {'overflow-x': 'clip'},
    ),
    css('.cms-shell .cms-sidebar').styles(
      width: 100.percent,
      maxWidth: 100.percent,
      border: Border.only(
        bottom: BorderSide.solid(color: DesignTokens.obsidianSoft, width: 1.px),
      ),
      raw: {
        'min-width': '0',
        'padding': 'calc(14px + env(safe-area-inset-top, 0px)) 16px 12px',
      },
    ),
    css('.cms-shell .cms-sidebar__brand').styles(
      display: Display.flex,
      flexDirection: FlexDirection.row,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
      gap: Gap.all(12.px),
      padding: Padding.only(bottom: 12.px),
    ),
    css('.cms-shell .cms-sidebar__title').styles(
      fontSize: 20.px,
    ),
    css('.cms-shell .cms-mobile-exit').styles(
      display: Display.inlineFlex,
    ),
    css('.cms-shell .cms-desktop-back').styles(
      display: Display.none,
    ),
    css('.cms-shell .cms-sidebar__note').styles(
      display: Display.none,
    ),
    css('.cms-shell .cms-nav').styles(
      flexDirection: FlexDirection.row,
      width: 100.percent,
      maxWidth: 100.percent,
      margin: Margin.only(top: 10.px),
      padding: Padding.only(bottom: 2.px),
      raw: {
        'min-width': '0',
        'overflow-x': 'auto',
        '-webkit-overflow-scrolling': 'touch',
        'scrollbar-width': 'none',
      },
    ),
    css('.cms-shell .cms-nav-btn').styles(
      width: Unit.auto,
      minHeight: 40.px,
      padding: Padding.symmetric(horizontal: 14.px, vertical: 8.px),
      gap: Gap.all(6.px),
      raw: {'white-space': 'nowrap', 'flex-shrink': '0'},
    ),
    css('.cms-shell .cms-main').styles(
      width: 100.percent,
      maxWidth: 100.percent,
      raw: {
        'min-width': '0',
        'overflow-x': 'clip',
        'padding': '18px 16px calc(36px + env(safe-area-inset-bottom, 0px))',
      },
    ),
    css('.cms-shell .cms-page-title').styles(
      fontSize: 26.px,
    ),
    css('.cms-shell .cms-stats-grid').styles(
      gap: Gap.all(10.px),
      margin: Margin.only(bottom: 18.px),
      raw: {'grid-template-columns': 'repeat(2, minmax(0, 1fr))'},
    ),
    css('.cms-shell .cms-stat-card').styles(
      padding: Padding.all(14.px),
    ),
    css('.cms-shell .cms-stat-val').styles(
      fontSize: 23.px,
    ),
    css('.cms-shell .cms-two-col').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    css('.cms-shell .cms-calendar-split').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    css('.cms-shell .cms-clients-grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    css('.cms-media-gallery-grid').styles(
      raw: {'grid-template-columns': 'repeat(2, minmax(0, 1fr))'},
    ),
  ]),
  css.media(MediaQuery.screen(maxWidth: 820.px), [
    css('.site-header .nav-links').styles(
      display: Display.none,
    ),
    css('.site-header .nav-desktop-only').styles(
      display: Display.none,
    ),
    css('.site-header .mobile-menu-btn').styles(
      display: Display.inlineFlex,
    ),
  ]),
  css.media(MediaQuery.screen(maxWidth: 768.px), [
    // Reserve space for the sticky mobile bottom booking bar
    css('.storefront-shell').styles(
      padding: Padding.only(bottom: 84.px),
    ),
    css('.mobile-booking-bar').styles(
      display: Display.flex,
    ),
    css('.container').styles(
      padding: Padding.symmetric(horizontal: 16.px),
    ),
    css('.site-header .site-header__inner').styles(
      height: 64.px,
    ),
    css('.site-header .brand-name').styles(
      fontSize: 19.px,
    ),
    css('.section-block').styles(
      padding: Padding.symmetric(vertical: 52.px),
    ),
    css('.section-header').styles(
      margin: Margin.only(bottom: 28.px),
    ),
    css('.hero').styles(
      padding: Padding.only(top: 28.px, bottom: 48.px),
    ),
    css('.hero .hero__grid').styles(
      gap: Gap.all(32.px),
    ),
    css('.hero .hero__cta-row').styles(
      flexDirection: FlexDirection.column,
    ),
    css('.hero .hero__cta-row .btn').styles(
      width: 100.percent,
      minHeight: 48.px,
    ),
    css('.hero .hero__metrics').styles(
      gap: Gap.all(12.px),
      padding: Padding.only(top: 20.px),
    ),
    css('.hero .hero__metric-val').styles(
      fontSize: 22.px,
    ),
    css('.hero .hero__img').styles(
      raw: {'aspect-ratio': '4 / 4'},
    ),
    css('.package-card .package-card__img').styles(
      raw: {'aspect-ratio': '16 / 10'},
    ),
    css('.package-card .package-card__body').styles(
      padding: Padding.all(20.px),
    ),
    css('.booking-card').styles(
      padding: Padding.all(18.px),
    ),
    css('.booking-card__head').styles(
      flexDirection: FlexDirection.column,
      alignItems: AlignItems.start,
      gap: Gap.all(6.px),
    ),
    css('.summary-card').styles(
      padding: Padding.all(20.px),
    ),
    css('.pkg-selector-grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    css('.datetime-grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    css('.calendar-box').styles(
      padding: Padding.all(14.px),
    ),
    css('.calendar-box .cal-nav-btn').styles(
      width: 40.px,
      height: 40.px,
      fontSize: 16.px,
    ),
    css('.calendar-box .cal-day').styles(
      height: 44.px,
      fontSize: 14.px,
    ),
    css('.slots-panel .slot-btn').styles(
      minHeight: 54.px,
      padding: Padding.symmetric(horizontal: 10.px, vertical: 12.px),
    ),
    css('.addon-item').styles(
      padding: Padding.symmetric(horizontal: 14.px, vertical: 14.px),
      gap: Gap.all(10.px),
    ),
    css('.form-grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    // 16px input size prevents automatic zoom on iOS Safari
    css('.form-input, .cms-shell .cms-search').styles(
      fontSize: 16.px,
      minHeight: 48.px,
    ),
    css('.btn').styles(
      minHeight: 46.px,
    ),
    css('.confirmation-card').styles(
      padding: Padding.all(22.px),
    ),
    css('.confirmation-card .confirmation-grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    css('.confirmation-card .confirmation-actions .btn').styles(
      width: 100.percent,
    ),
    // Swipeable single-row category & status filter bar on phones
    css('.filter-bar').styles(
      flexWrap: FlexWrap.nowrap,
      margin: Margin.only(bottom: 22.px),
      padding: Padding.only(bottom: 4.px),
      raw: {
        'overflow-x': 'auto',
        '-webkit-overflow-scrolling': 'touch',
        'scrollbar-width': 'none',
      },
    ),
    css('.filter-pill').styles(
      minHeight: 42.px,
      raw: {'flex-shrink': '0', 'white-space': 'nowrap'},
    ),
    css('.portfolio-grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    css('.lightbox-backdrop').styles(
      padding: Padding.all(12.px),
    ),
    css('.lightbox-backdrop .lightbox-dialog').styles(
      raw: {
        'grid-template-columns': '1fr',
        'max-height': '92dvh',
        'overflow-y': 'auto',
      },
    ),
    css('.lightbox-backdrop .lightbox-img').styles(
      maxHeight: 44.vh,
    ),
    css('.lightbox-backdrop .lightbox-info').styles(
      padding: Padding.all(20.px),
    ),
    css('.faq-item .faq-question').styles(
      fontSize: 19.px,
    ),
    css('.site-footer .footer-grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    // Mobile Photographer CMS: native-feeling editorial booking cards
    css('.cms-shell .cms-topbar').styles(
      margin: Margin.only(bottom: 18.px),
    ),
    css('.cms-shell .cms-toolbar').styles(
      flexDirection: FlexDirection.column,
      alignItems: AlignItems.stretch,
    ),
    css('.cms-shell .cms-search').styles(
      width: 100.percent,
      minWidth: 0.px,
    ),
    css('.cms-shell .cms-panel').styles(
      padding: Padding.all(16.px),
    ),
    css('.cms-shell .cms-panel--bookings').styles(
      padding: Padding.zero,
      backgroundColor: Colors.transparent,
      border: Border.none,
    ),
    css('.cms-shell .cms-table-wrap').styles(
      overflow: Overflow.visible,
    ),
    css('.cms-shell .cms-table thead').styles(
      display: Display.none,
    ),
    css('.cms-shell .cms-table, .cms-shell .cms-table tbody').styles(
      display: Display.block,
      width: 100.percent,
    ),
    css('.cms-shell .cms-table .cms-booking-row').styles(
      display: Display.grid,
      alignItems: AlignItems.center,
      backgroundColor: DesignTokens.surface,
      border: Border.all(style: BorderStyle.solid, color: DesignTokens.border, width: 1.px),
      radius: BorderRadius.circular(16.px),
      padding: Padding.all(18.px),
      margin: Margin.only(bottom: 14.px),
      raw: {
        'grid-template-columns': 'minmax(0, 1fr) auto',
        'grid-template-areas':
            '"client status" "package package" "session session" "ref total" "action action"',
        'gap': '12px',
        'box-shadow': '0 4px 18px rgba(31, 27, 24, 0.05)',
      },
    ),
    css('.cms-shell .cms-table .cms-booking-row:hover').styles(
      backgroundColor: DesignTokens.surface,
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-cell').styles(
      padding: Padding.zero,
      border: Border.none,
      raw: {'min-width': '0'},
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-cell--client').styles(
      textAlign: TextAlign.left,
      raw: {'grid-area': 'client'},
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-client-name').styles(
      fontSize: 17.px,
      fontWeight: FontWeight.w600,
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-client-email').styles(
      fontSize: 12.5.px,
      whiteSpace: WhiteSpace.noWrap,
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-cell--status').styles(
      alignSelf: AlignSelf.start,
      raw: {'grid-area': 'status', 'justify-self': 'end'},
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-cell--package').styles(
      display: Display.flex,
      justifyContent: JustifyContent.spaceBetween,
      alignItems: AlignItems.baseline,
      gap: Gap.all(12.px),
      padding: Padding.only(top: 12.px),
      border: Border.only(
        top: BorderSide.solid(color: DesignTokens.surfaceWarm, width: 1.px),
      ),
      textAlign: TextAlign.right,
      raw: {'grid-area': 'package'},
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-cell--session').styles(
      display: Display.flex,
      justifyContent: JustifyContent.spaceBetween,
      alignItems: AlignItems.start,
      gap: Gap.all(12.px),
      textAlign: TextAlign.right,
      raw: {'grid-area': 'session'},
    ),
    css(
      '.cms-shell .cms-table .cms-booking-row .cms-cell--package::before, '
      '.cms-shell .cms-table .cms-booking-row .cms-cell--session::before',
    ).styles(
      fontSize: 11.px,
      fontWeight: FontWeight.w700,
      textTransform: TextTransform.upperCase,
      letterSpacing: 0.08.em,
      color: DesignTokens.inkMuted,
      textAlign: TextAlign.left,
      raw: {'content': 'attr(data-label)', 'flex-shrink': '0'},
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-cell-stack--right').styles(
      alignItems: AlignItems.end,
      textAlign: TextAlign.right,
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-cell--ref').styles(
      padding: Padding.only(top: 12.px),
      border: Border.only(
        top: BorderSide.solid(color: DesignTokens.surfaceWarm, width: 1.px),
      ),
      raw: {'grid-area': 'ref'},
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-cell--total').styles(
      padding: Padding.only(top: 12.px),
      border: Border.only(
        top: BorderSide.solid(color: DesignTokens.surfaceWarm, width: 1.px),
      ),
      textAlign: TextAlign.right,
      raw: {'grid-area': 'total', 'justify-self': 'end'},
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-booking-total').styles(
      fontFamily: DesignTokens.serifFont,
      fontSize: 22.px,
      fontWeight: FontWeight.w600,
      color: DesignTokens.inkPrimary,
    ),
    css('.cms-shell .cms-table .cms-booking-row .cms-cell--action').styles(
      padding: Padding.only(top: 4.px),
      raw: {'grid-area': 'action'},
    ),
    css('.cms-shell .cms-inspect-btn').styles(
      width: 100.percent,
      minHeight: 44.px,
    ),
    css('.cms-shell .cms-list-row').styles(
      flexWrap: FlexWrap.wrap,
    ),
    css('.cms-media-slots-grid, .cms-media-gallery-grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
    css('.drawer-backdrop .drawer-panel').styles(
      maxWidth: 100.percent,
      raw: {
        'padding':
            'calc(20px + env(safe-area-inset-top, 0px)) 18px calc(24px + env(safe-area-inset-bottom, 0px))',
      },
    ),
  ]),
  css.media(MediaQuery.screen(maxWidth: 420.px), [
    css('.slots-panel .slots-grid').styles(
      raw: {'grid-template-columns': '1fr'},
    ),
  ]),
];
