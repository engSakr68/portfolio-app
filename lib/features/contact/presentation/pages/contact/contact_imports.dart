import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio/core/bloc/device_cubit/device_cubit.dart';
import 'package:portfolio/core/constants/app_config.dart';
import 'package:portfolio/core/constants/app_constants.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/helpers/open_link.dart';
import 'package:portfolio/core/helpers/shared_pref_service.dart';
import 'package:portfolio/core/theme/colors/app_colors.dart';
import 'package:portfolio/core/widgets/brand_icon.dart';
import 'package:portfolio/core/widgets/page_list.dart';
import 'package:portfolio/features/portfolio/data/models/portfolio_model/portfolio_model.dart';

import 'widgets/contact_widgets_imports.dart';

part 'contact.dart';
part 'contact_controller.dart';
