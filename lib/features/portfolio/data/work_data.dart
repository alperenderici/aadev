import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:aad/core/constants/asset_paths.dart';

/// Where a project can be seen
class WorkLink {
  final String label;
  final String url;
  final IconData icon;

  const WorkLink(this.label, this.url, this.icon);

  const WorkLink.appStore(String url)
    : this('App Store', url, FontAwesomeIcons.apple);

  const WorkLink.googlePlay(String url)
    : this('Google Play', url, FontAwesomeIcons.googlePlay);

  const WorkLink.website(String url)
    : this('Web', url, FontAwesomeIcons.arrowUpRightFromSquare);
}

/// A shipped product or a client app
class Work {
  final String id;
  final String name;
  final String image;
  final String descriptionKey;
  final List<WorkLink> links;

  /// Only the large frames carry a category and a handwritten note
  final String categoryKey;
  final String noteKey;

  const Work({
    required this.id,
    required this.name,
    required this.image,
    required this.descriptionKey,
    required this.links,
    this.categoryKey = '',
    this.noteKey = '',
  });
}

const String _play = 'https://play.google.com/store/apps/details?id=';

/// Products I built and published
const List<Work> kProducts = [
  Work(
    id: 'mixory',
    name: 'Mixory',
    image: AssetPaths.productMixory,
    categoryKey: 'product_mixory_category',
    descriptionKey: 'product_mixory_desc',
    noteKey: 'sheet_note_mixory',
    links: [
      WorkLink.appStore(
        'https://apps.apple.com/us/app/mixory-pro-audio-mixer/id6810612907',
      ),
      WorkLink.website('https://mixory-app.web.app/'),
    ],
  ),
  Work(
    id: 'analog_buddy',
    name: 'Analog Buddy',
    image: AssetPaths.productAnalogBuddy,
    categoryKey: 'product_analog_category',
    descriptionKey: 'product_analog_desc',
    noteKey: 'sheet_note_analog',
    links: [
      WorkLink.appStore('https://apps.apple.com/app/id6760268456'),
      WorkLink.googlePlay('${_play}com.alperenderici.analogBuddy'),
      WorkLink.website('https://analogbuddy.com/'),
    ],
  ),
  Work(
    id: 'rembetika',
    name: 'Rembetika',
    image: AssetPaths.productRembetika,
    categoryKey: 'product_rembetika_category',
    descriptionKey: 'product_rembetika_desc',
    noteKey: 'sheet_note_rembetika',
    links: [
      WorkLink.appStore('https://apps.apple.com/us/app/rembetika/id6762800032'),
      WorkLink.googlePlay('${_play}com.alperenderici.rembetika'),
      WorkLink.website('https://rembetikaapp.com/'),
    ],
  ),
  Work(
    id: 'json_studio',
    name: 'json_studio',
    image: AssetPaths.productJsonStudio,
    categoryKey: 'product_json_category',
    descriptionKey: 'product_json_desc',
    noteKey: 'sheet_note_json',
    links: [
      WorkLink(
        'pub.dev',
        'https://pub.dev/packages/json_studio',
        FontAwesomeIcons.cube,
      ),
      WorkLink(
        'GitHub',
        'https://github.com/alperenderici/json_studio',
        FontAwesomeIcons.github,
      ),
    ],
  ),
];

/// The CarPlay video app, shown as a banner of its own
const Work kParkflick = Work(
  id: 'parkflick',
  name: 'Parkflick',
  image: AssetPaths.parkflickIcon,
  descriptionKey: 'exp_parkflick_desc',
  links: [
    WorkLink.appStore(
      'https://apps.apple.com/tr/app/parkflick-car-player/id6838597987',
    ),
    WorkLink.website('https://parkflick-9030b.web.app/'),
  ],
);

/// Apps I worked on at Geo Sports Group
const List<Work> kClientApps = [
  Work(
    id: 'wellnow',
    name: 'WellNow',
    image: AssetPaths.geoWellNow,
    descriptionKey: 'geo_wellnow_desc',
    links: [
      WorkLink.appStore('https://apps.apple.com/us/app/wellnow/id6755144384'),
      WorkLink.googlePlay('${_play}app.geo.wellnow'),
      WorkLink.website('https://www.wellnowapp.com'),
    ],
  ),
  Work(
    id: 'party_wizard',
    name: 'Party Wizard',
    image: AssetPaths.geoPartyWizard,
    descriptionKey: 'geo_party_desc',
    links: [
      WorkLink.appStore(
        'https://apps.apple.com/us/app/party-wizard/id6761276992',
      ),
      WorkLink.googlePlay('${_play}com.app.partyPlanner'),
      WorkLink.website('https://partywizard.app/'),
    ],
  ),
  Work(
    id: 'pink_point',
    name: 'Pink Point Studio',
    image: AssetPaths.geoPinkPoint,
    descriptionKey: 'geo_pink_desc',
    links: [
      WorkLink.appStore(
        'https://apps.apple.com/us/app/pink-point-studio/id6794421701',
      ),
      WorkLink.googlePlay(
        '${_play}com.geosportsgroup.pinkpoint.pink_point_studio',
      ),
      WorkLink.website('https://www.pinkpointstudio.com/'),
    ],
  ),
  Work(
    id: 'wou',
    name: 'WOU',
    image: AssetPaths.geoWou,
    descriptionKey: 'geo_wou_desc',
    links: [
      WorkLink.appStore('https://apps.apple.com/tr/app/wou/id6818295409'),
      WorkLink.googlePlay('${_play}com.wougym.app'),
      WorkLink.website('https://wougym.com/'),
    ],
  ),
];
