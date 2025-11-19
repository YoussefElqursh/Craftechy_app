import 'package:craftechy_app/core/routing/routes.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

final List<Map<String, dynamic>> homeData = [
  {
    'title':'Website Response',
    'icon': FontAwesomeIcons.reply,
    'route': Routes.websiteResponseRoute,
  },
  {
    'title': 'Add Job',
    'icon': FontAwesomeIcons.briefcase,
    'route': Routes.jobRoute,
  },
  {
    'title': 'Add Project',
    'icon': FontAwesomeIcons.diagramProject,
    'route': Routes.projectRoute,
  },
];