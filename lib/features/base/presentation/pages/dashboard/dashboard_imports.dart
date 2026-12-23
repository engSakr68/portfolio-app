import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio/core/requester/consumer/requester_consumer.dart';
import 'package:portfolio/core/widgets/failure_view_widget.dart';
import 'package:portfolio/features/about/presentation/pages/about/about_imports.dart';
import 'package:portfolio/features/app_update/presentation/widgets/update_notice.dart';
import 'package:portfolio/features/apps/presentation/pages/apps/apps_imports.dart';
import 'package:portfolio/features/contact/presentation/pages/contact/contact_imports.dart';
import 'package:portfolio/features/experience/presentation/pages/experience/experience_imports.dart';
import 'package:portfolio/features/portfolio/data/models/portfolio_model/portfolio_model.dart';
import 'package:portfolio/features/portfolio/domain/requesters/portfolio_requester.dart';

import 'widgets/dashboard_widgets_imports.dart';

part 'dashboard.dart';
part 'dashboard_controller.dart';
