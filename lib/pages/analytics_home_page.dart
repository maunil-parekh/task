import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:syncfusion_flutter_maps/maps.dart';

class AnalyticsHomePage extends StatefulWidget {
  const AnalyticsHomePage({super.key});

  static const routeName = '/analytics';

  @override
  State<AnalyticsHomePage> createState() => _AnalyticsHomePageState();
}

class _AnalyticsHomePageState extends State<AnalyticsHomePage> {
  int _selectedBottomIndex = 2;
  bool _isCountrySortAscending = true;

  static const List<MapColorMapper> _geoColorMappers = <MapColorMapper>[
    MapColorMapper(value: 'primary', color: Color(0xFF1F63E9)),
    MapColorMapper(value: 'secondary', color: Color(0xFFF39A4D)),
    MapColorMapper(value: 'tertiary', color: Color(0xFFF1BE42)),
  ];

  final List<_CountryEntry> _countryEntries = <_CountryEntry>[
    _CountryEntry(
      countryCode: 'Ind',
      countryName: 'Ind',
      profileView: 102,
      leads: 112,
      contactSave: 77,
      selected: false,
    ),
    _CountryEntry(
      countryCode: 'USA',
      countryName: 'USA',
      profileView: 102,
      leads: 112,
      contactSave: 77,
      selected: true,
    ),
    _CountryEntry(
      countryCode: 'AUS',
      countryName: 'AUS',
      profileView: 102,
      leads: 112,
      contactSave: 77,
      selected: true,
    ),
    _CountryEntry(
      countryCode: 'UK',
      countryName: 'UK',
      profileView: 102,
      leads: 112,
      contactSave: 77,
      selected: false,
    ),
  ];

  static const List<_OverviewMetric> _overviewMetrics = <_OverviewMetric>[
    _OverviewMetric(
      title: 'Taps',
      value: '20',
      trendText: '44.2%',
      isPositive: true,
      iconAssetPath: 'assets/icons/tap.svg',
    ),
    _OverviewMetric(
      title: 'Leads',
      value: '100',
      trendText: '2.8%',
      isPositive: false,
      iconAssetPath: 'assets/icons/Lead.svg',
    ),
    _OverviewMetric(
      title: 'Link tap',
      value: '50',
      trendText: '8%',
      isPositive: true,
      iconAssetPath: 'assets/icons/link.svg',
    ),
  ];

  static const List<_LinkClickItem> _linkItems = <_LinkClickItem>[
    _LinkClickItem(
      platform: 'facebook',
      url: 'www.facebook.com/url..',
      clicks: 15,
      badgeAssetPath: 'assets/icons/facebook.svg',
      badgeColor: Color(0xFF3567D6),
    ),
    _LinkClickItem(
      platform: 'linkedin',
      url: 'www.linkedin.com/url..',
      clicks: 15,
      badgeAssetPath: 'assets/icons/linkedin.svg',
      badgeColor: Color(0xFF0A66C2),
    ),
    _LinkClickItem(
      platform: 'instagram',
      url: 'www.insta.com/url..',
      clicks: 15,
      badgeAssetPath: 'assets/icons/instagram.svg',
      badgeColor: Color(0xFFE1306C),
    ),
    _LinkClickItem(
      platform: 'linkedin',
      url: 'www.linkedin.com/url..',
      clicks: 15,
      badgeAssetPath: 'assets/icons/linkedin.svg',
      badgeColor: Color(0xFF0A66C2),
    ),
    _LinkClickItem(
      platform: 'instagram',
      url: 'www.insta.com/url..',
      clicks: 15,
      badgeAssetPath: 'assets/icons/instagram.svg',
      badgeColor: Color(0xFFE1306C),
    ),
  ];

  static const List<_TapChartPoint> _tapChartData = <_TapChartPoint>[
    _TapChartPoint(month: 'Jan', primary: 18, secondary: 16, tertiary: 14),
    _TapChartPoint(month: 'Feb', primary: 31, secondary: 29, tertiary: 24),
    _TapChartPoint(month: 'Mar', primary: 13, secondary: 12, tertiary: 11),
    _TapChartPoint(month: 'Apr', primary: 25, secondary: 23, tertiary: 22),
    _TapChartPoint(month: 'May', primary: 34, secondary: 31, tertiary: 27),
    _TapChartPoint(month: 'Jun', primary: 27, secondary: 24, tertiary: 21),
    _TapChartPoint(month: 'Jul', primary: 21, secondary: 19, tertiary: 18),
    _TapChartPoint(month: 'Aug', primary: 16, secondary: 15, tertiary: 13),
  ];

  static const List<_LeadChartPoint> _leadChartData = <_LeadChartPoint>[
    _LeadChartPoint(x: 0, primary: 0, secondary: 84),
    _LeadChartPoint(x: 1, primary: 66, secondary: 64),
    _LeadChartPoint(x: 2, primary: 32, secondary: 14),
    _LeadChartPoint(x: 3, primary: 100, secondary: 68),
    _LeadChartPoint(x: 4, primary: 46, secondary: 50),
    _LeadChartPoint(x: 5, primary: 28, secondary: 84),
    _LeadChartPoint(x: 6, primary: 90, secondary: 70),
    _LeadChartPoint(x: 7, primary: 75, secondary: 88),
    _LeadChartPoint(x: 8, primary: 60, secondary: 40),
    _LeadChartPoint(x: 9, primary: 60, secondary: 20),
  ];

  static const List<_GeoMapEntry> _geoMapEntries = <_GeoMapEntry>[
    _GeoMapEntry(
      mapName: 'United States of America',
      displayName: 'United States',
      value: 15700,
      bucket: 'primary',
    ),
    _GeoMapEntry(
      mapName: 'India',
      displayName: 'India',
      value: 4900,
      bucket: 'secondary',
    ),
    _GeoMapEntry(
      mapName: 'China',
      displayName: 'China',
      value: 2400,
      bucket: 'tertiary',
    ),
    _GeoMapEntry(
      mapName: 'Australia',
      displayName: 'Australia',
      value: 1800,
      bucket: 'tertiary',
    ),
    _GeoMapEntry(
      mapName: 'Indonesia',
      displayName: 'Indonesia',
      value: 1600,
      bucket: 'tertiary',
    ),
    _GeoMapEntry(
      mapName: 'Iran',
      displayName: 'Iran',
      value: 1300,
      bucket: 'secondary',
    ),
    _GeoMapEntry(
      mapName: 'Mexico',
      displayName: 'Mexico',
      value: 1200,
      bucket: 'tertiary',
    ),
    _GeoMapEntry(
      mapName: 'Nigeria',
      displayName: 'Nigeria',
      value: 1100,
      bucket: 'secondary',
    ),
    _GeoMapEntry(
      mapName: 'Ghana',
      displayName: 'Ghana',
      value: 800,
      bucket: 'primary',
    ),
  ];

  static const String _menuUserName = 'Lukas Muller';
  static const String _menuUserDesignation =
      'Inside Sales at tapect cards Pvt Ltd';
  static const String _menuUserPhotoAssetPath = 'assets/profile_photo.png';

  static const List<_MenuSectionData> _menuSections = <_MenuSectionData>[
    _MenuSectionData(
      title: 'Product',
      items: <_MenuItemData>[
        _MenuItemData(
          iconAssetPath: 'assets/icons/menu_activate_card.svg',
          label: 'Activate My Card',
        ),
        _MenuItemData(
          iconAssetPath: 'assets/icons/menu_lead_form.svg',
          label: 'Lead Capture Form',
        ),
        _MenuItemData(
          iconAssetPath: 'assets/icons/menu_teams.svg',
          label: 'For Teams & Business',
        ),
        _MenuItemData(
          iconAssetPath: 'assets/icons/menu_shop.svg',
          label: 'Shop',
        ),
      ],
    ),
    _MenuSectionData(
      title: 'Tutorials',
      items: <_MenuItemData>[
        _MenuItemData(
          iconAssetPath: 'assets/icons/menu_get_started.svg',
          label: 'Get Started with tapect',
        ),
        _MenuItemData(
          iconAssetPath: 'assets/icons/menu_faq.svg',
          label: "FAQ's",
        ),
        _MenuItemData(
          iconAssetPath: 'assets/icons/menu_help_center.svg',
          label: 'Help Center',
        ),
      ],
    ),
    _MenuSectionData(
      title: 'Others',
      items: <_MenuItemData>[
        _MenuItemData(
          iconAssetPath: 'assets/icons/menu_updates.svg',
          label: 'Check for Updates',
        ),
        _MenuItemData(
          iconAssetPath: 'assets/icons/menu_logout.svg',
          label: 'Log Out',
          isDestructive: true,
        ),
      ],
    ),
  ];

  late final MapShapeSource _geoMapShapeSource = MapShapeSource.asset(
    'assets/world_maps.json',
    shapeDataField: 'name',
    dataCount: _geoMapEntries.length,
    primaryValueMapper: (int index) => _geoMapEntries[index].mapName,
    shapeColorValueMapper: (int index) => _geoMapEntries[index].bucket,
    shapeColorMappers: _geoColorMappers,
  );

  late final MapZoomPanBehavior _geoMapZoomPanBehavior = MapZoomPanBehavior(
    enablePanning: false,
    enablePinching: false,
    enableDoubleTapZooming: false,
    zoomLevel: 1.24,
    focalLatLng: const MapLatLng(18, 18),
  );

  bool get _allCountriesSelected =>
      _countryEntries.isNotEmpty &&
      _countryEntries.every((_CountryEntry entry) => entry.selected);

  void _toggleCountrySelection(int index, bool? selected) {
    setState(() {
      _countryEntries[index].selected = selected ?? false;
    });
  }

  void _toggleSelectAllCountries(bool? selected) {
    final bool shouldSelectAll = selected ?? false;
    setState(() {
      for (final _CountryEntry entry in _countryEntries) {
        entry.selected = shouldSelectAll;
      }
    });
  }

  void _toggleCountrySortOrder() {
    setState(() {
      _isCountrySortAscending = !_isCountrySortAscending;
      _countryEntries.sort((_CountryEntry a, _CountryEntry b) {
        final String first = a.countryName.toLowerCase();
        final String second = b.countryName.toLowerCase();
        if (_isCountrySortAscending) {
          return first.compareTo(second);
        }
        return second.compareTo(first);
      });
    });
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _selectedBottomIndex = index;
    });
  }

  String _tabTitle() {
    switch (_selectedBottomIndex) {
      case 0:
        return 'Cards';
      case 1:
        return 'Scan';
      case 2:
        return 'Analytics';
      case 3:
        return 'Contact';
      case 4:
        return 'Menu';
      default:
        return 'Analytics';
    }
  }

  Widget _buildSelectedTabBody() {
    switch (_selectedBottomIndex) {
      case 0:
        return _buildSimplePlaceholderTab(
          icon: Icons.wallet_outlined,
          title: 'Cards',
          message: 'Cards section is coming soon.',
        );
      case 1:
        return _buildSimplePlaceholderTab(
          icon: Icons.qr_code_scanner_rounded,
          title: 'Scan',
          message: 'Scan section is coming soon.',
        );
      case 2:
        return _buildAnalyticsBody();
      case 3:
        return _buildSimplePlaceholderTab(
          icon: Icons.perm_contact_calendar_outlined,
          title: 'Contact',
          message: 'Contact section is coming soon.',
        );
      case 4:
        return _buildMenuBody();
      default:
        return _buildAnalyticsBody();
    }
  }

  Widget _buildSimplePlaceholderTab({
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: Color(0xFFEAEFFB),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Color(0xFF5F24C7), size: 34),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF111A2F),
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF70839B),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 110),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _MenuProfileCard(
            userName: _menuUserName,
            userDesignation: _menuUserDesignation,
            photoAssetPath: _menuUserPhotoAssetPath,
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFD2D7E0)),
          const SizedBox(height: 14),
          ...List<Widget>.generate(
            _menuSections.length,
            (index) => Padding(
              padding: EdgeInsets.only(
                bottom: index == _menuSections.length - 1 ? 0 : 22,
              ),
              child: _MenuSectionCard(section: _menuSections[index]),
            ),
          ),
          const SizedBox(height: 24),
          const _MenuSocialRow(),
        ],
      ),
    );
  }

  Widget _buildAnalyticsBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 110),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: Color(0xFFECE8FA),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.touch_app_outlined,
                  color: Color(0xFF6A35D3),
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Overview',
                style: TextStyle(
                  color: Color(0xFF111A2F),
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildOverviewSummaryCard(),
          const SizedBox(height: 12),
          _buildEngagementCard(),
          const SizedBox(height: 12),
          _buildGeoDataCard(),
          const SizedBox(height: 12),
          _buildCountryTableCard(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF2F4FA),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          _tabTitle(),
          style: const TextStyle(
            color: Color(0xFF111A2F),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        automaticallyImplyLeading: false,
        leading: _selectedBottomIndex == 2
            ? IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.settings_outlined,
                  color: Color(0xFF111A2F),
                ),
              )
            : null,
        actions: _selectedBottomIndex == 2
            ? [
                IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset(
                    'assets/icons/menu_shop.svg',
                    width: 22,
                    height: 22,
                    colorFilter: const ColorFilter.mode(
                      Color(0xFF111A2F),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ]
            : null,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: Color(0xFFDDE2EC)),
        ),
      ),
      body: _buildSelectedTabBody(),
      bottomNavigationBar: _AnalyticsBottomNavigation(
        selectedIndex: _selectedBottomIndex,
        onTap: _onBottomNavTap,
      ),
    );
  }

  Widget _buildOverviewSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: _overviewMetrics
            .map(
              (metric) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: _OverviewMetricTile(metric: metric),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildEngagementCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildEngagementSectionHeader(
            iconAssetPath: 'assets/icons/tap.svg',
            title: 'Taps',
          ),
          const SizedBox(height: 8),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '20',
                style: TextStyle(
                  color: Color(0xFF0F1A2F),
                  fontSize: 44,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
              SizedBox(width: 8),
              Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'Card Taps',
                  style: TextStyle(
                    color: Color(0xFF71839B),
                    fontSize: 21,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          _buildTapChart(),
          const Divider(height: 24, color: Color(0xFFDCE2EE)),
          _buildEngagementSectionHeader(
            iconAssetPath: 'assets/icons/Lead.svg',
            title: 'Leads',
          ),
          const SizedBox(height: 8),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '100',
                style: TextStyle(
                  color: Color(0xFF0F1A2F),
                  fontSize: 44,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
              SizedBox(width: 8),
              Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'Leads Generate',
                  style: TextStyle(
                    color: Color(0xFF71839B),
                    fontSize: 21,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          _buildLeadsChart(),
          const Divider(height: 24, color: Color(0xFFDCE2EE)),
          _buildEngagementSectionHeader(
            iconAssetPath: 'assets/icons/link.svg',
            title: 'Links Clicks',
          ),
          const SizedBox(height: 8),
          ..._linkItems.map(
            (item) => Padding(
              padding: const EdgeInsets.only(top: 8),
              child: _LinkClickTile(item: item),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEngagementSectionHeader({
    required String iconAssetPath,
    required String title,
  }) {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: Color(0xFFF0ECFA),
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: SvgPicture.asset(
              iconAssetPath,
              width: 16,
              height: 16,
              colorFilter: const ColorFilter.mode(
                Color(0xFF6A35D3),
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF111A2F),
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildTapChart() {
    return SizedBox(
      height: 220,
      child: SfCartesianChart(
        plotAreaBorderWidth: 0,
        margin: const EdgeInsets.fromLTRB(0, 8, 0, 0),
        primaryXAxis: CategoryAxis(
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          majorGridLines: const MajorGridLines(width: 0),
          labelStyle: const TextStyle(
            color: Color(0xFF6F7E96),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        primaryYAxis: NumericAxis(
          minimum: 0,
          maximum: 100,
          interval: 20,
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          majorGridLines: const MajorGridLines(
            width: 1,
            color: Color(0xFFD6CFED),
          ),
          labelStyle: const TextStyle(color: Color(0xFF7A8698), fontSize: 12),
        ),
        series: <CartesianSeries<_TapChartPoint, String>>[
          StackedColumnSeries<_TapChartPoint, String>(
            dataSource: _tapChartData,
            xValueMapper: (_TapChartPoint data, _) => data.month,
            yValueMapper: (_TapChartPoint data, _) => data.primary,
            color: const Color(0xFF5A26BE),
            width: 0.56,
            spacing: 0.2,
          ),
          StackedColumnSeries<_TapChartPoint, String>(
            dataSource: _tapChartData,
            xValueMapper: (_TapChartPoint data, _) => data.month,
            yValueMapper: (_TapChartPoint data, _) => data.secondary,
            color: const Color(0xFF9D79EB),
            width: 0.56,
            spacing: 0.2,
          ),
          StackedColumnSeries<_TapChartPoint, String>(
            dataSource: _tapChartData,
            xValueMapper: (_TapChartPoint data, _) => data.month,
            yValueMapper: (_TapChartPoint data, _) => data.tertiary,
            color: const Color(0xFFD7C8F8),
            width: 0.56,
            spacing: 0.2,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          ),
        ],
      ),
    );
  }

  Widget _buildLeadsChart() {
    return SizedBox(
      height: 220,
      child: SfCartesianChart(
        plotAreaBorderWidth: 0,
        margin: const EdgeInsets.fromLTRB(0, 8, 0, 0),
        primaryXAxis: NumericAxis(
          minimum: 0,
          maximum: 9,
          interval: 1,
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          majorGridLines: const MajorGridLines(width: 0),
          labelStyle: const TextStyle(
            color: Color(0xFF6F7E96),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          axisLabelFormatter: (AxisLabelRenderDetails details) {
            const Map<int, String> monthLabels = <int, String>{
              1: 'Jan',
              2: 'Feb',
              3: 'Mar',
              4: 'Apr',
              5: 'May',
              6: 'Jun',
              7: 'Jul',
              8: 'Aug',
            };
            final int tick = details.value.round();
            return ChartAxisLabel(monthLabels[tick] ?? '', details.textStyle);
          },
        ),
        primaryYAxis: NumericAxis(
          minimum: 0,
          maximum: 105,
          interval: 20,
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          majorGridLines: const MajorGridLines(
            width: 1,
            color: Color(0xFFD6CFED),
          ),
          labelStyle: const TextStyle(color: Color(0xFF7A8698), fontSize: 12),
        ),
        series: <CartesianSeries<_LeadChartPoint, num>>[
          SplineAreaSeries<_LeadChartPoint, num>(
            dataSource: _leadChartData,
            xValueMapper: (_LeadChartPoint data, _) => data.x,
            yValueMapper: (_LeadChartPoint data, _) => data.primary,
            splineType: SplineType.monotonic,
            borderColor: Colors.transparent,
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x33764AE1), Color(0x0F764AE1)],
            ),
          ),
          SplineSeries<_LeadChartPoint, num>(
            dataSource: _leadChartData,
            xValueMapper: (_LeadChartPoint data, _) => data.x,
            yValueMapper: (_LeadChartPoint data, _) => data.secondary,
            splineType: SplineType.monotonic,
            color: const Color(0xFFCEBFF3),
            width: 4,
          ),
          SplineSeries<_LeadChartPoint, num>(
            dataSource: _leadChartData,
            xValueMapper: (_LeadChartPoint data, _) => data.x,
            yValueMapper: (_LeadChartPoint data, _) => data.primary,
            splineType: SplineType.monotonic,
            color: const Color(0xFF6330D8),
            width: 4,
          ),
        ],
      ),
    );
  }

  Widget _buildGeoDataCard() {
    return _AnalyticsCard(
      headerIcon: Icons.public_rounded,
      title: 'Geo Data',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Container(
            height: 216,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF6F8FC),
              borderRadius: BorderRadius.circular(12),
            ),
            child: RepaintBoundary(child: _buildGeoShapeMap()),
          ),
          const SizedBox(height: 16),
          const Text(
            'Top Retail Sales Locations',
            style: TextStyle(
              color: Color(0xFF111A2F),
              fontSize: 22,
              fontWeight: FontWeight.w700,
              height: 1.08,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              Text(
                '19,870',
                style: TextStyle(
                  color: Color(0xFF111A2F),
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
              SizedBox(width: 8),
              Text('🇺🇸', style: TextStyle(fontSize: 30, height: 1)),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Our most customers in',
            style: TextStyle(
              color: Color(0xFF7B879A),
              fontSize: 17,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          const _LegendRow(
            name: 'USA',
            value: '15.7k',
            color: Color(0xFF2463E2),
          ),
          const SizedBox(height: 6),
          const _LegendRow(
            name: 'India',
            value: '4.9k',
            color: Color(0xFFF28F35),
          ),
          const SizedBox(height: 6),
          const _LegendRow(
            name: 'China',
            value: '2.4k',
            color: Color(0xFFF2C348),
          ),
        ],
      ),
    );
  }

  Widget _buildCountryTableCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Container(
        margin: const EdgeInsets.all(0),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFF),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFDCE2EE)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              decoration: const BoxDecoration(
                color: Color(0xFFF0F4FD),
                borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 34,
                    child: Checkbox(
                      value: _allCountriesSelected,
                      onChanged: _toggleSelectAllCountries,
                      visualDensity: const VisualDensity(
                        horizontal: -4,
                        vertical: -4,
                      ),
                      side: const BorderSide(color: Color(0xFFD0D8E6)),
                      checkColor: Colors.white,
                      activeColor: const Color(0xFF6A35D3),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: InkWell(
                      onTap: _toggleCountrySortOrder,
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          children: [
                            const Text(
                              'Country',
                              style: TextStyle(
                                color: Color(0xFF111A2F),
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.keyboard_arrow_up_rounded,
                                  size: 14,
                                  color: _isCountrySortAscending
                                      ? const Color(0xFF111A2F)
                                      : const Color(0xFF9AA8BD),
                                ),
                                Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 14,
                                  color: _isCountrySortAscending
                                      ? const Color(0xFF9AA8BD)
                                      : const Color(0xFF111A2F),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Expanded(
                    flex: 2,
                    child: Text(
                      'Profile\nView',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF111A2F),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Expanded(
                    flex: 2,
                    child: Text(
                      'Leads',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF111A2F),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Expanded(
                    flex: 2,
                    child: Text(
                      'Contact\nSave',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF111A2F),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ...List<Widget>.generate(
              _countryEntries.length,
              (index) => _CountryDataRow(
                data: _countryEntries[index],
                showTopBorder: index != 0,
                onChanged: (selected) =>
                    _toggleCountrySelection(index, selected),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGeoShapeMap() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SfMaps(
        layers: <MapLayer>[
          MapShapeLayer(
            source: _geoMapShapeSource,
            zoomPanBehavior: _geoMapZoomPanBehavior,
            color: const Color(0xFFDDE2EE),
            strokeColor: const Color(0xFFF8FAFF),
            strokeWidth: 0.8,
            tooltipSettings: const MapTooltipSettings(
              color: Color(0xFF1A2031),
              strokeColor: Colors.transparent,
              strokeWidth: 0,
            ),
            shapeTooltipBuilder: (BuildContext context, int index) {
              final _GeoMapEntry item = _geoMapEntries[index];
              final String valueText = _formatGeoValue(item.value);
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.displayName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      valueText,
                      style: const TextStyle(
                        color: Color(0xFFDCE3F7),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  String _formatGeoValue(int value) {
    if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(1)}k';
    }
    return '$value';
  }
}

class _AnalyticsCard extends StatelessWidget {
  const _AnalyticsCard({
    required this.headerIcon,
    required this.title,
    required this.child,
  });

  final IconData headerIcon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: Color(0xFFF0ECFA),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  headerIcon,
                  color: const Color(0xFF6A35D3),
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF111A2F),
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.more_vert_rounded,
                color: Color(0xFF71839B),
                size: 22,
              ),
            ],
          ),
          child,
        ],
      ),
    );
  }
}

class _OverviewMetricTile extends StatelessWidget {
  const _OverviewMetricTile({required this.metric});

  final _OverviewMetric metric;

  @override
  Widget build(BuildContext context) {
    final Color trendColor = metric.isPositive
        ? const Color(0xFF10A759)
        : const Color(0xFFDC3D5D);

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                metric.title,
                style: const TextStyle(
                  color: Color(0xFF7788A1),
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    metric.value,
                    style: const TextStyle(
                      color: Color(0xFF111A2F),
                      fontSize: 44,
                      fontWeight: FontWeight.w700,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Icon(
                          metric.isPositive
                              ? Icons.trending_up_rounded
                              : Icons.trending_down_rounded,
                          color: trendColor,
                          size: 17,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          metric.trendText,
                          style: TextStyle(
                            color: trendColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            color: Color(0xFFF2F1FB),
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: SvgPicture.asset(
              metric.iconAssetPath,
              colorFilter: const ColorFilter.mode(
                Color(0xFF6A35D3),
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TapChartPoint {
  const _TapChartPoint({
    required this.month,
    required this.primary,
    required this.secondary,
    required this.tertiary,
  });

  final String month;
  final double primary;
  final double secondary;
  final double tertiary;
}

class _LeadChartPoint {
  const _LeadChartPoint({
    required this.x,
    required this.primary,
    required this.secondary,
  });

  final num x;
  final double primary;
  final double secondary;
}

class _GeoMapEntry {
  const _GeoMapEntry({
    required this.mapName,
    required this.displayName,
    required this.value,
    required this.bucket,
  });

  final String mapName;
  final String displayName;
  final int value;
  final String bucket;
}

class _LinkClickTile extends StatelessWidget {
  const _LinkClickTile({required this.item});

  final _LinkClickItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FD),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE0E5F1)),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: item.badgeColor,
              borderRadius: BorderRadius.circular(7),
            ),
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: SvgPicture.asset(
                item.badgeAssetPath,
                width: 18,
                height: 18,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              item.url,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF1E2740),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '${item.clicks}',
                  style: const TextStyle(
                    color: Color(0xFF111A2F),
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const TextSpan(
                  text: ' Clicks',
                  style: TextStyle(
                    color: Color(0xFF6D7D94),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.name,
    required this.value,
    required this.color,
  });

  final String name;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            name,
            style: const TextStyle(
              color: Color(0xFF1E2740),
              fontSize: 17,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF1E2740),
            fontSize: 17,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _CountryDataRow extends StatelessWidget {
  const _CountryDataRow({
    required this.data,
    required this.showTopBorder,
    required this.onChanged,
  });

  final _CountryEntry data;
  final bool showTopBorder;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        border: showTopBorder
            ? const Border(top: BorderSide(color: Color(0xFFE0E6F1)))
            : null,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 34,
            child: Checkbox(
              value: data.selected,
              onChanged: onChanged,
              visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
              side: const BorderSide(color: Color(0xFFD0D8E6)),
              checkColor: Colors.white,
              activeColor: const Color(0xFF6A35D3),
            ),
          ),
          Expanded(
            flex: 4,
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFEFF3FD),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _countryFlag(data.countryCode),
                    style: const TextStyle(fontSize: 16, height: 1),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  data.countryName,
                  style: const TextStyle(
                    color: Color(0xFF1E2740),
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '${data.profileView}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF7386A4),
                fontSize: 25,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '${data.leads}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF7386A4),
                fontSize: 25,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '${data.contactSave}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF7386A4),
                fontSize: 25,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _countryFlag(String code) {
    switch (code) {
      case 'Ind':
        return '🇮🇳';
      case 'USA':
        return '🇺🇸';
      case 'AUS':
        return '🇦🇺';
      case 'UK':
        return '🇬🇧';
      default:
        return '🌐';
    }
  }
}

class _AnalyticsBottomNavigation extends StatelessWidget {
  const _AnalyticsBottomNavigation({
    required this.selectedIndex,
    required this.onTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final List<_BottomNavItemData> sideItems = <_BottomNavItemData>[
      const _BottomNavItemData(
        index: 0,
        iconAssetPath: 'assets/icons/Cards.svg',
        label: 'Cards',
      ),
      const _BottomNavItemData(
        index: 1,
        iconAssetPath: 'assets/icons/Scan.svg',
        label: 'Scan',
      ),
      const _BottomNavItemData(
        index: 3,
        iconAssetPath: 'assets/icons/contact-book.svg',
        label: 'Contact',
      ),
      const _BottomNavItemData(
        index: 4,
        iconAssetPath: 'assets/icons/tabler_menu-deep.svg',
        label: 'Menu',
      ),
    ];

    return SizedBox(
      height: 98,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 76,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x22000000),
                    blurRadius: 8,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: _BottomNavItem(
                      data: sideItems[0],
                      selectedIndex: selectedIndex,
                      onTap: onTap,
                    ),
                  ),
                  Expanded(
                    child: _BottomNavItem(
                      data: sideItems[1],
                      selectedIndex: selectedIndex,
                      onTap: onTap,
                    ),
                  ),
                  const SizedBox(width: 70),
                  Expanded(
                    child: _BottomNavItem(
                      data: sideItems[2],
                      selectedIndex: selectedIndex,
                      onTap: onTap,
                    ),
                  ),
                  Expanded(
                    child: _BottomNavItem(
                      data: sideItems[3],
                      selectedIndex: selectedIndex,
                      onTap: onTap,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            child: GestureDetector(
              onTap: () => onTap(2),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF7B46E2), Color(0xFF5F24C7)],
                      ),
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x336A35D3),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.bar_chart_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Analytics',
                    style: TextStyle(
                      color: selectedIndex == 2
                          ? const Color(0xFF6A35D3)
                          : const Color(0xFF7E8898),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.data,
    required this.selectedIndex,
    required this.onTap,
  });

  final _BottomNavItemData data;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final bool isSelected = selectedIndex == data.index;
    final Color iconColor = isSelected
        ? const Color(0xFF6A35D3)
        : const Color(0xFF7E8898);

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () => onTap(data.index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            data.iconAssetPath,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
          const SizedBox(height: 4),
          Text(
            data.label,
            style: TextStyle(
              color: iconColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuProfileCard extends StatelessWidget {
  const _MenuProfileCard({
    required this.userName,
    required this.userDesignation,
    required this.photoAssetPath,
  });

  final String userName;
  final String userDesignation;
  final String photoAssetPath;

  @override
  Widget build(BuildContext context) {
    final bool isSvgPhoto = photoAssetPath.toLowerCase().endsWith('.svg');
    final Widget photoWidget = isSvgPhoto
        ? SvgPicture.asset(
            photoAssetPath,
            fit: BoxFit.cover,
            placeholderBuilder: (BuildContext context) {
              return const ColoredBox(color: Color(0xFFF2F4FA));
            },
          )
        : Image.asset(
            photoAssetPath,
            fit: BoxFit.cover,
            errorBuilder: (BuildContext context, Object error, StackTrace? _) {
              return const ColoredBox(color: Color(0xFFF2F4FA));
            },
          );

    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 2),
      child: Center(
        child: Column(
          children: [
            Container(
              width: 126,
              height: 126,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFD5DAE3), width: 3),
              ),
              child: ClipOval(child: photoWidget),
            ),
            const SizedBox(height: 16),
            Text(
              userName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF111A2F),
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              userDesignation,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF75859D),
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuSectionCard extends StatelessWidget {
  const _MenuSectionCard({required this.section});

  final _MenuSectionData section;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          section.title,
          style: const TextStyle(
            color: Color(0xFF101B31),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        ...List<Widget>.generate(section.items.length, (index) {
          final _MenuItemData item = section.items[index];
          return _MenuRowItem(item: item, showBottomBorder: true);
        }),
      ],
    );
  }
}

class _MenuRowItem extends StatelessWidget {
  const _MenuRowItem({required this.item, required this.showBottomBorder});

  final _MenuItemData item;
  final bool showBottomBorder;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: showBottomBorder
              ? const Border(bottom: BorderSide(color: Color(0xFFD2D7E0)))
              : null,
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              item.iconAssetPath,
              width: 32,
              height: 32,
              colorFilter: const ColorFilter.mode(
                Color(0xFF6A35D3),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                item.label,
                style: const TextStyle(
                  color: Color(0xFF101B31),
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFF101B31),
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuSocialRow extends StatelessWidget {
  const _MenuSocialRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        _SocialCircleButton(
          svgAssetPath: 'assets/icons/facebook.svg',
          iconColor: Color(0xFF7A8CA5),
        ),
        SizedBox(width: 16),
        _SocialCircleButton(
          svgAssetPath: 'assets/icons/instagram.svg',
          iconColor: Color(0xFF7A8CA5),
        ),
        SizedBox(width: 16),
        _SocialCircleButton(
          svgAssetPath: 'assets/icons/linkedin.svg',
          iconColor: Color(0xFF7A8CA5),
        ),
      ],
    );
  }
}

class _SocialCircleButton extends StatelessWidget {
  const _SocialCircleButton({
    this.icon,
    this.label,
    this.svgAssetPath,
    required this.iconColor,
  }) : assert(icon != null || label != null || svgAssetPath != null);

  final IconData? icon;
  final String? label;
  final String? svgAssetPath;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF7F90A9), width: 2),
      ),
      alignment: Alignment.center,
      child: svgAssetPath != null
          ? Padding(
              padding: const EdgeInsets.all(11),
              child: SvgPicture.asset(
                svgAssetPath!,
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              ),
            )
          : icon != null
          ? Icon(icon, color: iconColor, size: 22)
          : Text(
              label!,
              style: TextStyle(
                color: iconColor,
                fontSize: 24,
                fontWeight: FontWeight.w700,
                height: 1,
              ),
            ),
    );
  }
}

class _OverviewMetric {
  const _OverviewMetric({
    required this.title,
    required this.value,
    required this.trendText,
    required this.isPositive,
    required this.iconAssetPath,
  });

  final String title;
  final String value;
  final String trendText;
  final bool isPositive;
  final String iconAssetPath;
}

class _LinkClickItem {
  const _LinkClickItem({
    required this.platform,
    required this.url,
    required this.clicks,
    required this.badgeAssetPath,
    required this.badgeColor,
  });

  final String platform;
  final String url;
  final int clicks;
  final String badgeAssetPath;
  final Color badgeColor;
}

class _CountryEntry {
  _CountryEntry({
    required this.countryCode,
    required this.countryName,
    required this.profileView,
    required this.leads,
    required this.contactSave,
    required this.selected,
  });

  final String countryCode;
  final String countryName;
  final int profileView;
  final int leads;
  final int contactSave;
  bool selected;
}

class _BottomNavItemData {
  const _BottomNavItemData({
    required this.index,
    required this.iconAssetPath,
    required this.label,
  });

  final int index;
  final String iconAssetPath;
  final String label;
}

class _MenuSectionData {
  const _MenuSectionData({required this.title, required this.items});

  final String title;
  final List<_MenuItemData> items;
}

class _MenuItemData {
  const _MenuItemData({
    required this.iconAssetPath,
    required this.label,
    this.isDestructive = false,
  });

  final String iconAssetPath;
  final String label;
  final bool isDestructive;
}
