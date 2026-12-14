prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>24171164636880800362
,p_default_application_id=>58143
,p_default_id_offset=>0
,p_default_owner=>'WKSP_DROPEDEV'
);
end;
/
 
prompt APPLICATION 58143 - Enterprise ERP
--
-- Application Export:
--   Application:     58143
--   Name:            Enterprise ERP
--   Date and Time:   19:25 Monday December 14, 2026
--   Exported By:     DEVELOPER
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     15
--       Items:                   38
--       Validations:              1
--       Processes:               15
--       Regions:                 29
--       Buttons:                 25
--       Dynamic Actions:          3
--     Shared Components:
--       Logic:
--         Build Options:          2
--       Navigation:
--         Lists:                  3
--         Breadcrumbs:            1
--           Entries:              7
--       Security:
--         Authentication:         2
--         Authorization:          3
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   9
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_DROPEDEV')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Enterprise ERP')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'ENTERPRISE-ERP')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'FCC6A7F75342CBE59CED2B4FB324A5F26066B4D6B30169F633921B6129FAEC14'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'pt-br'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(24195243595464140312)
,p_application_tab_set=>1
,p_logo_type=>'T'
,p_logo_text=>'Enterprise ERP'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'Enterprise ERP'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261214185907Z')
,p_created_by=>'DEVELOPER'
,p_last_updated_by=>'DEVELOPER'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461389153257
,p_version_scn=>'15871378432537'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(24189751842877085095)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(24189752940846085101)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189745361270085082)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189745661216085084)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189745903407085085)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189746254415085086)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189746501825085086)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189746868980085087)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189747493797085087)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189747764598085088)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189748475824085088)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189748879984085089)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189749487016085089)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189749706270085090)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189750005602085091)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(24189750328567085091)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(24189752940846085101)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:BEf9gFIbBlI21LZ3THEvIWc4E1tH_DxS28Yy3PrYIs8'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192355074837088770)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'About'
,p_static_id=>'about'
,p_list_item_icon=>'fa-question-circle-o'
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(24189756251762085108)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192356976777088773)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'About Page'
,p_static_id=>'about-page'
,p_list_item_link_target=>'f?p=&APP_ID.:10010:&APP_SESSION.::&DEBUG.:10010::'
,p_list_item_icon=>'fa-info-circle-o'
,p_parent_list_item_id=>wwv_flow_imp.id(24192355074837088770)
,p_required_patch=>wwv_flow_imp.id(24189756251762085108)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192357236994088774)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192356474971088772)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_parent_list_item_id=>wwv_flow_imp.id(24192355074837088770)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192357899065088775)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'---'
,p_static_id=>'list_item-2'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(24192357236994088774)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192355602002088772)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Page Help'
,p_static_id=>'page-help'
,p_list_item_link_target=>'f?p=&APP_ID.:10011:&APP_SESSION.::&DEBUG.::P10011_PAGE_ID:&APP_PAGE_ID.'
,p_list_item_icon=>'fa-question-circle-o'
,p_parent_list_item_id=>wwv_flow_imp.id(24192355074837088770)
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(24189756251762085108)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192358378123088776)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(24192357236994088774)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(24189751842877085095)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:2mmKyn3iBP3DI0kJdoUwFLzOs5bY9-U8ttWHI5l9oMQ'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24190044588300088156)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Auditoria'
,p_static_id=>'auditoria'
,p_list_item_link_target=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-shield'
,p_security_scheme=>wwv_flow_imp.id(911000000000201)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24189771971480085190)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Clientes'
,p_static_id=>'clientes'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-users'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24190067785994088387)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Faturas'
,p_static_id=>'faturas'
,p_list_item_link_target=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-text-o'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24189967056914087050)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>unistr('Funcion\00E1rios')
,p_static_id=>unistr('funcion\00E1rios')
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-id-card-o'
,p_security_scheme=>wwv_flow_imp.id(911000000000200)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24189770301452085183)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-dashboard'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24190029702181087949)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Movimentos de Estoque'
,p_static_id=>'movimentos-de-estoque'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-exchange'
,p_security_scheme=>wwv_flow_imp.id(911000000000200)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24189917525393086063)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Produtos'
,p_static_id=>'produtos'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-cubes'
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/page_navigation
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(24192348229813088756)
,p_name=>'Page Navigation'
,p_static_id=>'page-navigation'
,p_version_scn=>'SH256:2Uy33wvGTS2OynxQhdhrFzXgoYrASVSO1yfiC7wfitM'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192350764204088761)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Auditoria'
,p_static_id=>'auditoria'
,p_list_item_link_target=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192348744466088758)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Clientes'
,p_static_id=>'clientes'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192351206511088762)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Faturas'
,p_static_id=>'faturas'
,p_list_item_link_target=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192349774506088760)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>unistr('Funcion\00E1rios')
,p_static_id=>unistr('funcion\00E1rios')
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192350204983088761)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Movimentos de Estoque'
,p_static_id=>'movimentos-de-estoque'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(24192349217809088759)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Produtos'
,p_static_id=>'produtos'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800001000494441547801EC5D797415559AFFDDB764DF5E169210189145D6002A480CB4E282DAE738B64DC023E0A8333DC366CF4C7BBA1DA7EDCDB6D53F66464F7BCEB4';
wwv_flow_imp.g_varchar2_table(2) := '10A7A7473D02364BD076665AC556DC405A140262581216210B2621CB4B5E5EF296EAEFABF75E37625EF252556FA9971BEA56D5BB7597EFFB7DBFFAEE56555820FF24023A109004D2019ECC0A48024916E842401248177C32B32490E4802E04248174C127';
wwv_flow_imp.g_varchar2_table(3) := '334B02490EE84240338174D52A33270D0292404963CAF8282209141FDC93A65649A0A431657C1491048A0FEE4953AB2450D298323E8A4802C507F7A4A935F6048A00BA3BFEEED5ECE5EBB796DCB77AE7A47BD6D4CCB967FD2B952BD6D42C59B166FB5F8F';
wwv_flow_imp.g_varchar2_table(4) := '8E50B3847566DD1903C682318900BA982789338114B162F5F669ABD66DBF6FE5DA1DCF52D84F61202BC5DB6DF75B9B3D167FBD5F2807FD7EDF8742286F0A217E373A82F226EBCCBA33068C0563C2D850D8BF6AED8E5F31668C1DA08898B3E6A20A634AA0';
wwv_flow_imp.g_varchar2_table(5) := 'E5FFB8B5E89E753BEE20109EA0B06BE5DA9A0E6111758A229E2799D651B89A829D82DC064780B1B95A01D633668C1D63C858AE5A5BF3387BE7E5DFD99A3F78D6E8C4C690408AB00FD82A15050F932A8F50B899422E05B9E9438031BC5981F223F2CE0FA7';
wwv_flow_imp.g_varchar2_table(6) := 'D86D95B1F44A5127D0EAD5D576BA3BFE61E5BA9AA310CA2B74F79082FA1093B9C322B05081F2DACAB53BEB56AED9F11DC63E6C4A832E449540F7AEDD5AD66329DC4B4A3D0705571824B32C66580494A910F83561BF87BB0DC326D791206A045AB566EB0C';
wwv_flow_imp.g_varchar2_table(7) := '0FACFB4836EED7D0416E7140609EDD63DDBBE281ED33A355775408B46275CD224558F708A0CC38C165491A1198247CE2C315EB6AAED7987FC86C8613883D8FB0286F50ADDCB9A383DC1200815CA128FF1F0D4F64288156AF7E2D4311B66D04580605B925';
wwv_flow_imp.g_varchar2_table(8) := '160219C22B7ECB3632522C4309E4B4789EA521E40C23059465198880C0CC808D8C2BD33002AD5CBBE37E01E53EE3449325450301B611DBCAA8B20D21D0F207B7A693404F53909B391078CAA8A6CC1002A5B86CEC791CE6C04E4A4908E4F70ACFBD74D4BD';
wwv_flow_imp.g_varchar2_table(9) := '19402045D072DEF7744B12BD0264C9832120947FA2FE2ACDB40C7631F238DD045AB166E7AD24C8D4C8AB94291301015A529A1EB09D3E6974134808457A1F7D36885B6E236CA78B40F7DFFF3F69A4FD120A723327024B820320CDD2EB2290372DAB826AD6';
wwv_flow_imp.g_varchar2_table(10) := '5506E5975BFC10B0A4F689057AAAD7657C1F0413484FFD326F9C11D06B435D04A22EBC24509C09A0B77ABD36D441201ABC432CD2AB4022E71F1DB2E96B45341368F9FA6DC504700105B9991B81E27B1FA8D16C47CD04B2098BE64ACD8D77F249EF81BF44';
wwv_flow_imp.g_varchar2_table(11) := 'AB569A096451847C64432BEA09964F8F2D3513C8AFF82481128C085AC5D1634BCD0482DFC62BF05A6596F91208018BDF6ED32A8E6602D1F04F7A20ADA827583E3F147E615193549A090401E981C2416EB2783DCE403B8174B03611F1F57AFA30D0DF0377';
wwv_flow_imp.g_varchar2_table(12) := '5F175CBD17D0EB6C85B3AB590D7CCE717C8DD3783DEE445441BB4C3A9C8166022942F16A9738FE39154521C2F4A2C7F9253ADA4EA1BBB3093DDDE7E1EA6983DBD5817E77373C032E35F039C7F1354ED3DDD9888EF6D344B22F3130D00B5059F1D7283E12';
wwv_flow_imp.g_varchar2_table(13) := '6826507CC4D55F2B7B0F26412711A0A7BB05036E273232D271C59409B86AEE745CBB600E6EB86E3E6E5B52893B6F5F4CE17AF59CE3F8DA9594E68AC91390919E4A2473A2A7AB4525530F918FCBD62FA1B94A183504F2F906D4E688BD87C7E3C2984207E6';
wwv_flow_imp.g_varchar2_table(14) := 'CC9E8A5B6FAEC46D372F40F98C89B8FCB2528C2D2940BE231B991969B05A2D14ACEA39C7F1B58994A67CE644CA53A1E69D533E1585850E70995CB69308E5F30E988B053AA44D7A02F9FD5EB569EABA700EDCCF9938613CBE49DE6551E51C4CBEBC0C5999';
wwv_flow_imp.g_varchar2_table(15) := '699AE1E3BC932796E13A2AEB9B4BAE25028EA33A5CE8EA38A7366F7E9FA95BF98870496A027187B7F3C217E0E3B871C5B8E5A66B71E59C29484F4B89089C91244A4F4BA526F00A2CB97101CAC68E519BB7CE0EAE9BFA482329C86469939640A10EAFCD6A';
wwv_flow_imp.g_varchar2_table(16) := 'C5A2CA2BB1E0EA19BABC4DA476CDCECA40C5FC99A8AC980B9BC54ADEAF05AEDEF608B39B2F59D21148F1FBD411150FB9B3B23271D3E26B505CE488B9654A8BF371E3E2F9C8CCCCA0515D27F5BF9A68B0E68FB91CD1AE30A908E4A38E72170DB1B9AF535A';
wwv_flow_imp.g_varchar2_table(17) := '5244E4991713AF13CE48D959E924C37C141717C133D0A7F68D7C3E4FB8E4A68C4F1A02B1E7717636C34F069A316D120DC7CBC1CD57BCAD62B759B1B06216A64D9DA8CAE6EC224F445E32DE7219557F72108826F29C34A7C323AE5933A760FAD4CB68A5C5';
wwv_flow_imp.g_varchar2_table(18) := '2888F49723489A99D32660E68C2944222F58569A7DD45F700294901404E2D9642F2D2F94951563EAE4F10900EBE0224C9B321EE3CA4A68A8EFA6617EEBE0894C166B7A02B95D9DEA303D2F2F17F3AF9A9EF0F0CFBB6A1A7273B3D5613E77F4135EE06104';
wwv_flow_imp.g_varchar2_table(19) := '343581B843CA8B9CA9A9A9D4CF980DAB25F1D5B15A2C24EB1CB0CCAE9E76B5491BC646915C8E5B9AC4477C0868D800DC97B88AD6A7D252ED43A44CAC4BE9349179E51CFE9C8062FA3922D31288FB3C1E5A09CF77E4616C497EDC19D276A10B070FD763CF';
wwv_flow_imp.g_varchar2_table(20) := 'BEC3F8B4F638CE360EDDC7292B2D0437BB3C4BEEF5F6C75D7EAD02989640BD3D6DAACEB3674D568FF1DC359C6EC2BBEF7F8286935FA0B9A515A74E9FC31FF71FC60122D4507295CF98A45E0E7852F5D4743B531288EF5A1FDDB5A5345958909F1357D08F';
wwv_flow_imp.g_varchar2_table(21) := '9E388B83B547919D9D891F3DB40CAF6C7A10FFFEF8DFE0B2F1C5384984AA3FD51456BE314579282A2CA051591F0D04CCB966664A02B9FBBA55A3CC0ADEC1EA8F38ECEA8E9DC191CF4F1009F2F09FFF762F162DB89C3AC736CC9A5682A79F5881222248ED';
wwv_flow_imp.g_varchar2_table(22) := 'A1A350E85F38F1CA6705BC50BFBB2B5C92848E371D8178C699FB3F3C14CEC98EDF73FD9F1D3D85CF8F36A0A8308FC8B20A638AB2BE62E88C0C3B96DF59A9C6757685F72E8EDC2CE4E464D35287DB946B65A623D0C0808B8CA2A0AC740C1DE3B331798E1D';
wwv_flow_imp.g_varchar2_table(23) := '3B8510790A0BF41179ACAA8B422462DD62AB93DEDA4C47200F8DBC58E99292023EC43C7C56770A9190C7E5F260DBCE3DB05A2D602F3394A0BC72CFD707FAC37B2ABE9E88C16404E2BBB40F29A929C31A251A601F3AD28063C787F73CEE7E2F7EFCE44EB4';
wwv_flow_imp.g_varchar2_table(24) := 'B675A27C16CFF70C2D4DBE239BFA4E29D2030D0D93FEAB5EEF80DA4F1837B6587F61232CE1D0670D38517F66D8668BC9F3C82F6A5077F40CC68F2BC5A409A511D534B6648CAA9B8F748C28438224329507E2D576C6CDE1C8E143CCC28143F538D13032F2';
wwv_flow_imp.g_varchar2_table(25) := '94D1C2EE7C5AF78A54C8BCBC6C35694847F5870976E62250F021F5582E5B30794E9EFA6258CFD3E7F620E479983CFC08AD1022620AA4D1F2062796046214A214FCC107B152A90F1469153EBF1F9F1E3C8ED7DFDA8B1DAFBE8D5D6F7F0C9EFC8B24FF8143';
wwv_flow_imp.g_varchar2_table(26) := '27C0E429A1A592A79F588570A32D26CFBF3EBA5D6DB6CAA879AD98371342444E1E9625A4933F7893709C1982B93C903FF09A4C5A4A640BA75E9F0FBBDF3F805367CEC1E7F363FA15E3D1ED74AA937FFBF6D70D699F03B54C9EB328A1D1DE53BF5819963C';
wwv_flow_imp.g_varchar2_table(27) := 'AE3E0F7EF8F31D385E7F0EA5A5C5EA03F543161CE662C8ABFA833A86499638D141494C452025787786DC7D5087B0875A5A8BEAECECC24D8BE7E2E5FF5E8FA79FBC1B2FFDD7039831ED329C6B6CC6871F1D829F3CD4A505B0C73A793A449E15C877A45F9A';
wwv_flow_imp.g_varchar2_table(28) := '44FDCDE479E4B11D3846CB19A5D409AE983F438DD7B24B0D3E4D2009A405BD08F328C1747E2574168C18E430E0F1E0F49946CC9D3D093FF8EE121A26DBD454058E0C3CF9D32ACC9E35112DE7DBF0C14787C1CD9C7A91769F1C3CA67AAC80E789943C45A8';
wwv_flow_imp.g_varchar2_table(29) := '5C300B9611365B54DDD7B7E155FB7A9E38C698CA03592C56152AB77BF85787BBBA03B3BA4B6E2857F35CBC4B4DB1E2B147EE5449D4DADA8E0FF6D6C24BCD1D93874957AA365B9191A7A4B8080BE6CFBCB8784DE76EEA847346610D109DCFCD104C46A000';
wwv_flow_imp.g_varchar2_table(30) := 'B8FDFDC3BF1A13EA539C6F750E6A878B49D4D6D681DFBFB957F5584C9EFF787C08F2D00CF3238F059AADE2E242545C3313568B7E18DDFD819B2274930C2A740246EAD73C864A85C0754740207E43342D35155B6B3EC0D9C6C157BA2F26D1C0C000FE4C9E';
wwv_flow_imp.g_varchar2_table(31) := 'BC307D1E22CF0F1FDBAEF6798A8A0AB0B0A2DC10F23084FD7F2650E026E1383304731128E8DEDDFD913DC1376BD614B8DDFDF8979F6DC6B9E6EE41ED1122D1DFDF7F0B9E7A9C3C4F18F2B8DD5E307978B4C5CFF02C5C500E41FF60D05F1FC9C945856E12';
wwv_flow_imp.g_varchar2_table(32) := '3E374330158144B00FD4D93978B37429E0978D1B8371B49CD0D9D983877EB2094D2DE1495475FB1C38C29087E7791E7E749B3A5457C9C39EC76A2C741D1D019D2C9664F740975A2986BF6DB654AA4DA0A9F94B3A46B65D43CB093C33CC24FAFE8FC39328';
wwv_flow_imp.g_varchar2_table(33) := '5C6901F26C57C95350E008345B0693871F386B6E619D04AC36E3BF1C8228FE197B1B4551502E5A080BEC2969E8A7FE4207791544F02784002F2B682151883C27689290C9B3E8DAD9B01A4C1E56E1C205273C1E2FE9960E413A729C5982A908C4A0DA5332';
wwv_flow_imp.g_varchar2_table(34) := 'F9407338917F3245889193A8D73580876979E262F244EB5DFBE62F03BAA4A40674531534C9CE74044A49CD52A16D6A6E558F91EE84889C444C9E877EBA154C9E7C472ED8F3448B3C2C7F7313EB2210D28DE3CC122C66113424A7C56285CD9E86CEAE6E74';
wwv_flow_imp.g_varchar2_table(35) := '758FEC093E21042AE6CD50DF4FEFA42670B03E51883CA74E37D312462EBE513937AA5FF9E8241DBA9D3DAA4E666BBED826A623100B9D969ECB071CA93BA91E47B613B8E6EAE9282B2B0193E8A19FFC6588DFD3CBCDD6367C853CB6C0ECF7C8EA883CF591';
wwv_flow_imp.g_varchar2_table(36) := 'CF1BD4C469E939EAD16C3B5312885DBD954664CD2DADB8101CFE8E0478210475AC0324E2FCFFFCF00BA87EE103ACFFFE0B6838D984BCDC9C80E7893279DADABBA82FD7062B8DBC58A791E89028696348206355CEC80C3C545F7BF8B8A682850834679326';
wwv_flow_imp.g_varchar2_table(37) := 'FE155C2E375E796DAFFA0C73F198025CB7889AAD289387853E74E4041F909159A81ECDB8332D81EC29E9D46F48270FD44513841734633FB77C32167F631EF87BCF0B2BE65287790EEC369BE6F222CDD8D8DC868E8E6E75E8CEBA449A2FD1D29996400C64';
wwv_flow_imp.g_varchar2_table(38) := '4656C00BF1ABC591AC8F719EC102BF1ECDDF7B2E29CE1FECB2E1716E9AC73A507B4C2DD7CCDE87153035816CD40F4ACF70A0CFED0EFB70182B9948819F3DE207D9FA693D8F65E7FE4F22C93752594C4D2056363D339FE64F326944D585FD07027735C727';
wwv_flow_imp.g_varchar2_table(39) := '6AF8F8D33A92B59B64CE02CB9EA872462A97E909C48A666617D348261567CF35E358FD598E4AC870F4F817686C3CAFCA9A953D2621651CA9504941202104B2734BC12BD99FD1C8A6EEF89991E210F5F4EA973CEAEA5519595690CC51AF34061598814011';
wwv_flow_imp.g_varchar2_table(40) := 'C1C033D46C1826D1E7750DD8B7FF73F54D8C8832473191D7E7C3DE8F8FA85FF260D9B2F398E8D19D9C8CA23A5F2B3A6908C49A718734D7318E86F76938D7D88277DEFF843AD8814745F97AAC435F5F3FDE79F75334359D576562D9AC56733DAE311C6649';
wwv_flow_imp.g_varchar2_table(41) := '4520565658ACC8C91B8BD4B41C747539B1EB0F1FA1E17413F87F28E4EBB1085C57FDA946BCF9F63EF53DB4D4B46CB04C2C5B2CEA8F651D4947A000780299D945C8CC2A82879A109E27DAF5CE1FD17E61F0271203798CD9B75EE802D7557BE898FAA607CB';
wwv_flow_imp.g_varchar2_table(42) := '90A97698853115245829494AA000CAA9B44099EB180F5E67723A7BB1FBFDFDD437AA03372DE2D6F64B0000050A494441548114C6ED5DD45C71BFEB3D6A369D4E975A27D7CD3218574BE29594D40462B8AD563BB2728A914B7D237B4A06F58D9AF1FBB7F6';
wwv_flow_imp.g_varchar2_table(43) := 'E2BD3DB5E066A6A757FBFFC0DCD3DB87FA938D6A59AFEFDA4B65B780EBE0BAB84EAE9B6548E690F4040A19CF6A4B5587FAD9D43FB2DBD3C1EF827133F3C65B7BD40F2F1C3E721227CF34D3BA5A3BADAF39D14B0BAC3E9F9F46723EF59C57ED9B5ADAD534';
wwv_flow_imp.g_varchar2_table(44) := '9C963FD6F00611B1F6F031B52C264E4E5E995A879556D7314AFE929A4083D990C993955382BC8209E4994A90421D5C97AB1FC7EB4FE3C0C13AECDD578B77DEFB18AFEFDA8357FE77378577D5738EE36B9C86D3721ECEFB97B28AD591D660752673DCA823';
wwv_flow_imp.g_varchar2_table(45) := '50C8984208EAA764228B3AB88EC2CBD55112373B195985E0352A1E39B157E1909A96A3C6F1354EC39E86F3705E7E8E5908112A76D41D2D5A35167E8B4B6BDE44CC67B3A713A1B290969E0B5EA3E291134F4C72E0111DC7F135EE90DBEC6989A882769914';
wwv_flow_imp.g_varchar2_table(46) := 'F469CDAC99400A905404D20A6032E4D3634BCD0482C5AB99B5C9007A52E9A0C3969A09641156E9819284457A6CA999407EA14802250981F4D8523381845F246F139624C488540D3DB6D44C208FF0490F14A985123C9D1E5B6A2690C3DBD14EB8685F07A0';
wwv_flow_imp.g_varchar2_table(47) := 'CC724B0804DC415B6A124633819E7B6E0D7F676E9FA65A65A64442605FD0969A64D24CA0606DBB834779302F02BA6CA88B4016F875556E5ECC934772BD36D445209BBBE7238252F6830804936EEEA00D358BAF8B40CF3FFFB76E08BCAAB9F6A4CB683285';
wwv_flow_imp.g_varchar2_table(48) := 'C876AA0D7588AD8B405C2FAD43FF928F32980F01236CA79B409B36547D2404E468CC64FC619BB1EDF48AAD9B402C80A208E98518081305A36C6608819A4A1CDB09BB7314E466020414A0316833DDD21A42A0DD8FDEE08522BEAB5B1A59406C10509475AA';
wwv_flow_imp.g_varchar2_table(49) := 'CD0CA8CD1002B11C9BAB97D2684C3CC3E732243202E2992DD5CB5E334A42C308C40265F95B1FA2E3C714E436320462925A81D81DB49161F5194A205E53F1C37217147442FE251A02E7E1B5DECD363252304309C482BDBCF1DBA7FD42B991CE4F53905B62';
wwv_flow_imp.g_varchar2_table(50) := '2070C6A2885BB7FCFA5BE78D16C77002B1802F6F5C76C06615F3E8FC2D0A728B2F026F932DAE7EA97A696D34C4880A8158D0177FB5B4DDD3EEBB0D42D9C8BF65883D020AF014D9E016B645B46A8F1A8158E06DDBEEF26DDEB06C9D50C43AFA1DBF0FF550';
wwv_flow_imp.g_varchar2_table(51) := 'E5A36CEB130AEEDEB2B1EA076C8368EA1E55028504DF54BD74A30DBE898AA2FC8CE212F72386249CC9379ECC7D94B09EB2A9BAEAB7B1D025260462455EDC7857E396EA658F914BBD5C004B29EE0D0AE465692F37CD0850461F045EF30BDC4ED84ED8BCB1';
wwv_flow_imp.g_varchar2_table(52) := 'EAE78C35C5C7648B198142DAB04BDDB4B16A27297A9BC7EF7340C1F55094EF29102F00CA614AE7A520B7C111206C0823811785C0838A108BD3066C8ECD1BAAEE787943D5FF31B683678B5E6CCC0974B12ADB9EBBAB6B7375D57B9BAB973DB365E3D2FB37';
wwv_flow_imp.g_varchar2_table(53) := '6F5C369B8865EF19B0E5782CBE52BBDF3299869F732D16EB424511B7501378C7E808E216D69975670C180BC684B15131DA5075DFA60D55BFDCB261E9BBBFF9CDB79C88E35F5C09144EEFDF1128DB9EBDABE585E7BEDDF0120D3F5F7AF6CE3D5BAA97EEDA';
wwv_flow_imp.g_varchar2_table(54) := '4253F0A3232CDDC53ABF44BA33068C0563120EAF78C6272481E20988AC7B640848028D0C2F99FA120424812E0144FE1C1902924023C32B79521BA489249041408ED662248146ABE50DD25B12C82020476B319240A3D5F206E92D09641090A3B51849A0D1';
wwv_flow_imp.g_varchar2_table(55) := '6A7983F496043208C8D153CC57359504FA2A1EF2D7081190041A216032F95711F813000000FFFF9855BD7400000006494441540300743F2EA8AE02DCFE0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24189754493208085106)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700001000494441547801EC5D59701CC779FE670F008B6B7110240E022000922025DEF76151B7452991548E2B554E52A9C4B62A25277E72DE1CBF24A954A52A95A4ECC4';
wwv_flow_imp.g_varchar2_table(2) := '2A5B8E9272E52597E25249B22889E2251EE60191144582040FF0004F10371658EC81757F333B079600B18B9D5DCCF193E8999EEE9EEEBFBFBFBFBE7BD6F3876FBE9B60C318B8B50C7888FF31022E468009E062E573D68998005C0A5C8D0013C0D5EAE7CC';
wwv_flow_imp.g_varchar2_table(3) := 'BB9800AC7C4680BB405C065C8E00B7002E2F006ECF3E13C0ED25C0E5F96702B8BC00B83DFB4C00379600CEB38600134083822D6E448009E046AD739E350498001A146C7123024C00376A9DF3AC21C004D0A0608B1B1048CD23132015117E7615024C0057';
wwv_flow_imp.g_varchar2_table(4) := 'A99B339B8A00132015117E7615024C0057A99B339B8A00132015117E7615022E2280ABF4CA994D130126409A4071306722C00470A65E39576922C0044813280EE64C049800CED42BE72A4D049800690265EB602CFC8C0830016684863DDC800013C00D5A';
wwv_flow_imp.g_varchar2_table(5) := 'E63CCE880013604668D8C30D083001DCA065CEE38C0830016684863D9C80C06C796002CC8610FB3B1A012680A3D5CB999B0D0126C06C08B1BFA3116002385ABD9CB9D9106002CC8610FB3B1A010713C0D17AE3CC99840013C02420391A7B22C004B0A7DE';
wwv_flow_imp.g_varchar2_table(6) := '586A9310600298042447634F049800F6D41B4B6D12024C009380B454342C4CDA083001D2868A033A1101268013B5CA794A1B012640DA5071402722C00470A256394F6923C004481B2A0E6807043295910990296219848FC7A3148984283C3648A1910734';
wwv_flow_imp.g_varchar2_table(7) := '3C788786067A68B0FF260DF45DA7FEDEABB2811D6EF0431884C53BD1C818218E0C92E4A01922C004C810B099824F4EC6293211A2B150BF5CD0071E76D39028E8A343F7845B1F4D844728161DA7786C822605311222BC1A17EC70831FC220EC58A88F4686';
wwv_flow_imp.g_varchar2_table(8) := 'EECA7120AE11411EC41D11844278F55DBE67870013200BFC1289845CB087076FD3A0A8D14787EF89DA7E402EE889C46416314F7D1571450579C26303342A088516032D05889210324C0DCD4F9920C004C804AD64D8782C22BA34BD72A1477725160D277D';
wwv_flow_imp.g_varchar2_table(9) := 'F49BDFEFA3DADA1A6A6B6DA2D54F2EA32D9B56D3AEA736D20BCF6EA5DD2FEEA0575F798ABEF9FA73B2811D6EF043982D22EC2AF14E5B4B13D52EAA219FCFA7479CB4A1A540DA205E68B457B42C91A40FDF3241800990015A287423E8960CDC1235FF3025';
wwv_flow_imp.g_varchar2_table(10) := '526AF9F2F2326A6F6FA1A79FDA44AFBEFC14EDDCBA9AD6AD5E4ACB97365263430DD5540529585E4225C54554E0F76B29C30E37F8210CC2B68B77D6AD594A3BB7ADA6D704599E16E4695FDE42E565A5DA7BB0408689F1611A123241B6E9C888706CA647C0';
wwv_flow_imp.g_varchar2_table(11) := '4104983E8366B8A2DF3D2CBA39E87644C5C0D418677171313DB1A28D5E7A6107BDF8EC665AB5A28516549593244964D63F4992449C415AB5B2855E7C6E0B7DFD85EDB452A419280E4C4902B2CD24E79480FCA021C004D0A078D4128F47C480F6B6DCEF4E';
wwv_flow_imp.g_varchar2_table(12) := 'AD595B962CA667776DA6975FDC462BDB9BA9B4A4E8D10872E4525612A027449AAFBCB89D9E11323437354C49496DA940D8B818704FF1E48729083001A6C0A13C24C4C0726CB48F86FA7BC48056EFDF4B92442DCD8B451F7E276D58BB9CAA2ACB9417E6F1';
wwv_flow_imp.g_varchar2_table(13) := '5A2D64D8B4BE5D6E81400449D25B1E106148748D30A39410799A47312D9B341320453531314D39240A4D787C50F8248451FE9A9B1B446DBF8336AC5B2EFAF0858AA385AE68814004748F9A1AEB75C944C1C79A02F284BCE91E6C03024C00A090342828E8';
wwv_flow_imp.g_varchar2_table(14) := '43634E3EE9246AF90A7A5ECCDC6C5AD74E8180F50ABE2AA77A2F1503ECCD1B56D073CF6C11B207556779ED01790B8F0F696E6C21620288528085A591A13BF2829598DA112E44015190B66D5923FAF91BA842CCDCC88E56BD4C235765B054C8BE91B66E5E';
wwv_flow_imp.g_varchar2_table(15) := '43C5C5012584680DC6461FCA0B6C8994192C2580FBAEAE27405C0C74B105211A19D7B4DFD0B0885E7A6E1B35D42DD0DCEC6A595CBF80BEFEDC566AA8AFD5B210153359C8739C07C8EE6E01A262757578E0364D4EC6E4C221793CB46EED0ADAB6E949F27A';
wwv_flow_imp.g_varchar2_table(16) := '9D5337202FDB363F416B56B56BD3B3E8E60D0FF48841BE4E7C1904975D9CA3E50C15876D04238377458F47D9B280D5D6A776ACA7B625F519C6649FE0CBDA1AE86BDBD76BE44E886ED0B058D88B4C8CDA2713264BEA4A024C848709DB088894599E82C202';
wwv_flow_imp.g_varchar2_table(17) := '319FBE916AAAF541A3C9385B26BA85351522AF9B0979968512E382D1E1FB62657B447E74DBC5750440FF3734F250D3734949313DBF6B1305CB4A3437A75B30A8479EB18AADE63534D24BC0467DB6CB3D5B395D458058342CCF80A8357F6969893C53522C';
wwv_flow_imp.g_varchar2_table(18) := '667CB205D26EEF23CFCFEEDA48A80014D9138496C06D6B05AE21403C1649167E45DD454585B46BE77A2A2CF02B0E2EBC1615FA69D78E7554585828E71E638211312670D3EC902B08202B76581FF0FA7D3EDAB57303058A0A64C5BBF9829600837F4C0200';
wwv_flow_imp.g_varchar2_table(19) := '07654D045829E323B839D9B88200E8DF4EC695A94E8F98DEFC9AA8F9CB4A938B434ED66E9A790B9617D3CEEDEB08D3C0780553A463A3BDB03ADE389E0013E111324EF3AD5FB392AA2AE67F139BD54A16B670AF5BDDAE89A5E016D29E9D6AB13101665709';
wwv_flow_imp.g_varchar2_table(20) := '9A732CFDAB21EBEA16D292A645EA23DF5310685D52473881A63A87442B000CD56727DE1D4D8050A84F5BE80A1415D1E60D2B9DA84353F3B479E30A31282E90E344E1C7417CF9C1A117C71200539E11D1FD51F5B661FD0AF2FBBCEA23DF674000C733D7AF';
wwv_flow_imp.g_varchar2_table(21) := 'D52B8A09B168188B4DCC10DAFECE0E254042ACF4EA83B8450BABA9766195FDB595A71C34D455534D4DB5961A2611B40787591C49800951F3C7E3C9AF2448126D58A70FEE1CA63F393BB1789CEEDCEBA38B976FD2898E4ED9C00E37F8C98132BC6C5C2B30';
wwv_flow_imp.g_varchar2_table(22) := '13D8E1357CAF0898C2EE34E3480284C7F4431F4FAE68A3E240FECEEBE6A5801812E91F1CA1BDFB4FD2B1E367E9FC852B74ABE7AE6C60871BFC10C6F04A5AD6929222C25728D4C0E1319C90539F9C73771C01229110A9B53F367C2D5BBAD839DA4AC9C9C5';
wwv_flow_imp.g_varchar2_table(23) := 'AE9BB4FFE0490A85C6527CF447F821CC956BB775C7346D2B96368A71934F0E0D4CA39199D39103D9F0E238028443039A1A962F6D26AFC7715994F377EE42379DEFBC22DB71A9AF5F406F7E7737FDCD5F7D4B366F7E6737D5D6EAE39EB3E72E51FF40663B';
wwv_flow_imp.g_varchar2_table(24) := '3E7D62D26099C010F1C384C79DD70A38AA7460E6479DB1C0D27EAB43F7F6A3F0775DEE469994CD6BBFB38DDEF9C9B7E9F59757D3E6F58DB279FD95D5F4F63FFF29BDF4C246390C2E273ACE8BD65139FF80E7744C5B6B03F9BC4A2B108D8C938A6F3AEFDA';
wwv_flow_imp.g_varchar2_table(25) := '218CA308601CA8B5B5A1F976DEB4676AE1FFFD6F7C8DBEF7EDA7A62D6B7EBF97BEFFC633D4D65A2FFBA33B74F77EBF6C4FF752E0F7514BABDE8D34629C6E1C560EE71802241289295B1E5A9B15A55B19FC4C659BAEF07FE78FB63F361A9FCF43AFBDBC49';
wwv_flow_imp.g_varchar2_table(26) := '0B3338945937082FB634D7E1261B655BC9FC6D94938530F1E2180244C5E03791509AF7EAAA4A31F35368224CF31FD55C0ABF2AF592267D4EBF7F6058754EFB8E2FD1555604E5F0581D8E386830EC18024C84F573AD4D8DB5B2B29C72C9A6F00383C949A5';
wwv_flow_imp.g_varchar2_table(27) := '62805D3494B8656C9A9A0CAD8001EB8C23B2D80BCE2080D06A34AA4CD1499244F81488C5709EB338E73ABBC938E0459F7FB66E4F6A6297AEDCD79C2A2BA67E5D5AF398C5822F561349847F51D1DAAAA7EAF06C67E3080244A361A10FA55F5A5D5D49050E';
wwv_flow_imp.g_varchar2_table(28) := '39E525D7FC5DFA6CCF5C0A7F381CA3FFFDD531AD8C5604E7B6151C27E7AAAB2BE47812A2C289459DB13FC811048845C765C5E0B27041256EB63766D4FC00E1DFFEF308F5F52B2BE301B1225E5F570DE739991A03B65103E6738ACC222FD9880033236654';
wwv_flow_imp.g_varchar2_table(29) := 'C682054A2D357368EBFB9851F323976FBD73883EFCF804ACC248B475D36A31A73FF7A9E19A6A1DDB9858131091DAFECFF60498D21C8BFE7F95CD4F7B7D65429F1FA5F2AD7F3F44EF7F741C56D93CB1A295AAABE6D6FD912310972AF9FDE438201626602F';
wwv_flow_imp.g_varchar2_table(30) := '9C6DFD677B0260A7A21800C84AA80896133E03283FD8F0829AFF52967D7E641B35FFFBBFD60BFFD2B666C28F78C02F1BE3F37A29184C0EA2C53800FB83B289CF0AEFDA9F00860FBC9695165B01D339C970FED28DAC677B90B05CF80D353F0AFFDA556DF0';
wwv_flow_imp.g_varchar2_table(31) := '32C594959668F1E0F0BCF660538BED0960544259993D0980C27FF1E255AD08CD65B6072FE7BAF0238D52C317F4E286CA077E7634B627805109C6DAC92ECA48ABF0A791997C147E88815561DC618C950F9EED686C4F80C4645CC31D8738B407132C384D85';
wwv_flow_imp.g_varchar2_table(32) := '5355385D75DCA4935646B13A45B7C7949A3F65C0BB4CF4F9CDECF618652E2D09688FEA67E535071B5A6C4F80C9E4FE1F605F54A87CCD00F66CCDC0D0287DBAEF8476D2AAC7A49356AA5CA8F92F98D5ED310C785B9734D21A13FBFCAABCEABDA848FF9424';
wwv_flow_imp.g_varchar2_table(33) := 'CF02A9A8CCE33D612080D7A34CD1652BCEE5ABB769DF81133436A62FB0A5C689ADC5386975F1F2AD54AF599F7355F3B7B634D1FAB5CB664D3F9B001EC301A384618F513671CEE7BBB66F018C04F078B3CF0ECECF7EF9D5254D273869F5BD375EA6BFFDD1';
wwv_flow_imp.g_varchar2_table(34) := '1FD05FFFF05B947AD2EAFC85CB84E94BED85592C1744B7C78C9AFF67FF71988C539DAD2D8DB47ECDD25952CFDEDBEBD517D28CD8671FF3FCC4907D89991FB9B5548DB510E6A9358F3958E2F1493A7EEABCF6E6EE1736124E5ABDB67B156D5AB798B66C68';
wwv_flow_imp.g_varchar2_table(35) := '24F5A4D5EFEEDEA285C366356C5DD01C66B0A0F0779AD0ED41E17FEF437D7F0FBA3DEBD7E4B6E657B3E435B4B2F920809A6EAEEEB62740728362121F65435CF221E31B06BC63C903E6AD2D75F4176F3C336D1C7EBF57F83D4DAFBEBC55F3EF120B58E73B';
wwv_flow_imp.g_varchar2_table(36) := 'AF6BCFA916B30A3F667BA6147ED4FC39EEF618F3322916C0D4E744F21776D4673BDE6D4F0049D2B3108DE933427351C6E0A07E5AEAF75EDD4A384DF5B878FEFCBBBBA690E062D735C2E036F51DB8655BF3A3DCA1F01BB737B48A016FBE6A7E354F131351';
wwv_flow_imp.g_varchar2_table(37) := 'D54A92017BCDD16616BDF4D84C70555C49D207BEB1987EF043F5CFE4DE3FA89F96329EA27A5C1C8F9040747150E0D57760CF76AA1385FF273FDF47C6C2DFDCDC40B91EF0AA7930DEC313C90F8E094726800061BEFF8C4A88C7B36B01D43D45C8532C83D6';
wwv_flow_imp.g_varchar2_table(38) := '643A12607648368210880F662E2BBC6AE1DFB3B70351C806857FE33C7DED2E1C361240AF7C64C16C7871400BA067216C689EE7A28BCA60B9F65AD7D5079A3D1D0B48F0CDD7776A41313B04A33ACCA5F0E3DDB7DE3948C6C2BF44D4FC28FCF355F48C181B';
wwv_flow_imp.g_varchar2_table(39) := '2B1FC86A47A3971ECB499F9E401E8F570B181A0B6BF6B958B49D8EE2E5FF7EF70845A299B5286FFCF18E296302118DFC3797C28F9AFFC73FDB471FEC51F7F313A1E6C7774EE7ABF02333E1B07E12CCE3F1C1C9D6C6FE04F0FA35058C86665EB8D2023DC6';
wwv_flow_imp.g_varchar2_table(40) := 'D250BF80F03B02088253546FFFF230AC1919B404DF787587F6CE5C0A3F5EFE694ACD8FC23F9F353F6482191FD72B19AF017BF8D9D1D89E005E6F81867B68543918AF396468F189459E2D9B57696F7D286ADFB77F79447B4ED7F2677FB2937EF0FDD76593';
wwv_flow_imp.g_varchar2_table(41) := 'E90176A4F1AFBF3848481B7618AB147EC8621C0378980080647E8DB116C2F6846CA5C16F65AD68D7F7CFFFEAFDA384D35599C6FBE233CB092693F7946ECF7ED28F31123535D68B45B8769ACF6E0F19FE19BB405E9F5EF91882D8CAEAB195B4D308EBF515';
wwv_flow_imp.g_varchar2_table(42) := '0A57A5780C0D8F50DC84FD294FAE68261C241111CB7FD872803978F9214717147E4C75EED97584E8B500000B29494441547B4A4BA171711D6DDAD0AE3DCFB7252666D98647923F9C27A69FBD86D677BE659B6BFAB627802449E4F38304247FF875C0B098';
wwv_flow_imp.g_varchar2_table(43) := '355750F01EB613B78A8526D86130079F2B12E8853F39D5291244E1C7EF754996A9FB89EE3F182075FB834F543C92240949EDFD677B02007E9FBF0837D9F4F69AF7096F2C34E59A047629FC00F7CEDD87B8C9C6EFD7CF05C80E36BD38820046653CE8CDEC';
wwv_flow_imp.g_varchar2_table(44) := 'EBC7B3E90D24C020540D67664B60A7C28F7D3F77EFE96B23C64A47C5C68E774710405186D21C3FEC1BA48988BE5FC50CA560FAD16C12D8A9F003C3870F87281A8DC12A0CBA9DDC020820ACF127491EF217A8DDA004F5DCD19B6A32E11FA8351309509033';
wwv_flow_imp.g_varchar2_table(45) := '4D02EFFCE34F3F9DB2C2DBD0B088ACD6E737E6EBCE7D1D537F41802409A81843D8D3EE881600D0171496E1269B9B37EFCA77332F50374880C1A91A2FBA4398B9418156DD66BB232C0AFF6707CE684151F8B76E7C8224F15F73B498A5A747FFC06E61918E';
wwv_flow_imp.g_varchar2_table(46) := 'B5D962E63B3E0711A084244992F1EB1F18A46CB745C811A55C103B6A692309F6ECEDA07449F0D8C29F943D25494B3C0E0D87489DFF97E4D6B6C41272992184630800C5141426BF5A2690E9CE412B20A22549FCDFB27125352EAEC5A36CD221C174857F71';
wwv_flow_imp.g_varchar2_table(47) := '432D6DDB246A7E0B177E64F096A1F607C69224C1D911C6310480360A8BF4DD9CD7AEDE222CDCC03D1766F38695D420FAED6ADC8F23C174851FEF824824084516FE8781EFD56B3D9A8485011D63CDD1C616471100B341BEE4FC743416A3ABDD7772A61A49';
wwv_flow_imp.g_varchar2_table(48) := '9268ABE8B7D7D72DD4D20009FEE51707B467D5F2E39FEF23639F1FEFE05D49B27E4D7AF5FA1D519128B33F986EC602989A2F27DC1D45002824505C819B6CBA2EDF30656B841CD93417491224D8FC24D5D5EA24F8E89393F4973FFA1F3A7CBC9B0E1EBD4A';
wwv_flow_imp.g_varchar2_table(49) := '3FF8E17FD1C7629CA0BE8EB05BC53B9264FDC21F9F8CD36581A12A7B51B1337E7B41CD0FEE162200C4C9DEF80B8AC99BDCA4158944E8CAB5DBD947FA98183CA2206FDBF2042D5AB4400B75E1E20DFABB7FF83FFAFB7FFA7FEAECD2BF1B84C28FB078470B';
wwv_flow_imp.g_varchar2_table(50) := '6C61CBE52BB7291255D65450F363FAD3C2E2CE4934C7110028040C3515BEC1633CC5047FB38D47CC8CECDCBA9A56AF5A4E1EEFA3907A85DB9A55EDB47DCB9384B066A79F8BF8C6C31382BCD7B4A89D58FB23738F6A0BAE363798A9408D856C4CC627E9CB';
wwv_flow_imp.g_varchar2_table(51) := 'AFAEC09A532349122D6F5B4CBB9FDF4EEBD6AEA4A6C63AF904D77A617F49B82D6B6B2049B27EB74705E9CCB92B04ECF00C2C0B0A4B60759C712401A0A592B285E2A614B85B3D77A96F40FFE489F0C8D95F2050486D4BEA08B3449BD6B553ABB0C32D6709';
wwv_flow_imp.g_varchar2_table(52) := 'E620E2DEFE21BA73475DF89248C132070959204AC71200E38022C394DDC98EF3623623B333BE16D04FDE4588C6E274EAD4052DDDA2E220014BCDC16116C712007A0A945491C7E38395705AACE3B4FECD4FD9D12A170BC971B2A393C6C695B3D5C02E505C';
wwv_flow_imp.g_varchar2_table(53) := '6521E9CC17C5D10490240F95942F14A8295DA19EDBF7E8FA8D7BE299FFA643E0DAF5BBA46F799664EC2449C16EBAF04E70733401A0202CDE040C6B03A7CF5DA49151A586833F1B0581A191109D39A7B79081924A02768AAF73AF8E27005487AE902F796A';
wwv_flow_imp.g_varchar2_table(54) := '0C331B878F9DA171C317CE10C6CD666C7C820E1F3D43EA97B651F00386A9642763E30A02408165E5B5E4F12ADF10C20F5F1C3C7C9A72BD3E8074AD6EC213113A78F80B52777BE22B1BA5417DA39FD5E5CF563ED71040F278A92C584792A46439140AD1A1';
wwv_flow_imp.g_varchar2_table(55) := '235F987E7A2C5B85E4F37D9C9C3B282A025408481718951A30825BAECD7CC7AF9486F996224FE9A3762B43ED961CD88D887EEFFE431D342EBA007912C132C98C8D8569FFC153343AAA7FE604AD2430B28C907910C45504009E3E7F804AE545323C913C3D';
wwv_flow_imp.g_varchar2_table(56) := 'BAEFD0291A19C9EEAB724A6CF6B862C0FB99C873C8F01B68C0C4971C27D92317E648E93A0200366C952829AB815536E8FFEE1705E261FFB0FCECE4CB43B1CA7B40B47A11D1F757F389955E60A23EBBE9EE4A0240C1383C5326FABB94EC0E456331794C70';
wwv_flow_imp.g_varchar2_table(57) := 'A53BB7BB4791F67C18FC7854D7D51E3A24FAFC3191575906917760E0A433BE72BE32B8B89600C0085BA7CB83F582030A0C98063CFBE5253A7CECACA306C7E189A89CA7735F7591FA6537494C0620EFC00058B8D5289A9F97DC5B2351F47BCB2B1793D757';
wwv_flow_imp.g_varchar2_table(58) := 'A80974FF411F7DF2D971BA714BDD10A679D9CE72FDE63D919763F440E449151E790D563612F2AEBAB9F5EE7A0240F198F908563490F1BC2B0ED39CFAE23C1D105D86912C7F770069E4DB8C8C8ED17ED1D7EF387DC1F0412B12790C52B0B2813C5E5FBE45';
wwv_flow_imp.g_varchar2_table(59) := 'B2647A1E4B4A351F4249129594D650A9583093241D96BEBE01FA74DF71FAAAB39B62F1EC7E842F1FD9C28700CE5DB826643E41FD03435A92C813F256528A936BCEDEDFA3653A0D8BAEE93402BB21080E7E04AB1AC9382B82B1C1A5AE6EFAE8D3A3D4D975';
wwv_flow_imp.g_varchar2_table(60) := 'C392E3032C6A41B68F3E3D465D97AF6B7D7DE80C79095635893C39F3500BF23857C3049806398FC7275A8245542606C89EE4F60904C3D4E185CEABF4C1479FD3E92F2F8B1A363F876C90F64CA6F7E1207D71B64B9609B24146352CBA766515F5725E3C1E';
wwv_flow_imp.g_varchar2_table(61) := '2FF1BF4711F03CEAC42E2A0238045E215A83D2F2458481A3EA8EFBB5EE5BA28F7D52B40ABFA1CE4B376834A4FF7616FC1F6BB2F08C446374EB762F9DE8E8A4F73E3C44D8CED17DBD674A8C9015320745AD8F8D6D533CF9610A024C8029704CF72089AE43';
wwv_flow_imp.g_varchar2_table(62) := 'A918382E965B84D469C3B1B131C2C1FB8FF71EA53D7B8F53C7994BF2ECD1888903E751412E7CDDE2D09133724D7FE2D439C2314F6D3E3F29366443AB1514B35AE8F6249DF9F618043C8FF163AF1404D02260E12828A6108B8A2BC8933293820D76D76FDC';
wwv_flow_imp.g_varchar2_table(63) := '26CC1E7DB2F7985C4363B3D9E92FAFD0D5EB77A9B76F88F09DCDD07858FBDC0806ADA3A3E3F44074656EF4DCA78B976FC9DDAB23BF39477B0F9C94E300B9CE9EBB44BD0FFB45DF1E4B5ABA601ED145832C9009B24146DD976DB321C004980DA169FCBDBE';
wwv_flow_imp.g_varchar2_table(64) := '022A2EA9A68AAA662A17B56D510064F03F121235F443318B74ADFB269D39DB49870E77D0DEFDC769CF2747E9FD5F7F4EEFBEB78FDEFBE0207DFCD931FAFCC81774AAE33C9DBF7099AE89EED5BDFBBD3434344288233562AFB78050E8917685E8E64016C8';
wwv_flow_imp.g_varchar2_table(65) := '941A8E9F6747C0337B100EF13804F0C990E25290A18950184BC4542A669224C93C681117E2C4FEA58AEA660A8A71090A3DD27E9C6CEC373B02E66969F6B41C1FC223BA2385817231EB524B950B5A44416D12E3863AB9B5C07E1B9F3F200FA6114EF27835';
wwv_flow_imp.g_varchar2_table(66) := '3C60879BD757480883B028E0E8D204450D8FB830878FFD4B1E8F4F7BCF8E16ABC9CC04C8A146300D898129BA2BD871592EA62483A2CB8496A2B27A0955D5B4C90676B8C10F611016EFE05DAFD79F4309396A260097015723C00470B5FA39F34C002E03AE';
wwv_flow_imp.g_varchar2_table(67) := '468009E06AF573E6F34800069B11B01E024C00EBE98425CA23024C803C82CD49590F012680F574C212E5110126401EC1E6A4AC870013201F3AE1342C8B0013C0B2AA61C1F2810013201F28731A964580096059D5B060F9408009900F94390DCB22C004B0';
wwv_flow_imp.g_varchar2_table(68) := 'AC6A9C2198D573C104B0BA8658BE9C22C004C829BC1CB9D5116002585D432C5F4E116002E4145E8EDCEA083001ACAE21962FA708E4900039959B2367044C418009600A8C1C895D116002D855732CB7290830014C819123B12B024C00BB6A8EE536050126';
wwv_flow_imp.g_varchar2_table(69) := '802930A644C28FB6418009601B55B1A0B9408009900B54394EDB20C004B08DAA58D05C20C004C805AA1CA76D106002D84655F610D46E523201ECA63196D754049800A6C2C991D90D012680DD34C6F29A8A0013C054383932BB21C004B09BC6585E531130';
wwv_flow_imp.g_varchar2_table(70) := '9100A6CAC5913102794180099017983911AB22C004B0AA6658AEBC20C004C80BCC9C88551160025855332C575E106002980133C7615B049800B6551D0B6E06024C003350E4386C8B0013C0B6AA63C1CD40800960068A1C876D116002D85675D610DCEE52';
wwv_flow_imp.g_varchar2_table(71) := 'FC160000FFFF3782A478000000064944415403007CF69E97A76BDA5B0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24189754701859085106)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC7D099C15D599EF77EEBDBDEFDD34D034080405917D130141509F668C89C8621430EABCF9093AC97B79497CBE31EA236A12CD2433E333A3C8';
wwv_flow_imp.g_varchar2_table(2) := '9B373AA3A0511635D1B88B20FB0E82ECCAD634D2FBDE7D977ADF57B76BB9B76F77DFB5AAEEADAFBBCEAD53A7CEF27DFF73CEFFAC55E500FE63041801DB22C00460DBAC67C519010026002E058C808D116002B071E6B3EAF64680B467022014D830023645';
wwv_flow_imp.g_varchar2_table(3) := '8009C0A619CF6A330284001300A1C08611B029024C0036CD7856DBDE0828DA33012848F09911B021024C0036CC74569911501060025090E0332360430498006C98E9ACB2BD11D06BCF04A04783ED8C80CD106002B05986B3BA8C801E0126003D1A6C6704';
wwv_flow_imp.g_varchar2_table(4) := '6C86001380CD329CD5B53702C1DA33010423C2D78C808D106002B05166B3AA8C4030024C00C188F0352360230498006C94D9ACAABD1108A53D13402854D88D11B009024C0036C96856931108850013402854D88D11B009024C0036C96856D3DE0874A73D';
wwv_flow_imp.g_varchar2_table(5) := '134077C8B03B2360030498008232F9273F792FE3DE7BD7172E7CF08DFE773EF8D6A0BB7FFCCED0454BD75CB178E91B57DDF5C09AB14BEE5F3B71D103EB27B1B11E069437944794579467947794870B312F294F296F83B2DBF697B624801FDEBF7ED8A2A5';
wwv_flow_imp.g_varchar2_table(6) := 'EBE62D7E60DDAF162D5BF3161696BD8B96AD3D8F46AA76B7B67564FA6AD37CCE0B0E9FF78CD7E33E05421C9384F39090C47E9F037683E4DBC5C67A1850DE501E515E519E51DE511E525E529E52DE521EA339EFCFF3356FC96500CBC2A207D67EC78E6C60';
wwv_flow_imp.g_varchar2_table(7) := '0B0258F4E0FAF198E98FA1F91C33BAC9E9F09D0021AD9524E97100711B1696F10030000D1FF64060803FCFC56D7219C0B200129CA4B2816564039E1F5DB274DDB85481A2273D529200162E7C231D19FE16CCCCE7D19C019F6F2F82F0049A5998D13978E6';
wwv_flow_imp.g_varchar2_table(8) := '8311E88A80045436AEC332F2A44F48FB90084E2D5AB6EE5F162F7DF3062A535D0324BF4B4A11C09207DFB8FCAE07D6FEC655E2A46EFBBB983D0FA01984860F4620720424180A20FD7749383EA632858DC9AFA98C451E917543243D012C7CF08DDCC5CBD6';
wwv_flow_imp.g_varchar2_table(9) := 'FC2DB2F5269FCF795C48F00F02A0DCBA90B364C9884067997A84CAD85DCBD66D4432B897CA5E32EAA29739A90960F1B2B5B7A7799DDB2410FF0FBB6DD7EA15633B2390280404483331EE97707271C3A2656B6E46BB658FDE044B4A0258B2ECCDD98B96AD';
wwv_flow_imp.g_varchar2_table(10) := 'DD2A01AC0301A37A5392EF33020942601280789FCA22954948C2BFA42200EA7221D8AFF9C0F119627D0D1A3E18012B20700D95C9C54BD7BD4265D40A02852B43D210C09D0FBE391DBB5CFB51B13BD1F0C108580E0149484BB08CE2EAC17AEC19584EBC90';
wwv_flow_imp.g_varchar2_table(11) := '022505012C5ABAEE470E9FDCEADB72B346C89C6347AB22300C24DF162AB3660B184EFA162700496097FFD720A4FF4065D2D1F0C108240302E95466172D5DFBA4D585B52C01D0C60B5CDA5B83003E82860F4620F91010F02896E1FFA0B26C55E12D4900B3';
wwv_flow_imp.g_varchar2_table(12) := '977FE64A2B71AC0549CCB32A702C172310160212FCC855E27C93CA7458FE0DF664490228AFACFD4F00712BF01F2390020808801F945FA87DC94855C24DCB720480E3A6A72590EE0A5701F6C708240302B4424065DB6AB25A8A00163FB0F6A720E061AB81';
wwv_flow_imp.g_varchar2_table(13) := 'C4F23002714100CBB65CC6E312597C22B10C012C5EB6768624C11FE2A316C7C2085813012CE3BFBFEBFE7596D9B66E0902A05952098096FA2C218F358B0E4B9522083885437A89CA7CA2F489245E4B54B8B462273DAB3F2C12C1D92F2390C4085CDE59E6';
wwv_flow_imp.g_varchar2_table(14) := '4D57C17402B87BD9BAD120E017A623C1023002462280657EF1FD6F8D3132C95069994E005EF03D858239D1F0C108D80901A7E4F098BE53D05402A0077C80DEC907FCC708D81101715BBC27042345D1540270FA1CFF18A9C0EC9F114825047042907AC0A6';
wwv_flow_imp.g_varchar2_table(15) := 'A9641A01DCF5C09AB938F33FDD34CD396146C01A085C77D7D275DF354B14D3084048E2A76629CDE9320256424008E97F99258F2904B0E8EFD70E468567A1E1831160040066DDFD776F0C8D158868C29B4200E085FB505881860F46801100105E97F31E30';
wwv_flow_imp.g_varchar2_table(16) := 'E1CF040290A8E2DF6B82AE9C2423605D0404FC0840AE1B86CA6838012C7E60DD54D470301A3E18014640414082A19D75437131E46C3801483E980BFCC70830025D109024887A35A04B64613A184F00C27825C3C482BD3102A622204CA81B8612C09D3F7E';
wwv_flow_imp.g_varchar2_table(17) := '7B004E008C3515654E9C11B02802D803B87AE1FD6F1418299EA104E0F0786E42E59003F0970F468011084640A4395C7F13EC98C86B4309006B3E7FCD2791B9C971273D0202A4D9912A118B7F430900048C07FE63041881EE1130B88E184600CB972F77E0';
wwv_flow_imp.g_varchar2_table(18) := '1887C7FFDD673DDF610400EBC818AA2B46416118011CFB761C55FE2CA314E3741881244520FB68C5E8E146C96E180108AFC4E37FA37295D3496A0484C311F6503956451DB1461076782119A654D832B14746C08A0848C6D515C30840021802FCC7083002';
wwv_flow_imp.g_varchar2_table(19) := 'BD2320A42B7BF7141F1F461240FFF888CCB13002A98D8004C2B0C6D2300210004C00A95D6E59BB3821106E5D894772861040E7B246493C04E63818011B2050DC596712AEAA2104B0E7CC841CD4C485860F468011E81D81B4DD156599BD7B8BDD87210450';
wwv_flow_imp.g_varchar2_table(20) := 'ECF3F17BFF63CF2B8EC146089474F44D37425D4308C09B2919A28C1180711A8C801108F45667E22583210420F924EE01C42BC7381E5B2060549D3184003CAE0E1EFFDBA2D8B292F142C0A83A630801802F937B00F12A191C8F3D1030A8CE184200920F98';
wwv_flow_imp.g_varchar2_table(21) := '00EC516C59CB3821D0539D8953127234861040BA8B270165B42DF023F9BCE0F37AC0EBE9008FBB4D36642737BA67011159044220CD9879334308A083146263180254993BDA9BA1B5A5169A1BBF8586BAF3505BF535D45C3A09B5D5DF405DCD69A8AF3D2B';
wwv_flow_imp.g_varchar2_table(22) := 'BBD33DB2931BDD93FDA05F72A7B01447474733F87C1EC3E4E7841001C9985EB3210480EAF0914004A8E5EE686FC2CA7E092BF71934A7A1A9A1125A9B6BA0BDAD516EE525EC53862B02F9F560EF80C2521C4DF59550578DA45173069A9B2E01A54569861B';
wwv_flow_imp.g_varchar2_table(23) := '1FFBB32E024C00D6CD9B1E25A34ADADED680AD7805B6EA54E12F62656FC0EEBDBBC770B1DCF47ADDD0DEDA80E472514EB3A1AE02D36C0492259678396CF808C4DB271340BC114D707CEE8E167F05C46E7A73E3256CDD5B3145094DD723372F07060CE807';
wwv_flow_imp.g_varchar2_table(24) := '578EF80E5C3D790CCC9E3505FECBF5D7C02D37CD801FDC320BE6DF76BD6CC84E6E748FFC905F0A33A0AC1FE4E6D22EEEAE71034872DACD38C4A0E14553C3457077902CA1FCB29B55116002B06ACE04C945DDEEFADA73D0587F41EE8207DD86CCCC4C1858';
wwv_flow_imp.g_varchar2_table(25) := 'DE1FC68E1E01B3674E86B9B7CE869BAF9F0AD3A68C8251570E8141E5A550529407F979D9909595016969DAD60CB2931BDD233FE497C24CBB7A14DC7CC35439AEEB304E8ABBBCBC1F64666406272FCBD4585F81730BE7647B170FEC60490498002C992D9D';
wwv_flow_imp.g_varchar2_table(26) := '424912B4B5D6E398FE8CDCEA7B3DED9D37FC2797D30543870C8239D74D81EFDD3C1DA64EBE0AAE18560E25C5F9E074C62F6B29AE3E1827C57DCDE451F0BDEF4E8739D89B183A7820900C7E69FCBF2423F506EA71BE808628D453F0DFE15F2B2210BF5262';
wwv_flow_imp.g_varchar2_table(27) := '45ED9258266AF1EBB012B534557519D7171616C0E4495811FF66064C1C77051417E619AE6931F626268E1F0EDF4319264F1C050505F90132D07C41330E51EA6ACEE2D0A025E01E5F448740224231012402D518E2F4E11A3D75A5A915F5052DBD959696C0';
wwv_flow_imp.g_varchar2_table(28) := 'CC1913E186EB26C1E081FDB0F575C690527C82BA9C4E183CA81FDC387B32CC9C3E114AFB940444ECC389C3461CB634E1AA44B03E011EF9C2140498004C813D74A2ED38C35E8FEBF38193690268DC7D3D76F3674D1F077DFB14860E6C01D7BEA585306BC6';
wwv_flow_imp.g_varchar2_table(29) := '38797850861388000294BF8EF666A8C7DE403B2E4B2A6E7C361F012600F3F3405E466BC4B5F6665C639774EBF505057970FDEC2940E3EE2213BAF9D14243C383E93881487313F9F9B96A34A45B33AE1A506F80ECEA0DB6988600138069D0FB1376BB5BE5';
wwv_flow_imp.g_varchar2_table(30) := '96D1DDD1EC77C05F97CB05E3C75D093760B7BAA840AB40782BA98EE2C25C1C1A4C81716346E0A4A4365C917B03D8D3F1B8DB924A1F33854D54DA4C008942368C78DB7086BFB1EE42C036DBE2A202B80997EF860D19801D68AD0B1D467496F4228480CBBF';
wwv_flow_imp.g_varchar2_table(31) := '538E3A5D03853879A90849731D0DF246A206C589CF2620C0046002E8946433CE90B7E00CBFB64C26E40D3BB3674E94D7E9C94F2A99ECEC0C9C1B9800C3870F45B5146293E4EDCB2DCDD5E8C68719083001188CBA846BFB342BDEDEA6B57C1919E970DDCC';
wwv_flow_imp.g_varchar2_table(32) := '49F2861D2194CA61B0600624E7100E183372284E144E80F4F47435C5B6963AA03910C24675648B210830011802B33F119FCF0B0D75E703D6C569A2EFC63957036DB4F1FB4AFDDFD23E8570E39C29909FA7CD6FD01C482362232146A98F40641A26D23713';
wwv_flow_imp.g_varchar2_table(33) := '4022D1D5C52DE1EC7E637D05D04E39C5B95FDF12A02E7F26F6001437BB9CB33269483009686F83A2B3C7D30E0D881161A5B8F139B108300124165F3976A9B3DBEFF5686F46A06DB433A68DB5C4661E5948137E5C2E27CC440C060F2E5753278C6838A0CD';
wwv_flow_imp.g_varchar2_table(34) := '8DA8B7D8920004980012006A7094B4EEAD5FF21A3A64204C1C3F3C2566F983758DF45A080193C78F003D09787069B4A9E162A451B1FF281060028802B44882D00CB7BBA3450D428FD84E18375CBD668B1F8149488865FDFBFA2FF097F60AB436D7A0CDDE';
wwv_flow_imp.g_varchar2_table(35) := '47A2B567024820C254F169865B49A24F9F22983A6524B6FC8A0B9F150404A23275CA55505252A438416B4B1DB8B137A03AB025EE083001C41D527F84B4D145DF8DA5D9FE19D78C055A0AF3FBE0DF60049C0E071046DAEA80243F06ED0B7A282A381C5F47';
wwv_flow_imp.g_varchar2_table(36) := '8F001340F4D8F5105282C6864A798F3F794A73B9B0608FB3F5841FE1108E49C389C119D3102B97FF8525B42CE827D2D06F3D0A274EF6D33D024C00DD6313F59DE6A6EA80E5BEC993464356A6B6F125EA886D12303B2B03274947AADA7ADC6DD0D264BFF9';
wwv_flow_imp.g_varchar2_table(37) := '001580045A9800E20C2E15D6F6D67A35D6A138E33FA07FB17ACD96F010A0D7920D1A58A67A6E6BAD038F27F08D48EA4DB6448D001340D4D0850E487BFC953BB4C577ECE861CA259F234480564B084325981E5BC58DCFB121C004101B7E01A1DBB0E5F77A';
wwv_flow_imp.g_varchar2_table(38) := 'B5CD3E13C65DC9E3FE008422BB48C3F980B1A3B52553DA45D9CE2F14890CC45E7C3301F40250B8B725C987CB56B5AAF7BEA5C5505ED647BDB683C5E3F5415D43339CABB804C74F9E878ACA6A686C6A8D49F5CB06F6055A3E55226969AE56275715B7543C';
wwv_flow_imp.g_varchar2_table(39) := '1BA51313409C90A6F57E9AB1A6E8042E6751EB4F763B1809243872FC2CBCF3EEE7F0C967DB61FBCE8370E0CBA3B075FB7EF8F093ADF0F6BB1B653288160BC252087F51258CDB5AB52729A38D93C3F911F0A3EAB7F36F94084892046DBAC77B870E2E87DC';
wwv_flow_imp.g_varchar2_table(40) := '9CCC28634BAE606DED6ED8B4F9001C3A7C1C5BE6D04B751E8F472683BD078E83D7E78B58C1FCDC2C187C993621D88E432D7E562062184306600208094B648E1D382EA596C91F4AC015970FF25B53FCB7B5B51D3EFB7C175CAA0A7CA1475666060CBF7C60';
wwv_flow_imp.g_varchar2_table(41) := '17ED4F7D7D1676ED39DAC53D1C8711570C466F020DC86F506A6F6B92EDFC131B024C00B1E127876E6DAD93CFF433B0BC1FE466A77EEB4F957FC3A63DD0D2DA4A6ACB66D45543E09F7E730FAC7BF5BFC1B34FDF056FADFE193CFAD042E8575A24DFA79F73';
wwv_flow_imp.g_varchar2_table(42) := 'E72FC0F90B55648DC8508FAAAC7FA91AA6AD55C35C754C118B916A3001C48836EDF7F779DD9E9605E100001000494441546A2C2386534BA55EA6A42554E5BF6FC98DF0FB2716C2C8E1DA033D19E94E98317508BCFCC2DFC198D1DF51B1D8BDEF2B68EFD0';
wwv_flow_imp.g_varchar2_table(43) := '30536FF4621971C565AA0FAFA703DCFC2D42158F682D8E680372383F02FA65A93E25455098DFDDC734FDFE93FD57AEFC5F04B6FCF7DF7B33DC3177428FAAFDECC19BC095E6DFDEEBC6CA7FBE22F25E007DF2ACB858FB2E427B7B638F69F2CDDE116002E8';
wwv_flow_imp.g_varchar2_table(44) := '1DA36E7DD0E45F87EE75DE43879477EB37156EB4B57780DCED6F6955D5A1CA7FFBAD63D5EBEE2CFDFBE6C1940957A8B79B9BB53854C7302C7A8CDDEDCDDD4E3C8611157B410498001084688F8E769C88C215000A4F1FD04CE5757FB5F2EBC6FCE1567EC2';
wwv_flow_imp.g_varchar2_table(45) := '87CC15C3CAE8249BA6E616F91CE94F795909D0322B8593241F0E03B4EF29905BB21BA3E567028801717DF7BF7C407F201288213ACB06552A7FB3AED2465AF9493921E8D76F1C8EE88A1E3D59595EA6CD33E8F3C01F33FF46824074B910490A29EA975A1F';
wwv_flow_imp.g_varchar2_table(46) := '7AF04751EFB241FD146B4A9DE355F90994E327B5D77C15C6F0A9B34103FB5374B271BB5B711810F9DE023930FF0013409485C02DCF40FB37BE389C0E4B7FB4334A15219E95BFF2DB26D8A1DB035018C327CFFAF52D04A1F4207008E671F327C6A2CD6326';
wwv_flow_imp.g_varchar2_table(47) := '802891A317572A41FBF6C171A9D0F56F951B497CA6653A9AF0D377FBFFF6EE1B219C09BF506AFFE18F7F058FDB23DFCAC9C901FA36807C11C58FD3E1803EC5DADE0237F602A288C67241CC108809204AD4DDBA56A7B4B438CA58AC198C2AFFE79BF680BE';
wwv_flow_imp.g_varchar2_table(48) := 'F2D3987FE16D3D2FF585D2C6E793E0B7FFFC3E7C79F81BF5F6E48923C1112361F6EDAB61EE917B636AF46C890001268008C052BCD2F89F1E4D55AE4BFB1428D6A43F2B95BFB1499B5DA7CA1F4DCBEFC5CAFFCCB31FC0C6CD07555CE8F5DFF1F80A526989';
wwv_flow_imp.g_varchar2_table(49) := '86B9C7D3C1F3002AC29159980022C34BF6EDD1B5FE2E970B8A6218CFCA115AE427DE95FFD77F782FA0F29760B77DFC98CBE3A26D71519E6ED545E2B70545892A134014C079755B7F8B749FBC8E222ACB040955F9EF5D12DD989F5A7EAAFC5BB71F56F5A3';
wwv_flow_imp.g_varchar2_table(50) := 'CA7FEDF4B1717B418A10020A0BB45E80CF13F9D66255380B58CC128109200AE4F504909B9B15450CD60AD2D1E1061AF3EBBBFD8BEE980D3FEC657B6F282D8CA8FC4ABA39B9D98A15F479A23AB2A5570498007A85A8AB079FEEB55F3939C94D0072E5FF62';
wwv_flow_imp.g_varchar2_table(51) := '1F0457FEBBEF98D255F15E5C42557E7A9B4F3C5B7EBD08793AECBDBA3CD1FB617BCF083001F48C4FC8BB5E5D7733575708437A8ED1D18D4B67B5F54DF29A7C8C517509AE54FE8646EDA19AC5D8F2475BF97FF34FEF81BEDBDFA74F315C7BCDB8B875FB83';
wwv_flow_imp.g_varchar2_table(52) := '15D093AF4F372C0BF6C7D7DD23C004D03D36DDDEF1F9BCEA3DFD5B6B55C7182D2DAD6DB065FB97F0CE7B9BD06C844F37EC8077DFFF02DEFECBE7F0F9E6BD505D1BFB2BB13ADC6ED8B8651F0457FE25D1B4FC5E1FD0987FCB366DCC5F5A5A82957FAC6EA2';
wwv_flow_imp.g_varchar2_table(53) := '2E46504204D77F565D9F2721BC5ADAC94CE1980022445F9268F71F197FC03497D36F89D3EFB98A2AF8E8D31D70A1F25B706325D547EBF17AA1AAAA16C7EBBBE577F0D1BBF8F4F7C3B5CB2DFFA67D505FAFB5FC34E68FB6F2FFEA777F096AF98B60C63563';
wwv_flow_imp.g_varchar2_table(54) := '125AF949D7B474FFE3C5649724DE0E4C38446A980022442CB8A0C593008E9E380BDB771EC0252DFF8EB9EE44939084E81D7C5BB67D09919280DBE3814D5BF67769F9A3EAF663CB4F957FE76EED355FFE967F1C381D892F5A2E6720F94A4C02DD15996EDD';
wwv_flow_imp.g_varchar2_table(55) := '139F4BDD269DA437820A992B2DB01046AB5543630B1C3A7C2220F8DCEF4F83679E58026B5FF9293CFBCC7D70CFA2EB813E9BA578AABC7809362309F8901014B79ECE54F937E2845F5DBD36845872E71C88A6E5A7749EC2757E7DE5A731BF112D3FA54D26';
wwv_flow_imp.g_varchar2_table(56) := '2D087B2600422532C30410195E5D769CA5A5A545184357EF5481B7EF3C8471FB8716FDFA15C1BF3DB71496DE732D8CBDAA0C2B7D1A0C1FD607EE9C3709FEFD5FEF87AB278F5023B98824B06DC721A03854C71096EE2AFFE2059343F8EEDD69F9337F866D';
wwv_flow_imp.g_varchar2_table(57) := '3BBE523DF6A531FF341CF31BD0F22B89BA827B0051BC715889CBACB3D9E93201449C03222084C04E788043141797AAEA02BAE43FFFF1AD505E961F32A682FC4C78EC17B7C2D42957AAF769BE800804BA9145AEFC9BF783BEE5A7317F3495DF8BDDFEC77F';
wwv_flow_imp.g_varchar2_table(58) := 'FB0E0E558EA8E9F7EB5BE21FF31B58F92971A733302FC88D4D64083001448617081158E8DC1E6D4520C2A854EF0D0DDADB71268CBB1CC68CD49E77573DE92C2E9703963FFC7D983675A4EA5A71E15BD8B6EB305280BF17A1DCF0A07C72B7BF4EFB60E992';
wwv_flow_imp.g_varchar2_table(59) := '1FCE8668C6FC1467F0989F2AFFF4A963C06170E52759DCEE40EC85E0E24CB8446218B148D022BF4185CCE3897DF6B94E371B3FE28A01944A58E691FF714B404FE0FCF98BB073F7119504A8F26FC2A5BE3ADD985F6EF91746BEC9C78D7AFEF2C9F518BF36';
wwv_flow_imp.g_varchar2_table(60) := 'E1D70FBBFD66557E0288F4A3B36284082467C59DCFDD23C004D03D3621EF04B7321E5C9A0BE93102475A9653BC17E4672BD65ECFA17A0267CF5D80DD7B8F815B9EEDDF0735B5F169F99FF8DD9F61CF7E6D92B25FBF5298864B7D66B4FC0A305D08C0845E';
wwv_flow_imp.g_varchar2_table(61) := '88224B34672B84610288301784086C65820B6184D1C9DE0B744F137E7DFA92EC16C94F704FE0F499F3F0FE47DB022A3FEDF05B1C6DCBFFD45BB06BCF3155A4FE54F9AF1E65C8529F9A68088B3B807C295FC884F0C84EDD22C004D02D34DDDF7038B40D28';
wwv_flow_imp.g_varchar2_table(62) := 'EDED1DDD7B0CF34E61419EEA73D79EE3D0D41C599CA17A021D1D5A1C54F9A35DEA5BFEF43BB067DF71553EAB547E12A8AD4D7B02D0E1D4F284EEB1090F012680F0700AF0E5746A4B7F4D4DD1BDDF5E1F617F5CF6CBC8C8909D6A6A1BE077FFE77DD91EE9';
wwv_flow_imp.g_varchar2_table(63) := 'CFE30FDD1A303148E1A3ADFC1D38C1F64B6CF9832BFFF4A9A3C1CC6E3FE9A418FDABC5F579A2DCE773EF083001F48E51171F0E1D0134366A33F85D3C86E940EBD963476B1FCDD8B9FB2892C08761860EF446243063DA28D991360E45D3F2B77778E15721';
wwv_flow_imp.g_varchar2_table(64) := '5A7EAAFC4258A79BDDD0A8BDB5489F27B2F216FFB18A784C0051E484D3A5F5001A9A9AA288A16B90CB06F6859212ED45979F6DDC0FCF3CFB21D03BF5BAFAEED9E5D19FDF027F5DF310D0C6A19E7D76BD4B2DFF63BF5E0FFA093FEAF65BADF293E44D3A02';
wwv_flow_imp.g_varchar2_table(65) := 'E01E002112B96102881C33D0B7367575DAB6DA28A20A083279C248C8C84857DD366CDA0FFFF8DC475191801A490416AAFC8F62B7FFE0A1AFD55003CAFAC99B7C84B04ECB4FC2D13310B5BAE54D2600422572C304103966E07265AAA16815809ED7571D62';
wwv_flow_imp.g_varchar2_table(66) := 'B0E4E664C2EC99932133538BDF2812F057FEF570F0D02955036AF9AF9972957A6D254B6D6D23F8BCDA1E0C579A869995E4B4BA2C4C0051E490C3E104A76E1EA0BA5A5B6B8F22BA8020440273664D349404B4CA1FD8F25BB1DBAF805555A3F5BC9CAE7410';
wwv_flow_imp.g_varchar2_table(67) := 'C2A1DCB2FCD94A02326A51E6862B2D4B0D497BF9D58B3858B2B332A13B1290C27CF22F5C31BAABFCD4F20B61AD6EBF5EA74B5535EAA53E2F5447B68485001340583075F59496AE23804BD510B803BFABFF485D1412C8CED2D2A1E1C03FAFF8547D6A30D2';
wwv_flow_imp.g_varchar2_table(68) := '3883FDB7B57BE0D1A7A8DB1FD8F25BBDF2D3F8FFD2258D00D274641CAC235FF78C001340CFF8747B57DFEAD0B6DBEA9AF80D039444B3B127307BE644C8D691C0479FEC8178900055FE479E5C8763FEE4AAFC844D55553D7875E37F3D19D37D36E123C004';
wwv_flow_imp.g_varchar2_table(69) := '103E56013E691EC0A59B783A7346FBF26D80C7182FB2B23270627022E4E464AB31C54A024AE5FFEAC869354E9AEDB77ACBAF087BFA6CA56205CA83641AFFAB825BC4C204104346A467E4AAA1CF9CBB001E5DABA4DE8883259E2490EC95DFEBF5C2D9F31A';
wwv_flow_imp.g_varchar2_table(70) := '0164646ADBA8E300B5EDA260028821CBE5C2D739514605F34265750CB1F51C94DE804BC381DCDC1CD563A43D8150957F60797F4896969F14A797A6AACB7F887D7A061300E112AD61028816390C475DCFF474AD429EFAFA1CBA26EE2012B8EEDA899097A7';
wwv_flow_imp.g_varchar2_table(71) := 'A5192E0984AAFC8306F687A993AF0221AC3BDB1F8CE6A96FCEAB4E84BD10C923BB2AB8852C4C00316686DC0BE88CA3AABA16AA6BB5576D773AC7F5949991064402F979DAF0A33712686D73034DF8E9C7FCD4F24F99A4BD5128AE422628B22A5CFBAFA9A9';
wwv_flow_imp.g_varchar2_table(72) := '5363D763AF3A5AD86245D1980062CC95B4F46C703AD3D5588E1ED326D654C7385B32D29104664E807048802AFFC3CBD74070E5BF7AF24810F81F67D1121ADDD163DFA8F1D3E61FC25E75604B5408300144055B60A0CCEC42D5E142E5B7D0D814FB13826A';
wwv_flow_imp.g_varchar2_table(73) := '84DD58D2D3FC2450A07B9700F504FEE189F55051E9EF857C79A4127EF23F5F85E327B4A1C9C0F23248C6CA5FDFD00C9517AB5434B2B28B543B5BA247C0117D500EA9209091990BFA97841C31A0174069CB2470ED042828C8A74BD9EC3F7812FEEB8F57C0';
wwv_flow_imp.g_varchar2_table(74) := 'FD3F7D191E7AF415385F5125BBD38FBFF25F89EDBEA0CBA4325F1DD57A560E671AA4EB5660924A118B09CB0410970C11A0EF059CC175EA783D20D49B78692E17CE098C87B2B2BE015ECF9E0B7CB5D888E14371C22FF9BAFDA4544D5D231299B6F49795A5';
wwv_flow_imp.g_varchar2_table(75) := 'F5B8E87E3218ABCAC80410A79CC9CCCC076A99FCD149B077BFF6F65CBF5BE27E8904A65F3D1AC68F1B09FA65424AB1A8A80066CD9808A3470EA5CB243488E53EED1B04847146565E12EA614D919900E2952FB81C959357AAC6565B5B0FA7BEB9A05E1B61';
wwv_flow_imp.g_varchar2_table(76) := '1936A40C6EBE612ADC76EB7570C39CA930EFB63970FDAC4950DAA7D088E41392C689531550A77B6DBA1FE3E41BC224049C3844CA041007109528E8A194F48C1CE512BE3C741CDA3BB41757AA37126CA1578C15E6E724E5585F0F4D7B47071C3A7C5275A2';
wwv_flow_imp.g_varchar2_table(77) := '713F61AC3AB025660498006286303082ECDC3E00D81B00FCA3878476EE3E8C363E2245809EAEDCB1EB3078BCFE2F250BE10019DB4823B2807F2B8BC00410E7DCA1D580EC9C1235D68BDF56C3D11367D56BB68487C0916367E05BDD23BFD9B925400F6085';
wwv_flow_imp.g_varchar2_table(78) := '179A7D858B001340B84845E02F33AB00D2745B840F1D3E013509DE2118817896F75A55530F87BF3AA1CA49C3AA0C9C64551DD81237049800E206656044B9F97DB1C572C98EF4169F2DDBF7436B6BBB7CCD3FDD23D0DCD2065BB71D503D508F2A272F7089';
wwv_flow_imp.g_varchar2_table(79) := '53BDC996981160028819C2D011D0983537BF1FDEF4CF58D31784366DDD8763DAC02FDAA2073E3A1170BB3D401F33ED702B13A702720BFA8310C95B4C3B55B3EC89914D60D6D0CB2A68ECAA24D1D8D80C5BB67F19B7577A29F1A6C2D9DF4B3A00CDCDDA36';
wwv_flow_imp.g_varchar2_table(80) := 'EA9CBC3EE07265A4827A96D5810920C15943F301193827A02473E95235ECDE774CB9E4732702BBF71D85AA6AED49BFCCAC42E0717F2738093C310124105C25EA1C5C1A4C4BCF562E81BEDEBBF7C009A0A52ED5D1A616C260CFFE638849858A0061A5EF39';
wwv_flow_imp.g_varchar2_table(81) := 'A937D81277049800E20E69E80873F3FB83D3A575674F7D7D06B6ED38043E9FF6718BD02153D79574DF8A43A2AFBFD19E56A42E3F61950A5A27830E4C0006E5921002F20ACA9004D2D5142B2E5C844D5B0FDA726290BEA8B469CB7EA0C7A715409CAE749C';
wwv_flow_imp.g_varchar2_table(82) := 'F42B0321FC13A7C07F0947800920E1106B09D04696FCC272A0C941C5B5AAAA1A3EFD7C1734366A935FCABD543D37A0AE1F6FD88963FE5A5545C284B0218C5447B6241C01268084431C9880C025ADFC8201011B851A7175E093CF77C0E9B38979B578A004';
wwv_flow_imp.g_varchar2_table(83) := 'E65E7D7DA6123EDEB02360B69FC6FC84096163AE74F64B9D09C08C3CC72E6E1EAE6F6764E6A9A97BBD3ED8B5E7D263229000000B5B4944415410ECD8FD55C0472F540F496EF178BDB06DE761D8B3F73048BA790F9AE9CFC3A111202649AE6280F8C972C1';
wwv_flow_imp.g_varchar2_table(84) := '0460624ED10EB79CDC522CFBDA98F7ECB90BF0E1A73BE0C2C51A13258B6FD21595D5F0E1C7DB035EEA21B0279493570A64E29B1AC71609024C0091A09500BF1959F9905F38306072B0A5A505B66CDB075F6C3B002D2D6D90AC7FB4AD77234EF46DA56DD0';
wwv_flow_imp.g_varchar2_table(85) := '6D9A1E34D9975F3410A8F54F56DD52456E26000BE42455880224810CDD862112EBE2C52A78FF936DB06BDF516830E045A394663C4C7D430BECDA7B043EF8781BD0C6277D9C99A823E9EA74A6E99DD96E12024C002601DF25591C03E7E4F6C1DE4079406F';
wwv_flow_imp.g_varchar2_table(86) := '80C6CBA74F9F878F9008366F3B0897AAE3FF11D22EB244E9409F49DF8CBD968F3FDB06A7CF548024697B1C88E4A8D5979FE9475DA34C2229822593904C0016CB2D5A0E2B281A248F8D85C319205DE5C54BB0F18BDDF0C9865D70E2D479686BEF08B86FC6';
wwv_flow_imp.g_varchar2_table(87) := '05C940B27C8CCB7A1B37EF09787537C9433AD0389F74A24D3EE4C6C63A08300158272F0224A1F17161F165402DA6C3E17FAC58F15057DF00FB0F1E8577DFFF02367CB1174E7E53012DADDA185BF197A87353731B9C3C5521A74D32902CF5BAF7F651BA24';
wwv_flow_imp.g_varchar2_table(88) := '33C94E3A902EE4C6C67A083001582F4F548904CE94D398B9B0E432EC11F405EA46AB373B2DD5D5B5B06FFF11F8EB875BE0834FB6C3FE2F4F42E5B73571DD5D484B78B42AB10FE3FE2B8EEB3FF8780BEC3B780428ED4E31D413C948AB1B2433C94E3AA837';
wwv_flow_imp.g_varchar2_table(89) := 'D962390498002C9725A1041238639E07D48DA635737A3966285F4D4DCD70E2E469D8BC751FBCFD97CF6542D8BAE3101C3AF20D9C3D7F49FE6E6143638BFC62127AF65E8983ECF4B212BA47DF3624BF1486C212A9505CB42A7112E36ED13DAEAB84A733C9';
wwv_flow_imp.g_varchar2_table(90) := '9457304096D1BFBF4190B3ED4CB229EC483681ED2E2FED9AA3178D14F5192AF70A5C69590849E8CA468440CF1B1C397A0A76EC3A081B36EE848F3EDD06EF7DB819DE796F23AC7DFB53D9909DDCE81EF921BF1486C2521C9840884300A54DAD3DC94232A5';
wwv_flow_imp.g_varchar2_table(91) := 'A5932C21BCB29365116002B06CD6F42C1875ADA9A5CD2F1C00852583812A208DB5E9C3193D878CFE2E2DDD6564E5CB6915619A9436C940B2441F2B87341301260033D18F53DAF4000D75C169B69D26DD0A8B8910FA43564E893C7470A565827038C34E8D';
wwv_flow_imp.g_varchar2_table(92) := 'FC5218AADC5939C5905BD05F2699029C94CCC92D95BFCB2722882FEC84D9A3E1083001180E79E21374385D584973202BBB501E26E417964351C910282E1D269F89200A70A991DCC9909DDCF47EC89DBAF759D945909E9E030E47E04A44E2B548BE149251';
wwv_flow_imp.g_varchar2_table(93) := '6263084000BF09D322A54360CB4D0441B3F5D4CA93213BB9D13D8B88C9627884219B3C8C2100B76002E022CD084480807018D3681A420046291301BEEC9511B036028E36431A4D4308000C52C6DA39CAD2A53202F1D6CDE549F7C43BCE50F11942004629';
wwv_flow_imp.g_varchar2_table(94) := '134A41766304921101E13066D86C0C0174385A933113586646C02C049C6D293409D83CC46D9F375E9A556238DD9442C0A83A63480FE0CDE577D092067F1933A58A282BA3209080737B679D4940D481511A42009D4956769EF9C40830023D2360585D318C';
wwv_flow_imp.g_varchar2_table(95) := '008400C394EA195BBECB08581E816F8C92D0300290248909C0A85CE574921B01031B4BC30800247124B97385A56704BA229010171FA45E0F0084D807FCC7083002BD2360605D31AC0720F97C4C00BD673DFB6004C0C8BA6218018C18F0E531CC5B1F1A3E';
wwv_flow_imp.g_varchar2_table(96) := '180146A07B045A3AEB4AF73EE278C7300258BE7C39567E713C8EB273548C80A9082422715C2D3BE8AF2B8988BD6B9C8611809CB49078182003C13F8C4037084860681D319400844F6C00FE63041881EE119044EA120078A5BFA0E6121A3E180146A02B02';
wwv_flow_imp.g_varchar2_table(97) := '9237CDF94E57E7C4B918DA0358F56FF3CF61ED3F903875386646C0180412910AD58DD7FF785B4522E2EE2E4E430980841012BC4F67368C00231088801975C3700270081F134060BEF315232023201CF01618FC67380164FB6A36A38EA7D1F0C10830021A';
wwv_flow_imp.g_varchar2_table(98) := '0267CEF72BDEA55D1A63339C0056AE5CEA46D55E46C307239094082448E897362C9F63C87B00F5F21B4E0072E24E7809CF38E781BF7C30028C80C7E9F3FEBB1930984200ABFF753E0D013E3443614E9311B01E02D2BBAFACBCE38C1972994200A4A8037C';
wwv_flow_imp.g_varchar2_table(99) := '4FD3990D236077041C20FD8B5918984600AFAE5848BB023F304B714E97118806810484F9A0B32E2420EADEA3348D00483487241EA6331B46C0AE08089FF32133753795005E7D71DE7E00E96D3301E0B41901F31090DE5EB572EE41F3D207309500487187';
wwv_flow_imp.g_varchar2_table(100) := 'C3F70B3C37A1E18311B00F02029ABD3EE7CFCD56D8740278F5F93B4E08018F990D04A7CF08F486403CEF0B9FF8C59F56DE7E329E71461397E90440427754799F03015F909D0D2360030436AF7A71DE0A2BE869090278F3CD3BBC0EE1BD0F01E1A10082C0';
wwv_flow_imp.g_varchar2_table(101) := '470A232077FD1DF75845434B10008141430109A47BD1EE43C30723908A08F88404775BA1EBAF806B190220815E5BB1602D92C02FC9CE8611B01202F19005E7BA7EBE6AC5FCF5F1882B5E71588A0048292481A741027A56802ED930022982807876D50BF3';
wwv_flow_imp.g_varchar2_table(102) := '4DDBF1D71D88962300123457AA5A8AE78FD0F0C108243D0212C0FAE1FD0FFCCC8A8A589200E891E15C5FFA5C10D23A2B82C6323102E12320BD9DE74B5FB27C39BD163FFC5046F9B4240190F22B577EBF65F50BF31780044FD1351B46C02C04A24D5712F0';
wwv_flow_imp.g_varchar2_table(103) := 'DBD52BE6DF4E6539DA38121DCEB204E0575C48AB5F9CFF184882964DBC7E37FE65042C8F40078058F2DA0BF31FC1B30416FE7358583655B4D52FCEFB4F9F4F9A01208E02FF31029646403AE893A419AB57CC5B6569313B854B0A0220595F5FB9607B7A5B';
wwv_flow_imp.g_varchar2_table(104) := 'FD78B4FF0A0DBD560C4F7C3002964180CAE493B9BEEA49AFBFB8C0F077FB458B42D2100029F8F2CBF7B5AD5E317FB9D72B4683803F931B1B462091088411B7847DFC350E87F72A2C9B8FD3047618612CE325A9084041ED4FFF77DE319C20FC8100B816DD';
wwv_flow_imp.g_varchar2_table(105) := 'E82DC378E2831130160109C4061F48935E5B317F21ED643536F5F8A4969404A0A8BE6AC5FCCDC8BAD70A01D3D0ED1534ED68F8600412890095B155D4F8BCB662DE9CD7572CD89BC8C4121D7752138002CEAA17E66F4322F891E44B1F882B06F48615D31F';
wwv_flow_imp.g_varchar2_table(106) := 'B35464E373CA20700A2BFDC354C6B0AC2DA1C62715344B09025032E2B595DFAFC21583DF63065D0E207D1733EC79BC77160D1F8C40C40860002A3B2F4892B809CBD430ACF4BFA33286EE2973A41401E87365F58A051FAC5A31FFEF31E32E7348623C4E1A';
wwv_flow_imp.g_varchar2_table(107) := 'D24B4736E2B959EF8FED8C808A80002A1B1BF1FA7170382650D941F3E06B2FCE4BD96DE9294B009889EA41EF1EC449C3A73033AFC3732E92C0301C2ACC17423C01F44E4249DA879E0DFD2A2BA6C787790854809CE7D2DB721990C47CAFCF7139950DB98C';
wwv_flow_imp.g_varchar2_table(108) := 'AC98FFE4EAE76FA732619E8406A56C0B0208C61233FA140E15D6AD7A61DEFF5EBD62C1DCD52F2E20B62FC7CC1725695999E96D8E22B7C35BE673382F73BAD2BE838565B890BCA324218D73F8601208C76436D6C380F286F288F20A246938E51DE521E525';
wwv_flow_imp.g_varchar2_table(109) := 'E529E52DE5319A727F9E2F982B978117E7ADFB93055ECF155C4E8DB8B62501F404EC73CFDDD2FEF2CBB7D7BDF9FC1D95AF3F3FF7EC2B7FFCC1D758588EAF7AF18EC3AFBDB0E0C0AB2BE7EF59FDC2EDBBD9580F03CA1BCA23CA2BCA33CA3BCAC337312F29';
wwv_flow_imp.g_varchar2_table(110) := '4F296F7BCA7BFD3DBBD89900EC92D3AC2723100201268010A0B013236017049800EC92D3AC2723100201268010A0B093BD11B093F64C0076CA6DD6951108428009200810BE6404EC840013809D729B756504821060020802842FED8D80DDB46702B05B8E';
wwv_flow_imp.g_varchar2_table(111) := 'B3BE8C800E0126001D186C6504EC86001380DD729CF5650474083001E8C060ABBD11B0A3F64C0076CC75D69911E8448009A013083E310276448009C08EB9CE3A33029D0830017402C1277B236057ED9900EC9AF3AC37238008300120087C300276458009';
wwv_flow_imp.g_varchar2_table(112) := 'C0AE39CF7A33028800130082C087BD11B0B3F64C0076CE7DD6DDF6083001D8BE08300076468009C0CEB9CFBADB1E012600DB17017B036077EDFF3F000000FFFF15183FF9000000064944415403004CEB28F155F0DF8A0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24189755022416085107)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000002B9494441547801EC54DB4E1351145D6D8769A550ACF20018E905143031311A4BC044A362D01FD0C42FF0C137BF415FD5377FC26725E1E2258092989028A1945E';
wwv_flow_imp.g_varchar2_table(2) := 'B8588BD058DAD2765A878E679FA6740AD3CE342121319DCC3EB3CF3E6BEDBDCE9E9C637EFCE4AD729266C6093F4D01CD0E343BD07007E4BF120AF9046C420E9DA7156EE4534C96F30D1FEA06042890B209785D0E8CDFBE8211DF202E5F7273239F629EF3';
wwv_flow_imp.g_varchar2_table(3) := '6D9072BB4C84C2CCD86B508082FD420237862FA0CFDD5D3373BFA707A3BE7EC80C0B181361488094DD85EFDA001CEDF69AC5CB0B1D0C33CCB0C429C7EA7D7505D07FF5B8CEB2E2ADF5F260E3E7367E2C07B1F5FB0FC7BA7BCF605F2ED4E5D0A2AE80422E';
wwv_flow_imp.g_varchar2_table(4) := '857E6F0F616B1A151FF579F0EAC523288ACC71C491A424F7EB0DBA02EC6D5608164BCD1CD1581C3747FB70FFEE2026A6FD282AA5942D82007BABB526AFBC504297671A5F6747E5BFC7587B97FC216C46773892E6BEABBD18BB7511EFA7FCF83417C4B9EE';
wwv_flow_imp.g_varchar2_table(5) := '4EBE46839A4B732DD315009349C593F1F2F9438C5C776179651D54FCC1D810DF3915F7B8AA4F88C9ACE6AAD2A85C5D017B7B95CBA55834E3DDD4326BF7109E3DBD87F13B037CE71FD9CEBD1AC733ADE2AA6A56B9BA025269E9E044537B67E7C398FEBC8A';
wwv_flow_imp.g_varchar2_table(6) := '9EAE76FE9DFD12629753F5CEA902DD02C72240B4B6636D7D8B727273BBBA3039E3C7EB373398FCB002576F178F1F1EC2911844B1ED70F8C85CB703668B8040681BE974F680EC65379EDDEE8056DB09944A67108CC4415C9AD7335D0144166D1DF8FA6D05';
wwv_flow_imp.g_varchar2_table(7) := 'C9544504C5B52C99CA306C00A2CDA1B57C24664800B12CA213730B018422BF68AA69C1489461562130AC2640236858006082ADD589F0461A13338B985FF0B3AB770DDF9722ACA81F13D38B886C663886B030F83420A0945168B141B43A21C9A7B0933021';
wwv_flow_imp.g_varchar2_table(8) := '9E3423CF7CD1E68420E8DF7CA52C95B1610115EAF1784D01CD0EFCFF1DD03B2BFF000000FFFFEDC55CC300000006494441540300DF2F2B1090832E710000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24189754188573085105)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECBD679424597A9EF7466656DACAF2AE7D4F77CFB4F77E667667B170120FA51F382001ECC21EFE10245112B1BB8024EE02E2C12EA043EC0284';
wwv_flow_imp.g_varchar2_table(2) := '20898240520075B04BFD1009F11CF0688175E3A7BDF7DE96F726BDE1FDA2BA7BDA5498CC4A13E6CDAEE8CA8A7BE3DEEF7B6E44DCF79AB811F8C2AFFFDB323732E039C07380E700CF019E03FE3A0702E0870448800448800448C06704000A00DF15391D26';
wwv_flow_imp.g_varchar2_table(3) := '011220011220010A009E0324400224400224E03B02E2307B0084023712200112200112F019010A009F1538DD250112200112F03B8145FF29001639F07F12200112200112F015010A005F15379D250112200112F03B81A7FE53003C25C1DF244002244002';
wwv_flow_imp.g_varchar2_table(4) := '24E0230214003E2A6CBA4A0224400224E077029FFA4F01F0290B7E2301122001122001DF10A000F04D51D351122001122001BF1378DE7F0A80E769F03B09900009900009F8840005804F0A9A6E920009900009F89DC08BFE5300BCC8837F910009900009';
wwv_flow_imp.g_varchar2_table(5) := '90802F085000F8A298E924099000099080DF09BCEC3F05C0CB44F83709900009900009F8800005800F0A992E920009900009F89DC0ABFE5300BCCA847B48800448800448C0F30428003C5FC474900448800448C0EF0496F29F0260292ADC470224400224';
wwv_flow_imp.g_varchar2_table(6) := '40021E274001E0F102A67B2440022440027E27B0B4FF14004B73E15E12200112200112F034010A004F172F9D230112200112F03B0123FF29008CC8703F099000099000097898000580870B97AE910009900009F89D80B1FF1400C66C1842022440022440';
wwv_flow_imp.g_varchar2_table(7) := '029E254001E0D9A2A5632440022440027E2760E63F0580191D8691000990000990804709500078B460E916099000099080DF0998FB4F0160CE87A124400224400224E0490214009E2C563A450224400224E0770256FE5300581162380990000990000978';
wwv_flow_imp.g_varchar2_table(8) := '90000580070B952E910009900009F89D80B5FF1400D68C1883044880044880043C478002C073454A87488004488004FC4EC08EFF14007628310E09900009900009788C000580C70A94EE900009900009F89D803DFF2900EC71622C12200112200112F014';
wwv_flow_imp.g_varchar2_table(9) := '010A004F15279D210112200112F03B01BBFE5300D825C57824400224400224E0210214001E2A4CBA420224400224E07702F6FDA700B0CF8A3149800448800448C0330428003C539474840448800448C0EF042AF19F02A0125A8C4B022440022440021E21';
wwv_flow_imp.g_varchar2_table(10) := '4001E09182A41B2440022440027E275099FF140095F1626C12200112200112F004010A004F14239D200112200112F03B814AFDA700A89418E393000990000990800708500078A010E902099000099080DF0954EE3F0540E5CC780409900009900009B89E';
wwv_flow_imp.g_varchar2_table(11) := '000580EB8B900E900009900009F89D4035FE530054438DC79000099000099080CB095000B8BC00693E099000099080DF0954E73F054075DC781409900009900009B89A000580AB8B8FC6930009900009F89D40B5FE5300544B8EC791000990000990808B';
wwv_flow_imp.g_varchar2_table(12) := '095000B8B8F0683A099000099080DF0954EF3F0540F5EC782409900009900009B8960005806B8B8E86930009900009F89DC072FCA700580E3D1E4B022440022440022E254001E0D282A3D92440022440027E27B03CFF290096C78F479300099000099080';
wwv_flow_imp.g_varchar2_table(13) := '2B095000B8B2D86834099000099080DF092CD77F0A80E512E4F124400224400224E0420214002E2C349A4C0224400224E07702CBF79F0260F90C990209900009900009B88E000580EB8A8C06930009900009F89D402DFCA700A80545A641022440022440';
wwv_flow_imp.g_varchar2_table(14) := '022E234001E0B202A3B92440022440027E27501BFF29006AC391A99000099000099080AB085000B8AAB8682C099000099080DF09D4CA7F0A805A91643A24400224400224E0220214002E2A2C9A4A0224400224E07702B5F39F02A0762C99120990000990';
wwv_flow_imp.g_varchar2_table(15) := '0009B8860005806B8A8A86920009900009F89D402DFDA700A8254DA645022440022440022E214001E09282A2992440022440027E27505BFF29006ACB93A991000990000990802B085000B8A2986824099000099080DF09D4DA7F0A805A13657A24400224';
wwv_flow_imp.g_varchar2_table(16) := '400224E0020214002E28249A480224400224E07702B5F79F02A0F64C992209900009900009389E000580E38B8806920009900009F89D403DFCA700A80755A649022440022440020E274001E0F002A2792440022440027E27501FFF2900EAC395A9920009';
wwv_flow_imp.g_varchar2_table(17) := '9000099080A309500038BA78681C099000099080DF09D4CB7F0A807A9165BA24400224400224E0600214000E2E1C9A460224400224E07702F5F39F02A07E6C9932099000099000093896000580638B8686910009900009F89D403DFDA700A8275DA64D02';
wwv_flow_imp.g_varchar2_table(18) := '2440022440020E254001E0D082A1592440022440027E27505FFF2900EACB97A993000990000990802309500038B2586814099000099080DF09D4DB7F0A807A1366FA24400224400224E0400214000E2C149A440224400224E07702F5F79F02A0FE8C9903';
wwv_flow_imp.g_varchar2_table(19) := '09900009900009388E000580E38A8406910009900009F89D4023FCA700680465E641022440022440020E234001E0B002A1392440022440027E27D018FF29001AC399B99000099000099080A308500038AA38680C099000099080DF0934CA7F0A80469166';
wwv_flow_imp.g_varchar2_table(20) := '3E24400224400224E0200214000E2A0C9A420224400224E077028DF39F02A071AC9913099000099000093886000580638A8286900009900009F89D4023FDA70068246DE645022440022440020E214001E09082A0192440022440027E27D058FF29001ACB';
wwv_flow_imp.g_varchar2_table(21) := '9BB991000990000990802308500038A2186804099000099080DF0934DA7F0A804613677E24400224400224E0000214000E28049A400224400224E077028DF79F02A0F1CC992309900009900009349D000540D38B8006900009900009F89D4033FCA70068';
wwv_flow_imp.g_varchar2_table(22) := '0675E649022440022440024D264001D0E40260F62440022440027E27D01CFF29009AC39DB992000990000990405309500034153F33270112200112F03B8166F94F01D02CF2CC97044880044880049A488002A089F09935099000099080DF0934CF7F0A80';
wwv_flow_imp.g_varchar2_table(23) := 'E6B167CE24400224400224D0340214004D43CF8C498004488004FC4EA099FE530034933EF326011220011220812611A000681278664B0224400224E07702CDF59F02A0B9FC993B09900009900009348500054053B03353122001122001BF1368B6FF1400';
wwv_flow_imp.g_varchar2_table(24) := 'CD2E01E64F02CB24502E9750286491CB2D209B9943263D83F4C22452F3E358981BC5FCEC08E66686303BFD1833530F313DF90053E37731397E47DFE4BBEC9330892371E5183956D290B4244D495BF228A8BCCA2ACF659ACDC34980049A4C8002A0C905C0';
wwv_flow_imp.g_varchar2_table(25) := 'EC49C08840B95C46B95444B19847219F413E97422E3B8F4C6A1AA98509BD7297CA7A6E7A100BAA924FCD8D432A6CD9D2A9293CABB4D53172ACA4512CE45052E995A50257E9436DF25DF64998C491B8928F54F89286A42569EA9BCA43F2923C25EF052530';
wwv_flow_imp.g_varchar2_table(26) := '524A6C48BC5C7601F97C5A1723929ED85E56E91BF9C7FD24E06F02CDF79E02A0F965400B48E039026548459CCDCC62617EEC59CB7D5655F252E14ACB5C2AFF8C120159D5DA97CABAA05AE422124AA582AACF4BCFA555DBAF65251A240FC94BF294BCC586';
wwv_flow_imp.g_varchar2_table(27) := '8C121B29D5DB303F3B0C1106B3D2D3A036B17741F99055BE1495F000CAB53588A99100092C8B0005C0B2F0F16012581E01A950A5229556B454F25313F73133FD080B7363C8A90ABEA02A776949BBAAF254AD7EB1596C171FC417F1497C9B9B19445A0906';
wwv_flow_imp.g_varchar2_table(28) := 'F1597C5F1E3D1E4D02EE25E004CB29009C500AB4C13704A4152D15A3B48AA5753CAFBAEE6593567441759F4BC5A99AF1DEE3F14414E473697D7E82F82C9B301016C244D878CF717A4402CE254001E0DCB2A1651E215056955F4E8DC34B853733F910B353';
wwv_flow_imp.g_varchar2_table(29) := '8B2DFC6C7A561FDB2FABAE758FB86ADB0DF1B990CF4018480FC1AC62226C84512EBBA0D2E1708182C01FCF127086631400CE28075AE13102D292CFE752989F1BC5F4E47DFD774E8980921AA7F798AB357347D808A3F9B9114C4F3CD09909436159B34C98';
wwv_flow_imp.g_varchar2_table(30) := '100990C033021400CF50F00B092C9740194535669F494D634EEFDA1FD6C7F1F50A4CF5022C3775EBE33540D3D44FE0D52D1084F6640B04436809B520DC12D6B7969616C8BEA7E1FA6FEDC53454827ADAEA3FD4FDA358E962203387799958A85866D23390';
wwv_flow_imp.g_varchar2_table(31) := 'C987AE9A0B517750CCC0AD049C6277C02986D00E12702B8152B1A03F723733F90833AA2B5B66E9EBE3F9AA22ABAF4F1A62B1187A7ABAB17AF56ABCFEFA466CDFB605BB766EC3BEBD3B71F0C06E1C3DB20FEF7CE6203EFFD983F8F1CF1DC64F7DFE88BEFD';
wwv_flow_imp.g_varchar2_table(32) := 'C4E70FE3C77FECD34DF6FFA40A93389F53F13FFBF641BC75743F0E1DDC83FDFB7661CFAE1DD8B6750B366EDC8055AB56A1BBBB1BF1445CB9A7A9AD7E3F65C55058A6E6C73133F9406D8F74D6C2BC7EB9326512F007010A007F9433BDAC3181B21AB797EE';
wwv_flow_imp.g_varchar2_table(33) := 'E985F9317D819DD4FC846AA1E66A9C0B100A851055957CB2B55555BA5DAAF25D89D7376DC0EE5DDB70F4F01E5541EFC4FE3D9BB17FF746ECDAB6165B36ADC0A6D7FAB07E4D37D6ACECC48ABE36747726D0D11E477B328AD64404897818F1986C2DEA770B';
wwv_flow_imp.g_varchar2_table(34) := '12EABBEC4BAA3089D3D511474F5702FDBD49AC5ED18175ABBBB0717D2FB6BEBE027B76ACC3A17DAFEB791EDCB703470EEDC6EEDDDBF0C61B1BB16AE50A747676A22D99442C1AD56D478D3FC5620EC27A76FA31169428C8CBC449551635CE86C991401D09';
wwv_flow_imp.g_varchar2_table(35) := '3827E980734CA12524E07C0265D5229571EAD927CFE567D3B328E9E3FAB59BB4160EB760E58A1EECD9FD063EFBD66EFCD48FEDC74FFDF8417CEEED3D387240B5F0B7AF5795FC00560E74A2A7B35555EA5155D9061B062F100820D91A5522A115AB567461';
wwv_flow_imp.g_varchar2_table(36) := 'D3FA01ECDCBA0E470E6E553D0D7BF1939F3F809F509BD8BE6BC7EBE8EFEB56430E21D4EE53D69967D5B0C09C9483DAA44C3CF9F444EDA0312512788540E0953DDC410224F00A0159D92EBD30A9BAA01FA871E911C858FF2B91AAD8110A0654EBBC0DEBD7';
wwv_flow_imp.g_varchar2_table(37) := 'AEC2DE3D5BF113AA5BFE3FF9C9375565BA53B5BA57A3B3A31D2D6AAC1ED0E09E8FA6CF2D10DB5FDFB8066F1DD9859F563EBDF3F601ECDEB9056BD7AC447B5B12B5FAC82384F3B323989E7AA8AF3150524332B54A9BE99040AD093829BD80938CA12D24E0';
wwv_flow_imp.g_varchar2_table(38) := '3402C5424EEF6A9E9D195AAC5CF4D67EF55606021AA291A86A15F760EB964DAA0B7F97EA46DFA1C6ECDFC086752B54C598404B28084D7353850FD38FA669888443E8E96EC3A60D2BB16FCFEB387C480D1F1CDE8DCD9B37EA73182291C8B27D7E2AD26667';
wwv_flow_imp.g_varchar2_table(39) := '06F5322BAAE10253C31848023E2710F0B9FF749F0496245052ADC8941A6396497DD2D52C95CB92116DEED4B4000606FA71F8E06ED51A3E82B78FEEC2B6CD6BB1A2BF4B8DC947A1A97F3693727DB46020886422865503DDD8B1651DDE51C31C3FFDE34770';
wwv_flow_imp.g_varchar2_table(40) := 'E8C02EF4F7F74353ACB08C8F94959499949DF4DA944AC565A4C64349A096049C95160580B3CA83D6349540597F998D7427CF4C3DD0679B57FFD89986703882952B06B07FDF0EFC9D9F7E136F1EDE8695035D906EFFA6BAE9C0CC5B5A8258BDB25B0D176C';
wwv_flow_imp.g_varchar2_table(41) := '833C8D20931CFB95600AB784ABB7B65CD67B6D66261FE8C336857C46A555BBB91A2A31FE9080AB09045C6D3D8D27811A112814B2989F1BC3FCCC3064425959551ED5241D0804D0DEDE8137DED880A38777E1E0FE2D58BFA64F75FB87A1A97FD5A4E9A763';
wwv_flow_imp.g_varchar2_table(42) := '84914C30DCF4DA000EEFDF8A238AA13CF5104FB442536CAB61512E97F4329D9B1DD6DFB120D98CE8A40000100049444154655D4D3A3C8604964BC069C7530038AD44684F43099454F7F0FCDCA8BE3CAFBCB8462A8B6A0C08B744B17EFD3A7CE6CDFDF8F1';
wwv_flow_imp.g_varchar2_table(43) := '77F6EAB3E27BBA926CED5703F3C9312DA1007ABBDBB06BFB7AFCD4E70FE2ED23FBB066CD5A84429127312AFB250B32653373AAAC171F21ACB6AC2BCB95B149C0B90428009C5B36B4AC8E04CAAA859F79F2189954FCD564A5A9B1EA9E9E1E1CD8B70B3FF9';
wwv_flow_imp.g_varchar2_table(44) := 'E307F567F17BBA93D034AD9AE4788C09816040435F6F1B0EEDDB84FFF4A70E63FFDE9DE8EEEE56ACABB98595217304E4514E1104722E801F12A83B01E76550CDD5E33C2F6811095440A058CC43C6F953552EDE13509551676717F6EED9862307B763DD9A';
wwv_flow_imp.g_varchar2_table(45) := '1ED5C5DF5281058CBA1C02E19610D6AFEDC59143DB9510D88E8E8E4E25042A175DF228E7821AF659503D40A562613926F158127025010A0057161B8DAE868074014BA53F3BF508F95CE56F9CD30241F4F6F6E3F0C1BDF8DC6776E3B5B57D888483D598C2';
wwv_flow_imp.g_varchar2_table(46) := '636A40201A0E29F1D58B1FFBEC1EBD4CBABBFB20655459D2657D7EC08CAC21B0308972B954D9E18C4D02360938311A0580134B8536D59C8074F5CE4C3F46263D5DF14D3E146AC1BA756BF1CEDBFBF1F6D16D5839D08180A6D5DC4626581D01298B552B3A';
wwv_flow_imp.g_varchar2_table(47) := '54F9ECC0DB6FCA3C813508062BEB91918A3F9D9AD2E707C824D0EA2CE15124E02E021400EE2A2F5A5B2101B9B12F3CEBE6CD5774B4BC216FCD9AD578F3C81EECDFB309DD9DADACF82B22D8D8C89ACAAEAF3BA9CFC578EBCDBDE8EF1F402050D92DAE58CC';
wwv_flow_imp.g_varchar2_table(48) := '3D191E1AAF5828AAECF9430206049CB9BBB2ABC3993ED02A125892402EBBA0B7E8B299D925C38D760602217475F5E1E8E1BD38B4EF0DF4AA4A452A17A3F8DCEF2C02C16000BD5DAD78FBC83625DE0EA0B3B3F2A1814C7A467FC9939C43CEF28ED69040ED';
wwv_flow_imp.g_varchar2_table(49) := '085000D48E255372080169F54B77EEC2DC28A44567DB2CD5AD9F4C7660DFDE6DF8CC9BDB30D09BB47D28233A93407F6FAB1A1AD88EDD3BB72291685346DA9772457D19E8316452950F1BA98CF84302CF0838F50B0580534B86765545407FAE7F7604B204';
wwv_flow_imp.g_varchar2_table(50) := 'AC0801BB8904D538FFA68D1BF1F6D19D58B7BA0721D58AB47B2CE3399B4030A061E37AE9D1D9890D1B3640E674D8B5589F38BA30A10F0BC8B965F738C623013710A000704329D1465B04A4BB76569FE19FB2155F2249777F5FFF0ABC75642F766F5F8B78';
wwv_flow_imp.g_varchar2_table(51) := 'ACB2C9639206377710684F46B077E73A35B4B3075D153E3190CFA5D470D223C86F77784B2B9D43C0B996500038B76C68995D02E5C535DFE5D9FE52056FEB6B6B6BC7817DDBF1D6E12DE8ED6EB59B1BE3B99C405F4F129F55433CFBF7EE406BAB0C0BD873';
wwv_flow_imp.g_varchar2_table(52) := '48CE2D594E588604AA7F4784BDBC188B041A418002A011949947DD08148B79C8EB5FA5CBDFEE4D391C89E08DD75F57ADFE5D58B3AA1B0135F65F370399B02309040301AC5BDD8DCFBEB5076FBCF1861A1608DBB35389CD941A12989B198608027B073196';
wwv_flow_imp.g_varchar2_table(53) := '9F0938D9770A0027970E6D332590CBCE636E66088B6F79338DFA24504377772F8E1CDA859DDBD6B0BBFF09153FFF8A4543D8B975B57E4EB477740336C5A00C05CC4D0F724800FCB8990005809B4BCFC7B6CB635A0B736328A91E003B18342D804D9B5EC3';
wwv_flow_imp.g_varchar2_table(54) := '67DEDC8EDEAEA49D4318C74704FA7BDBF0CE5B3BB169E36BD0D4B962C775E97D92612711A276E2338E1F0938DB670A0067970FAD5B828074C1A6E6ED2FD4124FB462FFBE5D90B7CA05033CE59740CA5D8A80BC7D70E7B67538786037A2B184DA63FD532E';
wwv_flow_imp.g_varchar2_table(55) := '97F42704D2A929EBC88C41020E23C0BBA1C30A84E6981390567F26356D1EE969A8EACEEDECEAC6D1433BD5786F17EC3F01FE3401FEF61B01990FB26665A77ECEB4777601EA1C828D4F7A61120B4A94DA88CA283E22E0745729009C5E42B44F27502E97F5';
wwv_flow_imp.g_varchar2_table(56) := 'F17EBBABFA69AA1B77F3EB9BF0B9B777A1A32DA6A7C1FF48C02E81AE8E38DE79731736BFBE119A664F3A66D3337A6F80DD3C188F049A4D8002A0D925C0FC2D09C858AB4CF693895796915584783C89A347F661FBD6D59CE1AF78F0A73A023224B07DCB1A';
wwv_flow_imp.g_varchar2_table(57) := '357CB41B099B8F0BCA7C003957F9844075CCBD7594F3BDA100707E19F9DA42598E757E7618857CDA16879E9E3EBCAD5A6E2BFADAA0A97FB60E6224123020A0699A3E7C74F8C076C8B96510ED85DD2254E5314139775F08E01F24E0300214000E2B109AF3';
wwv_flow_imp.g_varchar2_table(58) := '2901B991CA33FE766FA41B376EC05B47B62199887C9A08BF91400D0874B6C720AF825EB366ADADD48A85ACBE3E453E674FB8DA4A94915C45C00DC65200B8A1947C68A33CE6373F370A598BDDCA7D2D10C0E6373661E7D6B55CC3DF0A16C3AB26100C0470';
wwv_flow_imp.g_varchar2_table(59) := '70EF46BCF1C64640F50CC0E223E7EEC2DC08B299398B980C2681E610A000680E77E66A42402AFFD4C284ADCA3FA06ECA3BB76F56E3FD6B21AF813549964124B06C029AA629A1B90EDBB6BEA1D2D2D466FE532A15919A1FA30830C7E4C15077B84401E08E';
wwv_flow_imp.g_varchar2_table(60) := '72F28D95F2885F6A7E0228972D7D0EB5B4E0F0C1DD787DC30A58DF8A2D93630412B04D60EBEBAB7070FF2EC8396875903CC1B2A04480085BABB80C27814612A00068246DE6654A406650A7F50555AC2BFF442281378FECC6CA814ED334194802F522B076';
wwv_flow_imp.g_varchar2_table(61) := '75370EEEDB81583C669D8512B4726EE7B20BD67119C3F504DCE20005805B4ACAE376E6F369C8223FE572C9D2D3B6B6561C3EB013BD5D6D9671198104EA494004A89C8BB168DC329BC53901A328E43396711981041A418002A0119499872981BC54FEB3A3';
wwv_flow_imp.g_varchar2_table(62) := 'AAD7DFBAF2EFECECC2DB47F7A0B3C3FA866B9A290349A04604BA3B5BF1CE67D439A9CE4DAB2445E0CECF291150C85A4565B86B09B8C7700A00F79495272D2D150B48CD8DA3542A58FAB762A0179F7D6B2762D1B0655C462081461248C4A33874602BE41C';
wwv_flow_imp.g_varchar2_table(63) := 'B5CA575E60B5202FB22A15ADA2329C04EA4A8002A0AE7899B81981B21A179555D38AC59C59343D4C6EAC870E6C432818D4FFE67F24E03402ADF108F6EFDD8ABEDE1E4BD3649D0039F701EBF92E96893182A308B8C9180A00379596876C2DABB17E59E1CF';
wwv_flow_imp.g_varchar2_table(64) := '4EE52FDDFEACFC3D54F81E7625120EE1E8A16DE8E9E9B6F45244C0FCEC88ADA12FCBC4188104AA2040015005341EB27C0272E3CBE7529609B5B72771F4305BFE96A018C1310442A110F6EE7E031DEDD69354E5A900190E708CF134649904DC75380580BB';
wwv_flow_imp.g_varchar2_table(65) := 'CACB13D62ECC8DC24EE59F4CB6E2D0FE1D884538E6EF8982F791136DAD31EC53C301D168C4D2EB5C761EA9F971CB788C4002B5264001506BA24CCF9480ACF0676769D4482482C307B6A32D69E3196BD31C194802CD21D0D99EC091433B110AB5581A208B';
wwv_flow_imp.g_varchar2_table(66) := '04C93A01961119C1D104DC661C0580DB4ACCC5F6E6B20BC8A4662C3D68098770F8D00EB4B7252CE332020938994077671BF6EFDBAE4480F5E4D5746ACA56CF9893FDA56DEE224001E0AEF272ADB5C5621E0BF363CA7EF359CFA150107B766E456F57BB8A';
wwv_flow_imp.g_varchar2_table(67) := 'CB1F12703F81D52BBAB07BD75640D360FA2997F5C5B0EC3C126B9A0E039B44C07DD95200B8AFCC5C67B1CCF84F2F4C425642B3327ED78ECD58BBBAD72A1AC349C05504D6AFE9C3DE5D5B2C6D96CA3FBD3085B2120396911981049649800260990079B835';
wwv_flow_imp.g_varchar2_table(68) := '0119DFCC65E72D236EDBBA09EBD7F65BC66304127023810DEB5760E386F596A66733B390CD322223388A801B8DA1007063A9B9C8E67C2EADC6FDA72D2DEEEBEFC3E64D6B542FA94537A9654A8C4002CE25B063EB7AAC5CB1C2D240990F502C582F906599';
wwv_flow_imp.g_varchar2_table(69) := '1023908009010A0013380C5A1E01E9CE9447FECA65F335FEE38924F6ED7C1D81002BFFE511E7D14E27100A05B073C706446371535365B84CDE1920BF4D2332D02104DC690605803BCBCD1556A7E627ACD7F8D734C8A2298984F5F3D2AE709A4692800501';
wwv_flow_imp.g_varchar2_table(70) := '593278EFEE2DAAB7CBFCF62B2B05A6525316A9319804AA27607E06569F2E8FF439814C6A1AB9EC8205050D5B376FC4406FBB453C069380B708ACECEFC086D7D6583A257301640E8D654446682A01B7664E01E0D69273B0DDF2C85F3A2DE3FEE68FFC7577';
wwv_flow_imp.g_varchar2_table(71) := '772A01607D1374B0AB348D04AA26B063DB7A747777991F5F2EEB73686438CD3C224349A0720214009533E311A604CAFAB2A6566397ADADAD38B057758342334D8D8124E05502F266CB7DBB37231C361FFE92CA5F86D3F8E640A79E09EEB58B02C0BD65E7';
wwv_flow_imp.g_varchar2_table(72) := '48CBB3E939CBD5CC028120766C7F1DAD89A8237DA05124D02802B2D4F581BDDBA005CC6FC5B9EC3CB299B94699C57C7C42C0FCACF30904BA591B02D25249A7AD262D69D8FCC66B5835D0599B4C990A09B89CC00A752DBCB6CE7A282C9D9A42A95474B9B7';
wwv_flow_imp.g_varchar2_table(73) := 'DE33DFCD1E5100B8B9F41C667B3A358D52B1606A555F5F0FB6BE617DB3033F24E02302DBB7AE477F5FAFA9C7726D65D435661A8981245001010A800A6031AA3101B9396533B3C61154482C16C5CE6DAF41D338EEAF70F087049E1108B704B165F33AB484';
wwv_flow_imp.g_varchar2_table(74) := '5B9EED5BEA8B5C63A592B9C85EEA38EEAB170177A74B01E0EEF27384F5B2D0CFC2FC2850369FF5BF69E33A74B4B73AC2661A41024E23D0D3D5862D6F6C30354BBFD6E6C6D5A5667EAD9926C2401278428002E00908FEAA9E40363D0B59F2D72C859EAE0E';
wwv_flow_imp.g_varchar2_table(75) := 'AC5F3B007E4880048C096CDAB012C964D238820AC9E752C865392150A168FA8FDB0DA000707B0936D9FE52A9888C45D7BFA605B06DDB0648376793CD65F624E0680201353CB6E58DF508983E15504646896EAB476D1DED288D7304010A004714837B8D48';
wwv_flow_imp.g_varchar2_table(76) := '2D4CA054CC9B3AB06A653F7ABB3B4CE3309004486091C09AD53DE8EBED5EFCC3E07F59267871B12D8308DCDD0002EECF8202C0FD65D8340F0AF90C7216CF26B7B484B07DEB6B4DB391199380DB0868D0B043F5980582E6B7E74C6A068542D66DEED15E07';
wwv_flow_imp.g_varchar2_table(77) := '11303FC31C64284D71168172B98C74CAEA997F60D386F55CF0C75945E7396B0AC522E6E6D3181C9EC4CDDB8F71E9CA5D9C397F03274E5FC1C9335770F6C20D5CBE7A0FB7EE3EC6D0C82466E753AAE274F6F3F4ED6D096CDFB2C9A2ACCAC8A86B50AE458B';
wwv_flow_imp.g_varchar2_table(78) := '880CAE03012F244901E085526C820FF9DC02F2F9B469CE3DDD9D787DD32AD3380C24816A09140A79DCB93B8893A7AFE187EF9FC227C7CFE1C2A5EBB87EF32EEEDE7B84878F86F1E0E1B08AF308D76EDCC1F90BD7F1F1B17378EFFD333871E69A8A33844C';
wwv_flow_imp.g_varchar2_table(79) := '465AD0CE9C51BF61FD0A241209533CF95C1A058BEBD0340106FA9A000580AF8BBF7AE733E919D3C7FE342D80AD5BD6A32514AC3E131E49024B10989D4BE1DCC5DBF8EEF74FA8D6FD350C0E8DA84AD07C1ECAF3C9E4F2390CA963CE9CBF8ABFFDE1099CBB';
wwv_flow_imp.g_varchar2_table(80) := '741BA974E6F9288EF81E52D7CEF6AD1B60B64C70B95C42262D2FDE7284C93E32C21BAE520078A31C1BEAC562ABC3FC86B97AD5007A7B38F1AFA105E3F1CC0A85226EDE7984F73F3A8BDB77EE239B95D6FBF29CCEE7F3B87DFB01DEFDE0B43E445028386B';
wwv_flow_imp.g_varchar2_table(81) := '919D35AB7AB16AE580A993F95C06C542CE340E034960290214004B51E13E130265CB16474B38841DB2E21F349374184402F609647379359E7F15172EDEA849C5FF72CEE974561F223873FE2632596755A69B37AD45A8C5AC27AD6C6B3ECECB3EF3EFEA09';
wwv_flow_imp.g_varchar2_table(82) := '78E5480A00AF946483FC28E4B3C8E752A6B96D7A6D35E2B188691C0692805D0293D3F378578DDB0F0E8DDA3DA4EA780F1F0DE1BD0FCF616A66BEEA346A7D607B7B0CAFAD5D699A6C2EBB80029F083065C4C057095000BCCA847B4C086464ECDF243C1A8D';
wwv_flow_imp.g_varchar2_table(83) := '60F5AA7E93180C2201FB048647A670FCC405CC2F2CD83F689931E7E7E7F1F127E73039E58CD5F634D593B6E1B52D82FEC30000100049444154550806CC7B01AC1EC95D26161EFE8C8077BE500078A72CEBEE49219F41DE62C6F19AD5FD684B9ACF5CAEBB';
wwv_flow_imp.g_varchar2_table(84) := 'A1CCC0130446276670EACCE52A26E86980A6A91FD9D42D4E7D573B50C94786014E9FBB8605353450C971F58ADB9A88636085F9DB02A517A0C85E807A158127D355578727FDA2537520204BFE9A2D3FAA05346C58B7A20E393349BF11181E9BD65BE1D99C';
wwv_flow_imp.g_varchar2_table(85) := 'FDF1F8D5AB7BF185BFFF0EBEF58D5FC29FFFEFBF8EBFFACB7FA4B6FF4EFFFECD6FFC227EFE673F8B552B7B6CA39C9D9DC3E933D7502C966C1F53CF881B5F5B8960D0B817A0542A40AED17ADAC0B4012F31A000F05269D6D117B9B9E4B3E6E3A22BFA7B91';
wwv_flow_imp.g_varchar2_table(86) := '688DD7D10A26ED070283C353387DFA92AA78ED2CD6A3619D1A1FFFFDDFF922FEC51FFF2A7EE9EF1FC2F62DFD18E86B452412D237F9BE63CB007EE5E70FE35FFEC9AFE1EB5FFB05ACB1394C35363E896B371F39027B4F773BFAFBCC9708CE65E66126D21D';
wwv_flow_imp.g_varchar2_table(87) := 'E1088D700C010A00C71485B30DC966E6502E1B2F981250ADFFCD6FAC83EA7475B623B4CED1044655CBFFCCB92B902E784B4355D7FE3FF8959FC49FFED117B177D74ACBE84F231CD8B31A7FF6BFFC327EE50B3FA176696A33FB29E3C6CDBB985F58FE2387';
wwv_flow_imp.g_varchar2_table(88) := '66B9D809D3D4D5B57EDD4A689A6618BD5C2E216B21D40D0F66800D02DE8A4201E0ADF2AC8B37F2B29F6C7AD634ED9EEE0E7475244DE3309004CC088C8C4DE1E313175405665DD976B427F0CF7EFF97F1B3FFD96EB3244DC37EFE67F6E20F7EF78B686F33';
wwv_flow_imp.g_varchar2_table(89) := 'EFB52A958AB87EEB81695A8D0AECED6947B7EA0930CB2F939E41490D0798C561180908010A00A1C0CD94402E97B2BCA1BCB67E95691A0C2401330283C3936ABCFD2A8A3616E291CAFF5BBFF78BD8F27A9F5992B6C2766E5B816FFCF6CFA1C5F4397BE82B';
wwv_flow_imp.g_varchar2_table(90) := '074ECD983FFE6A2BC365460A0583787DE35AD35444B05B3DAA6B9A00030D09782D8002C06B255A077FAC6E26322E39D0D755879C99A41F0848CBFFECF96B4867CC579714169D1DAD90CA7FD5409BFC59936DD36B3DF847FFD5DF354D2B9BCDE1E1C361D3';
wwv_flow_imp.g_varchar2_table(91) := '388D0AECEFEDB4F18E80E68B9546F1603ED513A000A89E9D2F8E94C54564337376DDDA1508854266511846024B1218199DC2B1139790B151F94BCBFF9B5FFF226A59F93F35EAF39F79033B77AC7FFAE792BF1F0D8E2CB9BFD13BE549800D163D6E857C56';
wwv_flow_imp.g_varchar2_table(92) := 'F5A6D87F82A2D13EB8333FEF594D01E0BD32ADA947B9EC3CCC66154BC5CF35FF6B8ADC37890D0E4DE0D4D9AB2814AC5FE42395FFB7BEF18B58B5A2762DFF9741FF17BFFAF99777BDF077369B75CCBA006B56F7221A09BF60DFF37F944A45E4728D5B3CE9';
wwv_flow_imp.g_varchar2_table(93) := 'F9BCF9DD3D042800DC53568DB7B45C462E6B7E1359B37A40DD885A1A6F1B7374358161D5F23F77F1BAED96FFB7BEA15AFE75ACFC05E6C6F5DDD8BAD9787CBD542A636CDC196FDE8B4523E8EDEB11B30D36B976E5B15DE327770C0EE46E03025EDC4D01E0';
wwv_flow_imp.g_varchar2_table(94) := 'C552AD914F85620E32A1C828B9402080756BE44D65C68F25191DCBFDFE252063FEC74F5D423A6D3DE6BFD8F297CABFBD21C00EEDDF649A8F2C0F5C2C396361A0B54A7C6B9AF1B5572CE4502C3AEBED86A67019D8700214000D47EE9E0CF316ADFF643281';
wwv_flow_imp.g_varchar2_table(95) := 'EEAEA47B1CA2A54D27A077FB9F51DDFE79BBDDFE8DABFC05CEA60D664F1694914E65203D0112B7D99B4C88EC6837BFFE726A08AFD9767A237F6F7A11F0A65BF46AB9044AA5821A43349F49DCD7D3A9B2316E81A840FE90C03302C32393A8BCDBBF312DFF';
wwv_flow_imp.g_varchar2_table(96) := 'A74676779ABFC7429E54708A008884431818E87E6AFA92BF45C4CBB5BC642077FA9E000580EF4F81A50114F2194817E2D2A140281454371FB33148A323B9DF8F0446C7A770FCD465D8EFF697097FED0D47D5D5258B02198B5A793741B1E89C7175FDF15B';
wwv_flow_imp.g_varchar2_table(97) := 'B36100358C67761D371CB04B33F4AAD901AF3A46BF964760B1EBD0F846D7D3DD89CEF6D6E565C2A37D416048B5FC4F9EBA52C16C7FE9F6AFDF6C7F33E8C180F92D31000D26F5AD59D275096B6F6B45226EDC6B512E97C1A581EB82DE1389063CE1059DA8';
wwv_flow_imp.g_varchar2_table(98) := '298172B984BCEA01304B74E58A3EB4B4F0D97F33460C0364B6BF2CF293C9DA5BDE7771B67FE35BFE4FCB6A71B53F63E1DB126E4120A03D8DDEF4DFB226C05A7D22AEB129F95C0A6525048C6330C49C8077432900BC5BB6557B96CFA7D50DC37CA6F3403F';
wwv_flow_imp.g_varchar2_table(99) := '57FEAB1AB04F0E9447E68E9DBC5841B7BFB4FC9B57F94BB14C4DA7E597E19688471D2500C4D035AB7AD1A286E4E4FB525B5909FA42C1FA898BA58EE53E6F13A000F076F956E59DB4189402303CB6B7B78BCFFE1BD2618010181C9EC2B15397607B6D7FFD';
wwv_flow_imp.g_varchar2_table(100) := '39FFE656FE62F7F59B66CBFD6A88462308069C75DB4CB646D1D565C24EB5FEF56B5A1CE45631012F1FE0AC33D9CBA45DE29BDE5AC899B58234AC5BB3428D836A2EF18866369AC0C8E834CE9EBF8C5CD67A29DA463FE76FC5E2BD8FAE9A46696F4B3AAE07';
wwv_flow_imp.g_varchar2_table(101) := '00D0D06FBA28109057D774590901F04302CF11A000780E06BF02A55211668B87C818685F6F075191C09204C6276771ECC4056432EEABFC2F5F1BC19DBB434BFA253B3535F66FDAD296484DDABABB3B1009870D732F167228AB6BDB3002030C08787B3705';
wwv_flow_imp.g_varchar2_table(102) := '80B7CBB762EF8A0599AC653C092A1E8B22A6BA412B4E9807789EC0D0C8343E51957FC1C6EA734E6BF94BE1FC1FFFEAFB28ABF172F9BED49688C7D0DE165D2AA8E9FBC4B636D3A772CA4AD85B8BB2A63B42031A4A8002A0A1B89D9F59212F02C0D8CECE0E';
wwv_flow_imp.g_varchar2_table(103) := 'F395C78C8F64889709C86CFF332EEDF69772F9777F7D1EB74D5AFF126760A05775B63B73E82B120EA2ABD3FCDA2C583CD9233E727B9180D7FFA200F07A0957E49F6A25E83D004B1FA4691A7A7AD8FDBF341DFFEE1D9B98C189539791499B8B4721E4C496';
wwv_flow_imp.g_varchar2_table(104) := 'FF951B23F857FFF70F9479C63D5F91480B5E5B2BEFBD50D11CFAD3D9D1666A59C1E4DA363D90819E254001E0D9A2ADDC3179F6BF58345EA33D1E8BA13D99A83C611EE159024323536ACCFF12F279EBEE652756FE8F8766F0F57FFA57FADC17B3427A6DDD';
wwv_flow_imp.g_varchar2_table(105) := '4AB425E366519A1ED6D9D10A2D1034B443AE6DF60218E25922C0FBBB2800BC5FC6B63D2CAAEE7F99046874405B5BC2F1374123DBB9BFF604A4F23F7BE12A7239BB2DFFE62CEF6BE4F9E0F02CBEF2B57F83E99939A328FA7E995CB74E0900FD0F07FF1789';
wwv_flow_imp.g_varchar2_table(106) := '84118F198B9452A900F60238B8009B601A054013A03B35CB82BE588871376867671BE415C04EB59F76358E8074FB9F3A7305F2763CAB5C175BFE52F9B759456D58B854FE5FFEEA772C2B7FA851FF2D9BD7A3351E83D33F41D5FAEF351BA22B9729002A28';
wwv_flow_imp.g_varchar2_table(107) := '443F44A500F04329DBF4B15030EFC6B51A63B4990DA3B99CC0D0C8248E9DBC5461CBDF8D953FB062451F366E58ED9A12EBEDED4040339EA828BD7CAE718686D69D000540DD11BB2383921AFB2FAB2E42236B354D43D2E163A046B6737FED0848E57FF6C2';
wwv_flow_imp.g_varchar2_table(108) := '75E46CAFEDEFD6963FD0DDDD853D3B37A93E80DAF1AB774A3D5D6DFA9B3A8DF291618032D70330C2F3DC7E7F7CA500F047395B7A592864A17A080DE3B5B5B572F95F433AFE08D0BBFDCF5E55DDFE662B452EB2D0BBFD7FCFBD957F6B6B2BF6EFD9ACC6D4';
wwv_flow_imp.g_varchar2_table(109) := '238B0EB9E4FF782CAC2F576C646E595DE472AD1B8573BFBF0804FCE52EBD5D9A808C0D4AF7BFF1F87F7F6FA7E3D6405FDA17EEAD0781A127B3FD2B6AF90F38A9DB7F0EF6C6FC81B6B636BC79780792ADB17AA0AC739A1A64AE8E712665C8D33E80F1B56E';
wwv_flow_imp.g_varchar2_table(110) := '7CAC7F42FCE22905805F4ADAC44F6915144DC6FF65E29F53974035718B41352230A4C6FCCF5EB856C198BFBCD5CF4995FFACAAFCBF6D63C21FD0D1D18E037BB7A8CA3F5E237A8D4FA6A35DB15743764639EBC37DAA27C0289CFBFD438002C03F656DE869';
wwv_flow_imp.g_varchar2_table(111) := 'B95C42A9283D004B47098542686FE3F3FF4BD3F1F6DEC56EFF6BF6BBFD1DF256BFA7A5B238DBDF5EE59F4C2655E5BF199D1DAD4F0F77E5EFD6D60434CDF8D62EEB01C835EF4AE71A62B47F32313E4BFCC3C0F79E964B25144D2600069500E0FAFFFE3B4D';
wwv_flow_imp.g_varchar2_table(112) := '8655B7FF27272E2197CD583AAF8FF93BB6F29FB7B45FE6B8BC7968BB12BAEEAEFCC5D16834825824225F97DC4A32E1973D004BB2F1DB4E0A00BF95F812FEEAAD01931B42B8A505C160708923B9CBAB048686A770E6C255E46D2FF223DDFEED8EC1212DFF';
wwv_flow_imp.g_varchar2_table(113) := '2F7D555AFED6957F47471B0EECDB86D656F776FB3F0F3E120E2191883DBFEB85EF72BDF349801790BCF0879FFEA000F053691BF85A3269FDCB21D168587E71F30981B1C9199C3E57C9223FCEACFC6766AC2BFF64B215FBF76E45A7E99BF4DC55F0612500';
wwv_flow_imp.g_varchar2_table(114) := 'E271E31E00F1A6C447010583EF370A00DF9F02808C099A6188C5A266C10CF3108191D1697CF2C945646D3FE7EFEECAFFCDC33BD1E1B1F92DC1808678DCFC9A9561000F9DB63574C55F495100F8ABBC97F4D6AA3590B0B8992C992877BA8EC0D0C8344E9D';
wwv_flow_imp.g_varchar2_table(115) := 'BB8CBCC913214F9D72EA98BF74FBDB69F977B42771E8C076B49A74953FF5D58DBF13163D0066737EDCE82F6DAE8E00054075DC3C7554D96208C0AA35E129183E75666C6216A7CE5E72ED2B7D65CCFFCB6ACCDF4EE5DFDA9AC07E35E6EFB596FFF3A76EC2';
wwv_flow_imp.g_varchar2_table(116) := 'E2DD0556D7FCF369F9E9BBDF7CA500F05B89BFE4AF4C0832EB0108B784108B46C08F77098C8C4DE3A34FCE2297357E14F4A9F74E6DF97F597FB18FF5987F3C1EC75B4776C1CB95BF94552C663E6FA7542AA16C32F157D2E0E67D021400DE2F63530F65FC';
wwv_flow_imp.g_varchar2_table(117) := 'BFAC6E06469164325134D26214CCFD2E2730A4C6FC4F9DBD8C62B168E9C962E52FCBFB3A6BB6FF62E56FFE4A5F712E994CE0F0C19D9EEDF6171F9F6EA160C8F4C99D72B9885231FF343A7FEB04FCF71F0580FFCAFC058FE5265052378317763EF7472211';
wwv_flow_imp.g_varchar2_table(118) := '472CD6F2DC1EEF7F2DAB9651496DC55219B2C977D9E735CFA5DBFFCC99CBF6BBFD5DBCB67F5C9DC7FBF76E475747C26BC5B8A43F81600031D5DBB164A0DA29A2BF58A20050287CFD4301E0EBE2074AA522CA6A33C2108BC54C5B1246C7B9697F3657C0F0';
wwv_flow_imp.g_varchar2_table(119) := 'D83C2E5F1FC4C727AEE3471F5EC477BF770AFFE1BB1FE3AFD5F6DDEF9DC40F3FBCA0C26EE0CA8D418C4D2E408E71938F2FDB3AACBAFD3F3E761E19BBB3FDA5F277D4DAFEB2BCEF776C2DEF1B8BC7F0D6E1DDE8EE74FF223F2F97A3D1DF81400049257A8C';
wwv_flow_imp.g_varchar2_table(120) := 'C24BA582E9756F749C97F7FBD1370A003F96FA733E974C2A7F89168D46A0A97FF2DD4B5B510D7B48457EFED23DBCFBE1399C38710ED7AFDFC0D0D0634C4D8E239D9E433E9F45416DE9F43CA62727303C3C886BD76EE0936367F1DE471770E1F23D4C4CCE';
wwv_flow_imp.g_varchar2_table(121) := 'AB5E8292ABD00CCA223F67AEA050B06E01EADDFE2EAEFCDB54B7FF11D5EDDF96345E18C7558567D3584DD3540F80B9CF56D7BECDAC18CDC50428005C5C78B530BD5C36ABBC3444C22DB5C8C651694CCDA470F2CC4D7CF8F119DCBA7317F373B3FAA36FE6';
wwv_flow_imp.g_varchar2_table(122) := '2C0009972D9FCF616E761A376FDDC1079F9CC1A9B3B73035BDE0281F8D8C191D9FC1D9F3D790CED85CDED7C5957F6B22817D7BB6A96E7FFFB4FC9F96BBA6BE442361F5BF7C53BF96F891737989DD3EDDE54FB703FE749B5E3F23602A00E0A9EEFF5CBE88';
wwv_flow_imp.g_varchar2_table(123) := '93AAB27EF783D378FC78707112941AEB7FC6A28A2FC542018F1E3DC2BB1F9C82888A7CC14C505591410D0F91D9FEC74E5C422693B64CD5ED2D7F99ED7FE4D00E7477252D7DF564040D68690941D3D417030729000CC0F86877C047BED2D5250894CD2A40';
wwv_flow_imp.g_varchar2_table(124) := '75EF0886BC718A2CA4B23876F2321E3C7CB858F1A3BC048DEA774977EA83878F541E5730AFF2AA3EA5FA1CA977FB9FBDAA0F6B58E584ED4C6D0000100049444154E0F6CA3FD9D68AC30777C0EF6FB00C06030804D5456C50E065350C6610E4BBDD7E75D8';
wwv_flow_imp.g_varchar2_table(125) := '1B7777BF965E0DFC2EFBA007606A66019F9CB880B1B171E9C7AF0135A324CA181D1DC5895397D59080F533E946A9D47ABFB4FCCF5DB88E54DAFB2D7F59E467DFEE2DBEECF67FFEBCD1A021140AAAFF9FDFCBEF24F022010A801779F8EEAFB2590F80A211';
wwv_flow_imp.g_varchar2_table(126) := '0C04D5FFEEFD9196FF7B1F9EC1CC8CF573E2B5F2726A6A1AEF7F741E93D38DCBD3C8F691F1691C573D1FE974CA28CAB3FDCE6CF9CFC1EE73FEB178024754CBBFA7ABED994F7EFE120987000E01C0FAE3DF181400FE2D7BDDF3B2450F4040D3A3B9F2BF4C';
wwv_flow_imp.g_varchar2_table(127) := '36A72ABF8B28DA98ED5E6B070B0535E470FC3226A79A2702A4DBFFF4996B2EEFF6FFB6AD47FD926D491C3DB8CDF7DDFECF9FC72135046052FFEB935A9F8FCFEFFE234001E0BF327FC963E3B1700DEA5FC09DA748498D6F5EB9764F75C5CFBEE4AFF19FAB';
wwv_flow_imp.g_varchar2_table(128) := '57F7E2177EF633F8D6377E097FF1CF7F1DFFDFB77F43DFFE5C7DFF83AFFF227EEE67DEC2AA953D80D95D159F7ED299144E9FBBAA6C68FC70C062B7FF35D86EF97FE38B58E5A0E7FC1F0DCDE22B5FB3F79C7F6B32897DBB36A3B323F9297C7E832C061480';
wwv_flow_imp.g_varchar2_table(129) := '6648A26CD1FB6778A0C702FCEC4EC0CFCED3771912371600C247D38C6F2012EED4EDE1E351DCBBFFC886791AD6AD1DC0EFFDCE2FE05FFCF1AFE2977FFE08B66F19407F5F12914848DF06D4F79D5B57E057BFF026FEE59FFC1A7EF71FFF1CD6ACEE53695B';
wwv_flow_imp.g_varchar2_table(130) := 'B3999D9DC727C72F626EAE718F09CAA37EC74E5E52957F0563FE2B9CB4BCEF1C7EF36BDF56C2C9BAF724168FE3C881ADE8E96E53E5C19FE709B4C81C00B3EBD7A2F7EFF9B4F8DD9B042800BC59AEF6BD326B05A89B47406DF6137346CC42B1882B576FAB';
wwv_flow_imp.g_varchar2_table(131) := '2E4E0B7B946FFFE0977F027FFA47BFA45A90AB2D227F1A7C70EF1AFCD91FFF0A7EF90B3F064DB3BE84D299343EF8E422261A301C3034328593A7AFA090AFE0C53E8E6BF9FFA5EAF6B7EE3549265B55B7BFCCF6F7DF73FE9F9E8DC6DF42C12034931E3C73';
wwv_flow_imp.g_varchar2_table(132) := 'E96F9CAEB742FCED8DF5DDCBDF7C3CEF7DD9A415A0691ACC6E204E8573EDC643A4D25953F3A4BBF89FFDFE2FE367FFF33DA6F1CC027FE167F6E30F7EF78BE868B7EE7A96AEF8E3AA553E3A6E7F48C22CEFA5C246C666F4457EEC3CE7DFD9D1AA863A9CF5';
wwv_flow_imp.g_varchar2_table(133) := '629FC7AADBFF377F5B5AFEF62A7F99ED2F7E2CC582FB8040504320A0C1E86376ED1B1DC3FDDE224001E0ADF2ACA9379ABA7768D06A9A66BD139B5FC8E2D6ED07A6D984C32DF8FAD7FE1EB6BCDE671ACF4EE08EAD03F8D6EF7DC1D6F8733A9DC6C79F9CC3';
wwv_flow_imp.g_varchar2_table(134) := 'CC6CED8703E4C53EC74E5EB0D7EDAF2AFF6F7E5D8DF9AF704EB7F9E0F02CBEFCB56F637ADABAF28FC562387C603BBBFD2D4E504DD3A0699A712CB3DE3FE3A33C15E277672800FC7E0698F82FF787728D17CC31C9AE26418F0647512C164CD3FA8DFFFAEF';
wwv_flow_imp.g_varchar2_table(135) := '62E3FA6ED3389504CAE4B96F7EDD9E0828960A78FFE3B36A38C0BAA2B36BC3D0E8344E9CBCA8BAFDADD7F6EFEC4CE25B32E1CF4195BFB4FCA5F29F99B166926C6DC59B477671B6BF8D93A32C17B08D788CE25F021400FE2DFB45CF4D5B08259925B818CF';
wwv_flow_imp.g_varchar2_table(136) := '05FF67B2790C8F8C9B5ABA73C7067CEEAD4DA671AA095CA52AD46F7EC39E08C8657338714AE60458577856B6E8DDFEE7AEC0EE5BFDBEF9BB5F70D46C7F69F97FC566CB3FD99AC0FEBD5BD1D1E68F57FA5A95BD55B8D4FFA6ABFD995DFB56897B229C4E04';
wwv_flow_imp.g_varchar2_table(137) := '88C0DF044C3A08F5497425B98BB804D1DC7C06B3160BFEFC97BFF66375F346EF09B0290252A9343E3EB6BCE180F1C9597C72E2BCEAF6B7F9629F6FC898BFC3BAFDBF2A8FFA590BA148348AC38776FA776DFF2ACE5A7914B654329EEAA741AB22551EE225';
wwv_flow_imp.g_varchar2_table(138) := '0214005E2ACD6A7CD1CC4F81B2C90DA49AECEA79CCB4EA42CE178CBBFFB76F5D8FD7D675D5D30454220272B91CDEFF488603AC1F777BD968E9F63F76E2028A26FE3E3D465FE1CFB195BFB5EFB2BCEF67DEDC83F664FCA94BFC6D8340A1505222DE5800C0';
wwv_flow_imp.g_varchar2_table(139) := 'E73D0036107A3E8AF9DDDFF3EED3414D336B05945132794AC069F4E617CC97BB3DBCFFF58698FCA908B07E3C4D44C089D397303E695D113E35FE69B77F560D253CDD67F45BAFFC7FCFA92D7F6B9FA5F23FB06F3B2B7FA30236D95F2C16D5F56B2C00340B';
wwv_flow_imp.g_varchar2_table(140) := 'F16F9234833C428002C0230559BD1BC602406E1D6E9948544619998CF9A37F1B37F4568FA9C2231745C01761E731B5D4425A75E55F84F460586533AEBAFD8F9FBC68BFDB5F2A7F073DE72F63FE76D7F60F872338746007BA3BAD859415373F86178BAA07';
wwv_flow_imp.g_varchar2_table(141) := '405D1746BE6B9AF1B56F748C77F6D31321400120147CBC59B5024AEA26E20A3CAAA7229B359F05DFDDD5D8C9634F45404787750596CB66F0E1C71730A12A7823DE4323D33876E212F27617F97171E59F88C7F1D6D1DDE86C6F6C9919B177E3FE7CA1A886';
wwv_flow_imp.g_varchar2_table(142) := '008C2DD7A0190732C4170428007C51CCC64E6A9AF94DA0582A191FECA010E901C8E7CD7A0034D5926CFC18B288803FFC86BD9E806C2E83E3272F63646CFA15B2C3A353387BE12AB24A28BC12F8D28E67DDFE2E6DF9B72612D8B7679BEF5FE9FB52B156FC';
wwv_flow_imp.g_varchar2_table(143) := '673E2F0240FAF10C0EB5B8F60D8EF2C46E3AB14880026091836FFFD7341301A0EE1D05D58A70059CB206CD624CD3CCD57AFAB85255C4DF5422C04E4F802C1B2CEBF88F8DCFE82689B0199F98D597F74DA72A58DB5FE5A927E080FF2AE9F68FC5E2387860';
wwv_flow_imp.g_varchar2_table(144) := '1BFA7A9DF3B4820310566C829C37D99CEA1133D1EF56D74BC599F200D711A000705D91D5D8608B4AB3582AD638C3FA2427957B30183249BC8C9959EBC7E54C125856D0D39E003B2240D6F1FFE8F845DCBC338C6B3787704CF50AE47266BD1B8BA6B9BDE5';
wwv_flow_imp.g_varchar2_table(145) := '9F502DFFA38777A896BFF5D2CA8B1EF37F43024ABCCB244011024671DCB8CCB7912F95ED67ECA70428009E92F0E96FAB56804C2472031A4D0B22D462260080A919EB16743D7D959E005985CF8E08281672B874F906AE5DBFA5BAFDADED767DE5DF9AC0DE';
wwv_flow_imp.g_varchar2_table(146) := 'DD9BD598BFF57C897A969197D2963900A6EB0058887F2FB1A02F4B13A000589A8B6FF66AA69E9651B0F19CB969120D0C8C45C2A6B9DDB8396C1ADE8840E909B02B024AA5024A16CB1A8BCD6EAFFC23D1180EECD98AFEDE0E71875B0D08A80E00E4B2D26B';
wwv_flow_imp.g_varchar2_table(147) := '24DF964E5083B67480C7F7D2BD4F0950007CCAC297DFB48079AB399BC9A25C3619487410B5A4C54231EF7E70D911D63E15019D369E0EB032D8ED957F5C75FBBF7968075FEC6355D01586974B2558BD11530B042B4C95D1BD468002C06B255AA13F41356E';
wwv_flow_imp.g_varchar2_table(148) := '6E762348A565DCDCB815516176758DDED99E4428647C4ADFB8FD588DA98FD6D506BB898B08B03B31D0284D194AF8D6EFFD22242DA3388DDE5FC984BF446B2BE495BE5D9D1CF3AF753989684FA5E4DA5D3A65B9E603BE14004BF3F0EB5EE3BBA55F89F8CC';
wwv_flow_imp.g_varchar2_table(149) := 'EF402004CD642C50669EA7D3795750E9E848A0BDBDDDD4D63FFBD7EF99863732502AEE6F7DFD8B908ABCD27CE518194A90342A3DB65EF1172BFF6F63DAE27D0C927F3416C7FE3D5B54B7BF7979495C6E951390C77717520B860706B42002C116C37006F8';
wwv_flow_imp.g_varchar2_table(150) := '8340C01F6ED24B230272130868C6A7415A8D23A66D2C396B947E23F7875B42E8EAEA34CDF2EAB5FBF8EBBFB9621AA79181F2164111019D1D49DBD93AB5F2FFD257A5F2B77EB14F3C1EC7D183DBD1DBCD47FD6C177A8511F3B9028A268FF06A8100823E14';
wwv_flow_imp.g_varchar2_table(151) := '001562F47C74E33BBFE75DA7834240BA013593AEC0542A87743A27515DB1AD5AD103337F8032FECFBFF85BDCB83DEE187F44047CF31B5F801D11D0D1D10AE7B5FCE72095FFCC8C75E52F6BFBEFDBB315ECF6AFEFE997CE985FB3FA756F22FCEB6B1D5377';
wwv_flow_imp.g_varchar2_table(152) := '0A010A00A7944413ED08A86100B3EC53FA3C00B318CE09EB52C300BD3DBDA60615F279FC93FFF9FFC5E3A159D3788D0C94AEFC7FFABBBF603A1CA057FE5FFF82A3C6FC1F0DCEE0CB5FFB4BD8A9FCA3B118A4F2EFEF65B77FBDCFAD058B45A3348B6BBEDE';
wwv_flow_imp.g_varchar2_table(153) := 'F635277DE6FA32010A809789F8F0EF403064EAB5D96422D3039B10A8691A76ED780D410B9FA6A6E7F05BBFF36F20E3D64D3073C92CD7AC6CC7B75405DFB344D778B7DAF7ADAF7F11AB5638A7F21401F59BBFF31D4C4F5BB7FC636ACCFFE8A19DECF65FB2';
wwv_flow_imp.g_varchar2_table(154) := 'E46BBFD3EA9AB512FDB5B788293A91000580134BA5C136052DC602E717AC17A269B0C9A6D9B52763D8F8DA5AD338123839358BDFFC6D678900A9E0FFF91FFE2ADE796B3B34D5452BDBE7DFD9853FFDA35F5395BF73C6CCF5CAFFB7D598BF8DCABF3511C7';
wwv_flow_imp.g_varchar2_table(155) := '817DDBD0A5862F843BB7FA135848C91A00C6F9042D04B2F191EE0DA1E5AF12A000789589EFF658B506521637132702DBB6751DFAFB7A2C4D7B2A02A442B38CDCA008C9D608FE87DFF83BF87FFEAF7FA86FBFF9DFFC345A13E68B1C35C8343D1BE9F6FF4D';
wwv_flow_imp.g_varchar2_table(156) := '55F94FD9A8FCA3D1A8EAF6DF8EBE1EE78817DD090FFF97CEE491CE980B8080C9BC1F0FA3A16B2F11A0007809881FFF94562654D7B991EF856201B2AEB851B813F707031A0E1DD80679ADAC957D2202BEF2B5EFA8E18039ABA80D0D6F4B46201B1CF49121';
wwv_flow_imp.g_varchar2_table(157) := '13E935B155F9AB31FF378FEC466F8FFD271C1CE4AA6B4DC9642C26EEAA6B5DD382AEF5AF3AC379D45204280096A2E2B37D9A3C12643229A8902F2065B2A8885371C96381EFBCBD17F178D4D2447976FDCB5FFDB6E34480A5E10D8C202DFF2F7F558DF9DB';
wwv_flow_imp.g_varchar2_table(158) := '78CE3FA1BAFD0FEDDF81CEF644032D645642405AFF66930083EA5A976B5EE272F337010A007F97BFEEBDA60510081A7731178B794CD978C44B4FCC61FFC56211D513B003118BF70488D99F8A00E73C1D20763961ABA4F28FAA96FFFEBDF29C3F5BFECD28';
wwv_flow_imp.g_varchar2_table(159) := 'BB858534CA266FF1946B5DAEF966D8D6AC3C99EFD204280096E6E2ABBD9AA62118321600A5521913933328AB7F70E1A7BBB30D470EEE42386CECE353B71645800C0750043C65F2501EF5532DFFD939EBD9FE32E6FFE6E15DE8ED66E5FF945FA37F4F4D9B';
wwv_flow_imp.g_varchar2_table(160) := '9FBB72AD6B1A5F04D4E87271627E14004E2C9586DBA421D41251B91ADF14C6C6A6502ABAE39D00CA91577E7ABA950838B4035241BD12F8D20E8A804F8148E5FF159B95BFCCF63FB47F27BBFD3FC5D7F06FE57219B3B36602C0FA5A6FB8D175CF90191811';
wwv_flow_imp.g_varchar2_table(161) := 'A0003022E3B3FDA150049A662C00E61652C8E60AAEA6D2DBDD81FD7BB7221A8958FA4111005452F9C76271ECDDB38D13FE2CCFACFA4648A7B390CD28174D5302405DEB46E1DCEF2F021400FE2A6F436F038110B480C9E9A05A1693165D8B86893B2860A0';
wwv_flow_imp.g_varchar2_table(162) := 'AF13870FEE409822C0B4542AA9FC2391288EA8DE153EEA678AB42181135373C89BBE03208880BAD61B628C4332A119C60402C6410CF11B01E90530F379C6C673DF66C73B25ACA7BB1D47940888C66296267DDA13E0AC47042D0D5F46844A2AFF78228E83';
wwv_flow_imp.g_varchar2_table(163) := '07B673919F65F0AEE5A12363D3906100A3344326737D8C8EE17EEF12A000F06ED956EC592864FEB8DCF4EC1C723977BC1AD8CAF95E2502F6EFD98268D4AE08F0C7238232DBDFEE98BF08A8BDBBB6A0BFC739CB135B95BB97C38BC5022626A64C5C94EE7F';
wwv_flow_imp.g_varchar2_table(164) := 'F36BDCE4609706D16C3302140066747C16166C8940D38C4F89D99979CCBB705540A36294E100592C286C7338E04B5FFD4B4FAF132095FF976D4EF80B47623872600706FA3A8CF0727F830964B2392C2CA40C730D0482906BDC3002037C4720E03B8FE9B0';
wwv_flow_imp.g_varchar2_table(165) := '218160308C90C904A1543A8D9959EB47C10C33706080F404E8C30151EB9691BCF1EE4B1E15019554FEF14402870F6C4377171FF573D2293DAD86E8CAE5B9D9431B000010004944415492A149C1600B5A5AACCF73C3045C184093CD09500098F3F155A8DE';
wwv_flow_imp.g_varchar2_table(166) := '42301100024396CD95DF5EDA4404ECDFB3D5D6708017454025957F4C66FBEFDA8C3E76FB3BEA122897CB189F9C31B529A85FDBC64FFA981ECC404F12A000F064B156EFD4E27A00C6C74F8C4F1B07BA3864A0BF13768703BC2402162BFF6FC3CE223FE148';
wwv_flow_imp.g_varchar2_table(167) := '54B5FCB7B3DBDF81E7792E5F84D5024056D7B603DD5AA6493CDC8A00058015219F85CB308099CBE96C16F30B19B328AE0D939E80A3F274804F8603A4F2FFD257A5F25FB02CB37822AEC6FCB7B3DBDF92547322CCCDA7313969FEA44A904F0034A7701C9C';
wwv_flow_imp.g_varchar2_table(168) := '2B0580830BA719A6058221983D272C2F061A1C9E6886690DC9531E11D4170BF2B808785AF9CFCD5957FED2EDBF67E716F4B2DBBF21E76035998C8D4FA26C32FE2FD7B46CD5A4EDD66368B735010A006B46BE8A214F01B484CD1E8D2BE3C1C36194D498A3';
wwv_flow_imp.g_varchar2_table(169) := '57C10CF4C970C076D87977801B87032AA9FCC32DAADBFFE076ACE8EFF06A71BBDE2FB9161F3E1A31F5A3259280A6F1766F0AC987813C237C58E8562E8723AD80663C5968666616F3F3DE1C06C0938F3E1C70781722361E1174930890CA5F5E7B6CA7E51F';
wwv_flow_imp.g_varchar2_table(170) := '8FA96EFFC33BD0DDC9D9FE4F4E0B47FE9A9A9E472A65FCF89FA62AFE885CD38EB4BE5E46315D3B042800EC50F2591CE90130EF2E2C637874D2F3547ABADA7070FF0E44A3114B5FDD20029E56FEB3B6BAFD63D8BB672B7ABBDB2C7D6784E61278F4780CC5';
wwv_flow_imp.g_varchar2_table(171) := 'A2F1E37F722D87544F4E73AD64EE4E244001E0C45269BA4D1A5A5ACC860180A1E171D7BF1CC80EE6FEDE761C39B80B2D61EB57093B59042C56FEDF819DCA3FD412C6E1833B31D0C715FEEC9C23CD8C532A17F17868CCD48490E9909EE9A1AE0DA4E1F608';
wwv_flow_imp.g_varchar2_table(172) := '5000D8E3E4BB58617DCCD07818607A6A0653D3E6B38EBD024D16BC79EBC81E842395888059C7B8FF69E56FBD88532C16C35B4777AB6E7F350CE4180F68881181C9A939A44DBBFF3584C371A3C3B9DFE704023EF79FEE1B1008862208868C570D2B140BAA';
wwv_flow_imp.g_varchar2_table(173) := '17C0BCE56190B42B777777B6E2F0FE5D88DA1C0E9071F6C1E1E68B804A2BFF7D7BB7A38763FEAE3847CBE5321E3F1E55B696D5B6F48F5CC3722D2F1DEAD5BDF4CB2E010A00BBA47C164F5605945E0033B7878627203721B3385E0AEBEB6DC321D5351E0E';
wwv_flow_imp.g_varchar2_table(174) := '5BCF09989E9947B34580BCD5EFCB5F956E7FEB96FFB36E7FE5A397CACCCBBEA433798C58CCC5916B58AE652F73A06FD513A000A89E9DE78F6CB1E83ACC64B2181D335F7ED46B907ABBDAF0E6E19D88D8E80968A60890CADFEE5BFDE2AADBFFEDA37BD8ED';
wwv_flow_imp.g_varchar2_table(175) := 'EFB293757C620673F36953ABADAE61D3835D1A48B3ED13A000B0CFCA773183C11082C11643BFCBE512EE3D1C56E1C65D902AD0733FDD4A041C505DE5511B8B052D8A80EFA091C3019555FE71ECDDB38D95BFEBCED23286476408CEF8DA0B86C208AA6BD8';
wwv_flow_imp.g_varchar2_table(176) := '75AED1E08611A00068186A3766A4A1259230357C44DD840AC5A2691C2F060EF47560BFAA385B6C0D07CCA9E180C688804A2A7FB1FDE081EDE06C7FF79DA1A954166363662B726A08EBCFFE1B4FE4759FD7762C669C4A08042A89CCB8FE232037112D1034';
wwv_flow_imp.g_varchar2_table(177) := '743C9FCFE3D1E371C3702F070CF477E0B0AA4023B645C0B7EBDA135049E51F8BC7F1D6915DE8E9E2223F6E3C471F3C1E45269B37345DC6FDC3E184613803484008500008056E860442A10864338CA002EEDE1B34BD19A9289EFDE9EFEDC0DEBD5B118DC4';
wwv_flow_imp.g_varchar2_table(178) := '2C7D5C1C0EA88F0890D9FEB6C7FC55E5BF77D716D5EDCFCADFB2D01C18A1502CE0EEBD2153CB82EABA0D86C2A671BC18489F2A23400150192F5FC6B69A483439358D9151B3EE486F635B35D0A544C01684C3514B4745047CE9AB22026AB7868254FE5FB6';
wwv_flow_imp.g_varchar2_table(179) := '39DB5FBAFD0FECDBC6B5FD2D4BCAB911868727904A99BFC44956F374AE07B4CC290428009C52120EB6231C8E231008995A78EBF64394D53FD3481E0E5CD9DF894307B72112B11601B55C31B092CA5FDEEA77F4E00E2EEFEBE2F3305F28E2D69D87A61EC8';
wwv_flow_imp.g_varchar2_table(180) := 'B52AD7AC69244F06D2A94A095000544ACC87F103C11644A2E6DDC533B373181CF2FEFB01CC8ABFBFA703FB6438201A338BA687D542045452F9C7E309ECD9B519BD3D5CDE572F0097FE373C32898949F305A622B136C835EB52176976030950003410B69B';
wwv_flow_imp.g_varchar2_table(181) := 'B3929B0A4CDE10582E03376E3D507D00C62F2571B3FF766D979E80BD7BD470409D7B022AA9FCC3CA967DBB3763E540A75D3718CF81044AE59265EB5FD3028846FDF90227071699E34DA200707C1139C3C0C56EC584A9319393D3181B376F9D9826E09140';
wwv_flow_imp.g_varchar2_table(182) := '110187F76F839D3901D213F0E5AFFD251E3C9EB6EDFDBD8753F8CAD7BE8DD939EB15FEA2B1188E1CD88EFEBE0EDBE933A233090C0E4D607ADA7CE12DABA7769CE919AD6A16010A8066917761BED1583B34934702A1DAFF77EF0DA25452DD012EF4AF9626';
wwv_flow_imp.g_varchar2_table(183) := 'F7F5764026DB456D0C074C4FCFE31F7EE52FF057FFE1A2E9D2CAC2F5AFFEFA02FEDBDFFAD79899359F0426BEC49FCCF667B7BFD070F75656D7D6AD3B8F4CAFAD402004BDA7CEDDAE56693D0FAB8600054035D47C7A4CA8258A9616F3F1EDC1E1514C4EB3';
wwv_flow_imp.g_varchar2_table(184) := '17404E9115FD1DD8BB5B0D07D8582740D653F8B33FFF2EFEFB7FF2EFF0FDF76EE0EACD312CA472985FC8E1EA8D317CEFDD1BF8ADFFE9DFE2CFFEE26F2071257DB34DBAFDF7EED9CA6E7F33482E0A9B9C9A5563FFD3A616CBD33A568FEC9A26C040DF11A0';
wwv_flow_imp.g_varchar2_table(185) := '00F05D912FCF61E905304BA15454E394B71F9945F155988CBB1F3EB003F2F89D1DC72F5EBE833FFC5FFF3DBEF43FFE057EF657FE047FEF57FF045FFAC77F813FFADFFE3D2E5FBD6B270935061CC391833B30D0DB6E2B3E23399B808CFDDFBEFD5075B099';
wwv_flow_imp.g_varchar2_table(186) := 'F5AC69BE6EFD3BBB049D6B5DC0B9A6D1322712905E80B0C5F2C0C323E3989AB11E9F76A27FF5B0A94F55C487F6EF402412A92C799959295B0547C98B7DF6A9967F6F3727825580CDD151C72766F1F0F1A8A98D61754DB2F56F8A88814B10A00058020A77';
wwv_flow_imp.g_varchar2_table(187) := '991388C66536B9F11AE3C5621197AEDE334FC467A1037DEDD8BF773BC2E170DD3C0FABA186BD7BB671919FBA116E7CC2C55209376FA9D6BF69D61A62FA35691AC9C38174AD5A021400D592F3F171D2D2909E003304A3A3637834286F2B338BE5AF309913';
wwv_flow_imp.g_varchar2_table(188) := '70E4D06E4422D19A3B1E8BC571F4F06EBED8A7E6649B9BE083072396AB6CB684A3E0B2BFCD2D27B7E64E01E0D6926BB2DDFA5C00CDB81700AAEBFADA8D7BC8E60A4DB6D459D9F77627F1F9CFEE477B7BEDC6E73B3ADA71E4D02EF474B53ACB595AB32C02';
wwv_flow_imp.g_varchar2_table(189) := 'F94201576EDC559792F1DA1AFA73FF317F3FE2B92CC83E3F9802C0E72740B5EECB8CE39696B8E9E133337378F478C4348E1F03E3F108DE3AB21BFD032B218F6E55CB40DEF8B66AD52AD5F2DF85AE0EF3B2A8360F1ED71C0232DDEFEAF507C8A433A606E8';
wwv_flow_imp.g_varchar2_table(190) := 'D76138661A87812460448002C0880CF79B12D0341977B46E795CBE7A1B73F369D3B4FC18188B86F0F6E12DF8B1770E62F31B1B108DD9BF89C713096CDDBC093FF1F92338726033E2D1163F22F4B4CFF3F329DCBEF3C0C2470DD1B85C83263D711629B83F';
wwv_flow_imp.g_varchar2_table(191) := '981E2C870005C072E8F9FCD8504B1491987957763E5FC0B90B375537A6B4697C0E6C09F73BDA62D8BE759D3E2C70F4F05EBCF6DA5AF4F7F7A1BFB74B7F698FCCE6EFEBED445F6F2F366D5887A347F6E2739FD987AD5BD62299882C912277B99D4019655C';
wwv_flow_imp.g_varchar2_table(192) := 'BF791FA59271D7BFF8188DB743E6E3C8776E24500D010A806AA8F1986704E2F14E0483E1677F2FF5656C7C02C3A3934B05719F22A041432C1AD617EDD9B76B13DE3ABC4D0D11ECC4DB6FEE5DDC8EEEC2DB47B763F7CE8D90658663911675843A903F9E24';
wwv_flow_imp.g_varchar2_table(193) := '70EFFE30EE3F1836F54D26FDC5621DA671FC10481F974780026079FC7C7FB41608AA5E0079E65C83D1A75C2EE3EAB57BC8E58B4651B8FF39029A16807095317ED9342D084DED7B2E0ABF7A94805C2357AEC9824F663D661A22D136FD1CF12806BAD52002';
wwv_flow_imp.g_varchar2_table(194) := '8106E5C36C3C4C406E463219C9CCC5A9E919DCBA336816856124E07B02B76E3F4226633DF14FAE39DFC302092C970005C07209F278689A8644B247FF6D86E3D6AD7B189F9A338BC23012F02D81C9E939DC50D78819004DF504D9B9D6CCD26018093C2540';
wwv_flow_imp.g_varchar2_table(195) := '01F094047F2F8B4020104258754B9A25922FE471EEFC4DE40B1C0A30E3C430FF11C8C96459756DC82A9A66DE47626D906BCD2C8E5FC2E8E7F20950002C9F215378422016EF4020187AF2D7D2BF6666A671E5FA7D3E15B0341EEEF52981B3176E616A7ADA';
wwv_flow_imp.g_varchar2_table(196) := 'D4FB40B0059CF8678A88811512A000A81018A31B139096492CD6691CE149C8ADDBF731383CF5E42FFE22017F13783C3481478F872C2188C0D60241CB78FE88402F6B418002A0161499C6330291581256130255F31F672F5CC5CC5CEAD971FC42027E2430';
wwv_flow_imp.g_varchar2_table(197) := '3DB3803367AF40AE0933FFE59A8A449366511846021513A000A818190F3027A021DEDA834020641A2D9BC9E2E4E92B28703E802927067A97402E5FC4C54B3791CBE74D9D946B49AE2940033F8B04F87F6D085000D4862353798E4030D8027D89524D7B6E';
wwv_flow_imp.g_varchar2_table(198) := 'EFAB5F67666671F5C603D5F8317BE6F9D5E3B88704BC40E0CAD5BB181DB758204B5D43722DC935E5059FE983B308500038AB3C3C638DBC2D301C4E58FA73E3E63D3CE67C004B4E8CE02D028F062770FBAED55AFF40585D43722D79CBFBE57AC3E36B4580';
wwv_flow_imp.g_varchar2_table(199) := '02A0562499CE2B04E2ADDD9099CBAF04BCB0A38CCB576E63768E2F0C7A010BFFF02C81C9E9799CBB70DDD23FB976E41AB28CC808245025010A802AC1F1306B023276D9DAD60F4D333FCDE6E7E770FED26DC84B50AC53650C12702F816CAE884B57EE209B';
wwv_flow_imp.g_varchar2_table(200) := '355FED4FAE19B976E41A72AFB7F5B19CA9D68E80F99DB976F930259F1290B795C5125D96DE8F8E8EE2EC85DB96F1188104DC4A4004EEE9F3D73136366EE9825C3372ED58466404125806010A8065C0E3A1F608C8BAE5B259C5BEABC6442F5FB31E17B54A';
wwv_flow_imp.g_varchar2_table(201) := '87E124E03402A5521917AFDCC7D0A0F95BFEC4EE48AC1DD1589B7CE5F60A01EEA825010A805AD2645A4B12D0340DB14427EC74675EBB711B376EF3A5414B82E44E57129096FFAD3B8F71F3E61D4BFBF5717FBDC7CCFC091ACB841881046C10A000B00189';
wwv_flow_imp.g_varchar2_table(202) := '51964F402AFF44B2179A6671632BAB96D2A56BB8FF686CF9993205127000813BF746D5B8FF0D4B4B342D80D6641F34F5DB32B24F23D0EDDA12A000A82D4FA666424056338BC6ADE703481267CE5DC5C3C109F9CA8D045C4B4096F9BDA804ADD2B5963EC4';
wwv_flow_imp.g_varchar2_table(203) := 'E29D08B5442DE3310209D48A000540AD48321D5B0462F10EC8C22656914BC502CE5FBC86D109BE3ED88A15C39D4960626A0E27CF5C86D51BFEC47AB9266493EFDC8C08707FAD095000D49A28D3B324104F74236C635D73592EF8C4C94B5848993F326599';
wwv_flow_imp.g_varchar2_table(204) := '212390408309CCCCA6F0C9F10B28160A9639CBB520D78465444620811A13A000A8315026678F40A2B517E148AB65E46C368D6327AF626E9E22C01216233882403A9355E7EC2564B3594B7BE41A906BC132222380086A4F8002A0F64C99A20D029AA6A1B5';
wwv_flow_imp.g_varchar2_table(205) := 'AD0FC150C432F6F4F414CE5EB88E543A6719971148A09904D2D93C3E3C7611F3F3F39666845A62FA35A0691613632D53620412A88E00054075DC78544D086848B6AFB02502C6C626F0F1F14B58485BB7AA6A621A1321810A09A433397CF8F179CCCECC5A';
wwv_flow_imp.g_varchar2_table(206) := '1E29C237D9D6AFE2B1F257106CFC304A3D085000D4832AD3B44D201008421E0F94E79FAD0E9A9999C6C7C72E61626AC12A2AC349A0A104A66716F0FE47AAF29FB5AEFCE55C1040348D000010004944415497735E53E77E438D646624F012010A809780F0';
wwv_flow_imp.g_varchar2_table(207) := 'CFC61390254F5B6D3EFF3C3B3B8393A72F6164DCFA46DB784F98A31F094C4CCDE3834FCEA96E7FEB2756E4197F39D7E59CF723AB6A7DE671F5214001501FAE4CB54202A196A8DE13203748AB4317161670ECC4790C8D4E5945653809D495C0E3A149D5ED';
wwv_flow_imp.g_varchar2_table(208) := '7F16391B13FEA4C59F504257CEF5BA1AC5C449C026010A009BA018ADFE046446742CDEA932B21E172DE4F33876FC02EEDE1F55F1F943028D2550461977D4B977F2CC25140A79EBCC350D726E872309EBB88CF11201FE592F021400F522CB74AB22208BA1';
wwv_flow_imp.g_varchar2_table(209) := 'C45BBB0175C384C5A7542AE2ECF92BB876F3B1454C069340ED08C88B7D6EDE1EC4B9F3976C3DE72FE7B23CE71F8DB5D7CE08A64402352040015003884CA2B604E44629374CCDC69AE8E5720997AFDED0DFB4565B2B981A09BC4A405AFE97AFDDC7C54B37';
wwv_flow_imp.g_varchar2_table(210) := '6067795F3987E55C9673FAD5D4B8C70E01C6A91F010A80FAB165CACB2020374C7DA6B40D112077E21B376FE3E4D95BC8E68ACBC89587928031814CB6806327AFE386FE56BFB271C4272152F9CB392CE7F2935DFC45028E224001E0A8E2A031CF13903901';
wwv_flow_imp.g_varchar2_table(211) := 'C9F601C86353CFEF37FAFEE0C1039C387D0DB35C35D00811F757494066FA1F3F75058383F65E551D0886906C5F616BB5CB2A4DF2C96174B39E0402F54C9C6993C07209845A62684DF621180ADB4A6A7474447F1E7B7064C6567C4622012B028F0627F0F1';
wwv_flow_imp.g_varchar2_table(212) := 'F18B181F1FB78AAA8707836175CEF6F3CD7EE0C7E90428009C5E42B44FBF914A6B4A6EAC767064330B387EE28C3E2F40266CD939867148E06502F97C11E72EDCC2F193E791CBA65F0E5EF26F3947E55C0DB5F0B5BE4B02AA7027A3D7970005407DF932F5';
wwv_flow_imp.g_varchar2_table(213) := '1A1108044268EB5C859670CC568A52F1DFB875071F1EBF8CF9052E1F6C0B1A233D2330B790C2B1531771FBEE8367FBACBEB484E3FA391A50DDFF5671194E024E204001E08452A00DB608C8A4AAD664BF1201715BF16572E0D8E8A81A123887B109EB55DA';
wwv_flow_imp.g_varchar2_table(214) := 'EC25CA58DE2650C6D0C838DEFFF02C4647276DBB2AF3555ADBFAA169BCA5DA8666199111EA4D80676BBD0933FD9A12D0024148176B249AB49D6E3ABD800F3F3E836B371FA164E7D92DDB2933A29708144B055CB874139FA8F1FE4CC67EAF5134D60E56FE';
wwv_flow_imp.g_varchar2_table(215) := '5E3A13FCE30B05807FCADA539ECA92AAB2681060BD6A20D447160DBA7CF526CE5EB889B9057BE3B9EA30FEF8824019B37333F8E893F3B879FB91EA38B27EC46F118B063907E3AD3D8B7FF2FF9A126062F5274001507FC6CCA14E0464811569790502217B';
wwv_flow_imp.g_varchar2_table(216) := '39A8D6FFBD7B8FD48DFE1C1E0D8ED93B86B13C4DA0542CE0DEFD479037F98D8DDB7F7244CE3939F7E41CF434203AE7690214009E2E5EEF3B276BABCBE4C048B4CDB6B30BAA07E0F8C98B78FFE30B189FE05B056D83F350C472B988E19111BCFBE1199C3E';
wwv_flow_imp.g_varchar2_table(217) := '7713D96CC1B67772AEC93927E79EED8318B142028CDE080214008DA0CC3CEA4A405A63D20D2B9B1608DACE6B6C6C1C9F9CB88073976E2355C198AFED0C18D18104CA989F9FC7B9F3D771FCE4554C4DCFDBB651CE2D39C7640BD8ED75B29D3A239240E309';
wwv_flow_imp.g_varchar2_table(218) := '5000349E3973AC03014D53E3B1B176B4B5AF443014B19D432E97C3EDDBF7F1DEFB67F078681C76477F6D67C0888E215054DDFD77EF3FC07B1F9DC59DFBC328144BB66D93734ACE2D99F0A769F6E69DD84E9C115F21C01D8D214001D018CECCA5410482A1';
wwv_flow_imp.g_varchar2_table(219) := 'B012012B10516240ABE091AC543A8D63272EE203352C3031C9618106155743B279DADDFFDE07A771E6DC6D643279DBF9CA392413FDDADA572861696F354ADB893322093499000540930B80D9D79E80160822D1DA03BDAB36D852410665C8B0C087C7CEE3';
wwv_flow_imp.g_varchar2_table(220) := 'C2E53B5848E7D82350013DA7452D97CBAA8B7F0667CE5FC38953D73035B35091892226E5653E32D14FCEA98A0E66E46510E0A18D224001D028D2CCA7E10464AD80F6CED588AADE804A322FE4F3B879EB1E7EF8EE715CBE7257B518ED3F135E493E8C5B2F';
wwv_flow_imp.g_varchar2_table(221) := '0265CCC938FF856B78F78333B8777F04F942656F899473A6AD631564819F7A59C97449A0D90428009A5D02CCBFAE04A40B577A025ADBFA212D3A4083DD4F2E97C7F59B77F1DD1F1CC7A97337313D9BB27B28E335814059F5D74C4C4EE3F8A9CBF8DE0F4F';
wwv_flow_imp.g_varchar2_table(222) := 'E1CEBD21C892D0F64DD1D43912D117F5917346AB600809FCD48C00136A1C010A80C6B1664E4D24202D3969D1C5135DA8B43BB75828E0FEFD8778FFA3D3387BE116A655577249752F37D11D66FD1C01298BB189191C3F79051F7E72018F1E8FA25CB63FC1';
wwv_flow_imp.g_varchar2_table(223) := '4F9292CA3E96E8849C2372AEC83E6E24E0750214005E2F61FAF78C80DCE465425747D75A7D5840FE7E1668E34B5EF508DCB9FB400981533873EEBA12027CBF800D6C758B222DFED1B12935BE7F091F7C74068F0747505062AD920CE51C90E7FAE59C88C5';
wwv_flow_imp.g_varchar2_table(224) := '3BA1695A2587336ECD0930C14612A00068246DE6E508029AEADA952E5E1916587CBB606537FD7CBE88FB0F06F1A3F74FE3A3E397303A36AD3A9F2B6B713A02844B8D28974A181A9954E3FBE7F0C127E754C53FA65AFC953EC0A941DEDE27E74022D9834A';
wwv_flow_imp.g_varchar2_table(225) := '7B855C8A8E6693C00B0428005EC0C13FFC44402A0079B150BCB51BD02A1301509F92AA88868747F1D1B1B378EFC373B871FB3166E752158E3BAB84F86349A0A858CF28B6D76F3DC20F95F03A76E23C2627A7A06A7ECB635F89A0CA5ACA3CD93EA08B00A0';
wwv_flow_imp.g_varchar2_table(226) := 'F2B2073F7521C0441B4B8002A0B1BC999BE30868FA704047E75A48177020D852B185A552191313D3B878E9BA1202A771EAEC153C1E1A432E97AB382D1EF02281742683878F4770F2F465BCFFE1295CBA7C431F7A11E62FC6B4FE4BCA56CA58CA5A66F983';
wwv_flow_imp.g_varchar2_table(227) := '153FF8F137010A007F973FBD7F4220100C2196E8D25F351C8D75A0DA2EE15C2E8F878F4670ECC4257CF7072771FCD4350C0E4FA8B1E9CA1E43838F3F328EFF68701C1F9FBC82EFFDE0941AE3BF8CC78322A8ECAFD7FF3CBE4020A4BFB52FD9BE422F6329';
wwv_flow_imp.g_varchar2_table(228) := '6BF0E3400234A9D10428001A4D9CF9399A4050F50048F7B04C0A8B27BA21954775069791CF65F1E8F1208E9FBC80BFFDD1719C3E77030F1E4D607A36835C9E82E029D77CA18499B90CEE3D1C55BD2757F1FD1F9D5095FE450C0D0E235FA8BE1745CA4ECA';
wwv_flow_imp.g_varchar2_table(229) := 'B0BD6B0DE4B794EDD33CF99B044800A000E05940024B10D0B480DE6A94B7BEC984C160C8FEFB055E4E4EBAABD32955C1DD7F8453672EE0E36367D5EF6BB876E3118647A790554305651F3D565852E3F9994C162363D33A8393A7AFEAAF683E7DF632EE3F';
wwv_flow_imp.g_varchar2_table(230) := '18C28262B51C1E525652665276F2D48794E5CB65C2BF9D478016359E000540E399334717110848F771AC5D1F1A90566440F5102CC77CA9D8D2E93486864770F9EA0D7C74EC1CFEE60767F0EE479770F1EA432508669520A8AEAB7B3976D5FBD88C1A1A19';
wwv_flow_imp.g_varchar2_table(231) := '1C9EC285CB0FF0FEC797F1B73F3C8D0F3F39AB331016E974AABA097DCF192E652365245DFD5155665276CF05F32B0990C04B0428005E02C23F49602902814050EF11E8E85CA3AF14175A468FC00BE9AB967F3E97C2E4C4186EDCB8894F8E9FC6F77F780C';
wwv_flow_imp.g_varchar2_table(232) := '3F7CFF8CFE9AE27B0F863136318BF9544E1F369067DF5F38DE617FC8D0C6DC420EA3E3B39037EEC9C2493F52BE7CFF07C770ECC439DCBC750B13CAD77C3EB3EC0AFFA9EB5216F2389F948DB4F8A5AC9E86F1B75B08D0CE6610A000680675E6E95E029AA6';
wwv_flow_imp.g_varchar2_table(233) := 'AF0F9FEC5809D922CF5A9A1A6AF12995CAC86473989A9AC6EDDBF771E6DC357CF8F139356C701EA7CF5EC5C54BB771EBCE430C0E8D616A7A1669D59B90CBE750281650525DEBE57209F51009926649A55D2A15F5BC24CF74268D99D9393C1E1AC5CD3B0F';
wwv_flow_imp.g_varchar2_table(234) := '70E1D24DDDC693A72EEAF69E3B7F0DB270D2A4F225AB7A00CA4AECD482115419486B5F5AF9C927E5A0AFDEA7F6831F122001DB0402B66332220990C033029A16404B4B4C7FEB605BC72AFDB7FC8D1A574265BDD22D606E6E4E55FAAAA2BDFD00E72FAA9E';
wwv_flow_imp.g_varchar2_table(235) := '821317F1C3F74EE1FFFFDE317CEF0727F0C1C76771F6C2755CBFF500F7EE0F4196C31D1A19572DF129C8EB8DA767E6313B9F56E3EB59A4B37964F305C80B72A4C52E7FA7D239CC2D645485BE80C9A939D5EB30A386232655E53E86078F4670F7DE20AEDF';
wwv_flow_imp.g_varchar2_table(236) := '7C8033E7AFEB79499EDFFDDB63F8FE8F4EAA96FD255CB8780B376F8B301955C26406C5621E623B6AF9516C85B1BCE95198CB38BFFCADA9B2A865364CABF10498637308500034873B73F5108140308448AC4DEF1190A70712C95EC822438DA898CAAA552D';
wwv_flow_imp.g_varchar2_table(237) := '3D069393737AC57FF5DA5D25106EE0F4B9AB3879FA0A8E9FBC844F4E9CC787C7CEE2C38F4EE3BD0F4FE1DDF74EE2476AFBA1DAE4F7BBEF9FC27B1F9CC4071F9EC6076A5CFEE3E3E7F463E4D85367AE407A21A4757FEDFA5DDC5743129297E4595279D7BB';
wwv_flow_imp.g_varchar2_table(238) := '1885A1B014A6C236A95AFCB2742FBBF9C10F092C9B0005C0B211320112F894804C3C930A4AC6A45BDB07F479033246AD05822A526D86095442863F253584502C965028149157ADFC9CEA7ACF4A8B3F93473A9353430659A4D2192C2CA4313F9FC2FC420A';
wwv_flow_imp.g_varchar2_table(239) := 'A9541AA974568567915571247E3E575069C85654AD79D94A6A88A1D2E5760DCD3409D020AC84998CE70B4361294C038190C9710C722F015ADE2C021400CD22CF7C3D4D406FB9AA21029995DED6B91AED1DAB9148F62CF60CE862C0D3EE57EC9CA6982CB6';
wwv_flow_imp.g_varchar2_table(240) := 'F47B7456C24CD8B18BBF62943C80046C13A000B08D8A1149A07A02FA3041540D13B4AF8074654B05174B742B41908084011AFCF3D1749F5BC209088336259084893CBEA7B7F4D5900AF8F10D013ADA3C021400CD63CF9C7D4A40D302902EEE58BC034935';
wwv_flow_imp.g_varchar2_table(241) := '4CD09AEC47BCB50BE14802BA18D03C2806944FE29BF828BE8ACFE2BB301016C204FC90000934940005404371333312789540A8258A68AC03AD6D03E8E85AA777812792BD08479308065B005579C26D1F65B3D82E3E882FED6A08447C131FC557F1D96D2E';
wwv_flow_imp.g_varchar2_table(242) := 'D1DE7A10609ACD244001D04CFACC9B049620100C851151C30589D65E243B56EA82A04D1E354CF62116EFD4C35AC271BD17415AD58086C67F34BDB7425AEF624B24D606792C4F26EC25DB176D4E2ADBC507F1457C023F2440028E224001E0A8E2A03124F0';
wwv_flow_imp.g_varchar2_table(243) := '29014DD31008842095A7B49823D12462892E488B3AD9BE02AD4F860FE4EFA82E0C9290CA58E24AC51C0C45100C861108B640D2914D0B04A16901684B6D2A2CA0F2D337754C501D2B69485A92A6A42D36485E92A774E38B0D628B54F4D1583B64419E9670';
wwv_flow_imp.g_varchar2_table(244) := '0C412562241D4D6B8638013F2E2140339B4B20D0DCEC993B099040B504A482958A592AE5B82E0CFA2095719BEA2D68EB5C8D76D9BAD6A0A36B2D3ABAD7E95B67F77A74F6BCB6F4A6C29EC69363DAD5B19286A425694ADA09D50B2179499E92B7D850ADFD';
wwv_flow_imp.g_varchar2_table(245) := '3C8E0448A0B90428009ACB9FB993000990804F09D0ED6613A000687609307F122001122001126802010A802640679624400224E07702F4BFF90428009A5F06B480044880044880041A4E8002A0E1C8992109900009F89D00FD7702010A002794026D2001';
wwv_flow_imp.g_varchar2_table(246) := '1220011220810613A0006830706647022440027E2740FF9D418002C019E5402B48800448800448A0A10428001A8A9B999100099080DF09D07FA710A000704A49D00E122001122001126820010A8006C2665624400224E07702F4DF390428009C5316B484';
wwv_flow_imp.g_varchar2_table(247) := '044880044880041A468002A061A8991109900009F89D00FD7712010A002795066D21011220011220810611A0006810686643022440027E2740FF9D458002C059E5416B48800448800448A02104C5F1E9C6000007364944415428001A8299999000099080';
wwv_flow_imp.g_varchar2_table(248) := 'DF09D07FA711A000705A89D01E122001122001126800010A800640661624400224E07702F4DF790428009C5726B48804488004488004EA4E8002A0EE88990109900009F89D00FD7722010A0027960A6D22011220011220813A13A000A83360264F022440';
wwv_flow_imp.g_varchar2_table(249) := '027E2740FF9D498002C099E542AB48800448800448A0AE042800EA8A97899300099080DF09D07FA712A000706AC9D02E12200112200112A823010A803AC265D224400224E07702F4DFB90428009C5B36B48C04488004488004EA468002A06E6899300990';
wwv_flow_imp.g_varchar2_table(250) := '0009F89D00FD7732010A0027970E6D23011220011220813A11A000A81358264B022440027E2740FF9D4D8002C0D9E543EB48800448800448A02E042800EA8295899200099080DF09D07FA713A000707A09D13E12200112200112A803010A803A40659224';
wwv_flow_imp.g_varchar2_table(251) := '400224E07702F4DFF90428009C5F46B490044880044880046A4E8002A0E648992009900009F89D00FD7703010A003794126D24011220011220811A13A000A831502647022440027E2740FFDD418002C01DE5442B49800448800448A0A60428006A8A9389';
wwv_flow_imp.g_varchar2_table(252) := '9100099080DF09D07FB710A000704B49D14E12200112200112A821010A801AC2645224400224E07702F4DF3D042800DC5356B494044880044880046A468002A06628991009900009F89D00FD7713010A003795166D25011220011220811A11A000A81148';
wwv_flow_imp.g_varchar2_table(253) := '2643022440027E2740FFDD458002C05DE5456B49800448800448A0260428006A8291899000099080DF09D07FB711A000705B89D15E12200112200112A801010A801A40641224400224E07702F4DF7D042800DC5766B49804488004488004964D800260D9';
wwv_flow_imp.g_varchar2_table(254) := '08990009900009F89D00FD7723010A0037961A6D26011220011220816512A0005826401E4E022440027E2740FFDD498002C09DE546AB49800448800448605904280096858F079300099080DF09D07FB712A000706BC9D16E122001122001125806010A80';
wwv_flow_imp.g_varchar2_table(255) := '65C0E3A124400224E07702F4DFBD042800DC5B76B49C04488004488004AA26400150353A1E48022440027E2740FFDD4C8002C0CDA547DB49800448800448A04A0214005582E36124400224E07702F4DFDD042800DC5D7EB49E04488004488004AA224001';
wwv_flow_imp.g_varchar2_table(256) := '5015361E44022440027E2740FFDD4E8002C0ED2548FB49800448800448A00A0214005540E32124400224E07702F4DFFD042800DC5F86F480044880044880042A2640015031321E40022440027E2740FFBD408002C00BA5481F48800448800448A0420214';
wwv_flow_imp.g_varchar2_table(257) := '001502637412200112F03B01FAEF0D021400DE28477A41022440022440021511A000A80817239300099080DF09D07FAF10A000F04A49D20F12200112200112A88000054005B0189504488004FC4E80FE7B8700058077CA929E90000990000990806D0214';
wwv_flow_imp.g_varchar2_table(258) := '00B651312209900009F89D00FDF712010A002F95267D21011220011220019B0428006C82623412200112F03B01FAEF2D021400DE2A4F7A4302244002244002B6085000D8C2C44824400224E07702F4DF6B042800BC56A2F487044880044880046C10A000';
wwv_flow_imp.g_varchar2_table(259) := 'B001895148800448C0EF04E8BFF708500078AF4CE911099000099000095812A000B044C40824400224E07702F4DF8B042800BC58AAF489044880044880042C0850005800623009900009F89D00FDF726010A006F962BBD220112200112200153021400A6';
wwv_flow_imp.g_varchar2_table(260) := '781848022440027E2740FFBD4A8002C0AB254BBF48800448800448C084000580091C069100099080DF09D07FEF12A000F06ED9D23312200112200112302440016088860124400224E07702F4DFCB042800BC5CBAF48D044880044880040C0850001880E1';
wwv_flow_imp.g_varchar2_table(261) := '6E12200112F03B01FAEF6D021400DE2E5F7A47022440022440024B12A00058120B779200099080DF09D07FAF13A000F07A09D33F1220011220011258820005C01250B88B04488004FC4E80FE7B9F000580F7CB981E92000990000990C02B0428005E41C2';
wwv_flow_imp.g_varchar2_table(262) := '1D24400224E07702F4DF0F042800FC50CAF491044880044880045E224001F01210FE49022440027E2740FFFD418002C01FE54C2F49800448800448E0050214002FE0E01F24400224E07702F4DF2F042800FC52D2F493044880044880049E234001F01C0C';
wwv_flow_imp.g_varchar2_table(263) := '7E2501122001BF13A0FFFE214001E09FB2A6A724400224400224F08C0005C03314FC42022440027E2740FFFD448002C04FA54D5F49800448800448E009010A802720F88B04488004FC4E80FEFB8B000580BFCA9BDE92000990000990804E800240C7C0FF';
wwv_flow_imp.g_varchar2_table(264) := '48800448C0EF04E8BFDF085000F8ADC4E92F09900009900009280214000A027F48800448C0EF04E8BFFF085000F8AFCCE93109900009900009800280270109900009F89E0001F8910005801F4B9D3E930009900009F89E000580EF4F0102200112F03B01';
wwv_flow_imp.g_varchar2_table(265) := 'FAEF4F021400FE2C777A4D0224400224E0730214003E3F01E83E099080DF09D07FBF12A000F06BC9D36F1220011220015F13A000F075F1D379122001BF13A0FFFE254001E0DFB2A7E72440022440023E264001E0E3C2A7EB2440027E2740FFFD4C8002C0';
wwv_flow_imp.g_varchar2_table(266) := 'CFA54FDF4980044880047C4B8002C0B7454FC7498004FC4E80FEFB9BC07F040000FFFF448DC90300000006494441540300CE1CA9F0F7B45DF30000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(24189755394041085107)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(24189756880706085109)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/security/authorizations/administração
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(911000000000201)
,p_name=>unistr('Administra\00E7\00E3o')
,p_static_id=>unistr('administra\00E7\00E3o')
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return pkg_seguranca.tem_perfil(''ADMIN'');')).to_clob
,p_error_message=>'Acesso reservado a administradores.'
,p_caching=>'BY_USER_BY_SESSION'
);
end;
/
prompt --application/shared_components/security/authorizations/gestão
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(911000000000200)
,p_name=>unistr('Gest\00E3o')
,p_static_id=>unistr('gest\00E3o')
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return pkg_seguranca.tem_perfil(''ADMIN,GERENTE'');')).to_clob
,p_error_message=>'Acesso reservado a gerentes e administradores.'
,p_caching=>'BY_USER_BY_SESSION'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24192351930213088763)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(24192351930213088763)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(24192352659088088765)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(24192352257846088764)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/erp_cargos_nome
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24190011763590087900)
,p_lov_name=>'ERP_CARGOS.NOME'
,p_static_id=>'erp-cargos-nome'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ERP_CARGOS'
,p_return_column_name=>'CARGO_ID'
,p_display_column_name=>'NOME'
,p_default_sort_column_name=>'NOME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:O6wmlcdpfoduG_OjQ2LCpIFZMCHhVOQQBr7uNH5FkwM'
,p_created_on=>wwv_flow_imp.dz('20261214153325Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153325Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/user_interface/lovs/erp_categorias_nome
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24189948665462087001)
,p_lov_name=>'ERP_CATEGORIAS.NOME'
,p_static_id=>'erp-categorias-nome'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ERP_CATEGORIAS'
,p_return_column_name=>'CATEGORIA_ID'
,p_display_column_name=>'NOME'
,p_default_sort_column_name=>'NOME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:bUK2d-Zs56YGKJWxcv6afp2UJUkAYTbKp6OQhcIHGy4'
,p_created_on=>wwv_flow_imp.dz('20261214153316Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153316Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/user_interface/lovs/erp_clientes_nome
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24192272512759088624)
,p_lov_name=>'ERP_CLIENTES.NOME'
,p_static_id=>'erp-clientes-nome'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ERP_CLIENTES'
,p_return_column_name=>'CLIENTE_ID'
,p_display_column_name=>'NOME'
,p_default_sort_column_name=>'NOME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:7Mb3UWiggXKd5qmIfhpXtOjfAUVf4pcecMQAGWkssV8'
,p_created_on=>wwv_flow_imp.dz('20261214153333Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/user_interface/lovs/erp_departamentos_nome
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24190012436793087901)
,p_lov_name=>'ERP_DEPARTAMENTOS.NOME'
,p_static_id=>'erp-departamentos-nome'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ERP_DEPARTAMENTOS'
,p_return_column_name=>'DEPARTAMENTO_ID'
,p_display_column_name=>'NOME'
,p_default_sort_column_name=>'NOME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:F1_B5B-o25J4YQgGHgKHgq_qG162zgyYZIt4-2LjUnY'
,p_created_on=>wwv_flow_imp.dz('20261214153325Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153325Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/user_interface/lovs/erp_faturas_numero
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24190038328716088135)
,p_lov_name=>'ERP_FATURAS.NUMERO'
,p_static_id=>'erp-faturas-numero'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ERP_FATURAS'
,p_return_column_name=>'FATURA_ID'
,p_display_column_name=>'NUMERO'
,p_default_sort_column_name=>'NUMERO'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:ykZkp7-LGHO-BrtSL6cSKqrqIVAWBrJSiskYqskhkoI'
,p_created_on=>wwv_flow_imp.dz('20261214153328Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153328Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/user_interface/lovs/erp_funcionarios_nome
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24192272706758088625)
,p_lov_name=>'ERP_FUNCIONARIOS.NOME'
,p_static_id=>'erp-funcionarios-nome'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ERP_FUNCIONARIOS'
,p_return_column_name=>'FUNCIONARIO_ID'
,p_display_column_name=>'NOME'
,p_default_sort_column_name=>'NOME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:UTQsPGbntfO_yLtopz5My2sjIdXQo-jQ9jZl98c_jmE'
,p_created_on=>wwv_flow_imp.dz('20261214153333Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/user_interface/lovs/erp_produtos_sku
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24190038196395088135)
,p_lov_name=>'ERP_PRODUTOS.SKU'
,p_static_id=>'erp-produtos-sku'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ERP_PRODUTOS'
,p_return_column_name=>'PRODUTO_ID'
,p_display_column_name=>'SKU'
,p_default_sort_column_name=>'SKU'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:YleLj6fRQJBbiIJKa5enm-BzAEI3GwlmQnt5QriaCmQ'
,p_created_on=>wwv_flow_imp.dz('20261214153328Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153328Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/user_interface/lovs/erp_usuarios_username
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(24190011047502087897)
,p_lov_name=>'ERP_USUARIOS.USERNAME'
,p_static_id=>'erp-usuarios-username'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'ERP_USUARIOS'
,p_return_column_name=>'USERNAME'
,p_default_sort_column_name=>'USERNAME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:EVplkadv6VFyM8RJO6Jaxjgee3YAWaASXA0d05Nfjkg'
,p_created_on=>wwv_flow_imp.dz('20261214153325Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153325Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(24189757161022085110)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(24189751347748085094)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24190067315098088387)
,p_short_name=>'Auditoria'
,p_static_id=>'auditoria'
,p_link=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>9
,p_created_on=>wwv_flow_imp.dz('20261214153330Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153330Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24189916843750086061)
,p_short_name=>'Clientes'
,p_static_id=>'clientes'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153307Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24192281097968088659)
,p_short_name=>'Faturas'
,p_static_id=>'faturas'
,p_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10
,p_created_on=>wwv_flow_imp.dz('20261214153333Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24190029038963087947)
,p_short_name=>unistr('Funcion\00E1rios')
,p_static_id=>unistr('funcion\00E1rios')
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
,p_created_on=>wwv_flow_imp.dz('20261214153326Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153326Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24189751549886085094)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24190044194494088155)
,p_short_name=>'Movimentos de Estoque'
,p_static_id=>'movimentos-de-estoque'
,p_link=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>8
,p_created_on=>wwv_flow_imp.dz('20261214153328Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153328Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(24189966308851087048)
,p_short_name=>'Produtos'
,p_static_id=>'produtos'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153317Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(24189752247245085096)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>4194319937007846
,p_default_page_template=>4075783602716660119
,p_default_dialog_template=>2103835248774687739
,p_error_template=>2104585595298951431
,p_printer_friendly_template=>4075783602716660119
,p_login_template=>2104585595298951431
,p_default_button_template=>4075790603270660137
,p_default_region_template=>4075786578761660127
,p_default_chart_template=>4075786578761660127
,p_default_form_template=>4075786578761660127
,p_default_reportr_template=>4075786578761660127
,p_default_wizard_template=>4075786578761660127
,p_default_menur_template=>2534890969069732905
,p_default_listr_template=>4075786578761660127
,p_default_irr_template=>2103954283454391425
,p_default_report_template=>2542081983073888486
,p_default_label_template=>1612549609962752680
,p_default_menu_template=>4075790987805660140
,p_default_list_template=>4075788786379660133
,p_default_top_nav_list_temp=>2530182346535839887
,p_default_side_nav_list_temp=>2471166859590295591
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2129856781885180476
,p_default_dialogr_template=>4504868307683981366
,p_default_option_label=>1612549609962752680
,p_default_required_label=>1612549789555753698
,p_default_navbar_list_template=>2850970698196720012
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.2/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4075791579648660165,2000,'universal-theme',8842.262)
,p_version_scn=>'SH256:_ZA2OCAT0oe8zXeYXS4pqku9eJXOHXBko77-CJUyv6E'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(24189750560347085092)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(24189756251762085108)
,p_build_option_name=>'Feature: About Page'
,p_static_id=>'feature-about-page'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:XJT0LyDPwECBH8IlgFn2KNvjd0rsRDXoOWkE0Llo7dI'
,p_feature_identifier=>'APPLICATION_ABOUT_PAGE'
,p_build_option_comment=>'About this application page.'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/erp_users
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(24195243595464140312)
,p_name=>'ERP Users'
,p_static_id=>'erp-users'
,p_scheme_type=>'NATIVE_CUSTOM'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'authentication_function', 'pkg_seguranca.autenticar',
  'enable_legacy_attributes', 'N')).to_clob
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:b24jkLuCbanPCWByAgMvDDuTZ7NMN92Nsdq1NTGbttU'
,p_created_on=>wwv_flow_imp.dz('20261214154209Z')
,p_updated_on=>wwv_flow_imp.dz('20261214154234Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(24189750814553085092)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261214153257Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261214153257Z')
,p_created_by=>'DEVELOPER'
,p_last_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Enterprise ERP'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261214153258Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261214185907Z')
,p_created_by=>'DEVELOPER'
,p_last_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24189771320031085187)
,p_plug_name=>'Enterprise ERP'
,p_static_id=>'enterprise-erp'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214153258Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153258Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24192351592959088763)
,p_plug_name=>'Dashboard'
,p_static_id=>'page-navigation'
,p_title=>'Dashboard'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>'return pkg_dashboard.render;'
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214185907Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Clientes'
,p_alias=>'CLIENTES'
,p_step_title=>'Clientes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261214153301Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_last_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24189916233352086060)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24189751347748085094)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153307Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24189910357307086030)
,p_plug_name=>'Clientes'
,p_static_id=>'clientes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ERP_CLIENTES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24189910422877086030)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:RP:P3_CLIENTE_ID:\#CLIENTE_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>24189910422877086030
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189914183634086052)
,p_db_column_name=>'ATIVO'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Ativo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189913730190086051)
,p_db_column_name=>'CIDADE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Cidade'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189911669029086038)
,p_db_column_name=>'CLIENTE_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Cliente ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189914566025086055)
,p_db_column_name=>'CRIADO_EM'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Criado Em'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189912874188086046)
,p_db_column_name=>'EMAIL'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Email'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189912435188086044)
,p_db_column_name=>'NIF'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Nif'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189912069719086041)
,p_db_column_name=>'NOME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Nome'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189913262228086048)
,p_db_column_name=>'TELEFONE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Telefone'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24192281747558088661)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'NOME:NIF:EMAIL:TELEFONE:CIDADE:ATIVO:CRIADO_EM'
,p_sort_column_1=>'NOME'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261214153333Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24189914961718086057)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24189910357307086030)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:3::'
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153307Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(24189915354248086058)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(24189910357307086030)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153307Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24189915731610086059)
,p_event_id=>wwv_flow_imp.id(24189915354248086058)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(24189910357307086030)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214153307Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153307Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>'Cliente'
,p_alias=>'CLIENTE'
,p_page_mode=>'MODAL'
,p_step_title=>'Cliente'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24189779326704085489)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24189773037959085475)
,p_plug_name=>'Cliente'
,p_static_id=>'cliente'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ERP_CLIENTES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24189779707516085490)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24189779326704085489)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(24189780228739085491)
,p_button_id=>wwv_flow_imp.id(24189779707516085490)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_stop_execution_on_error=>true
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24189781957922085493)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24189779326704085489)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_CLIENTE_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24189781087831085492)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(24189779326704085489)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P3_CLIENTE_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_security_scheme=>wwv_flow_imp.id(911000000000200)
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24189781500500085492)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(24189779326704085489)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_CLIENTE_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189775775329085482)
,p_name=>'P3_ATIVO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_item_source_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_prompt=>'Ativo'
,p_source=>'ATIVO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189775338123085482)
,p_name=>'P3_CIDADE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_item_source_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_prompt=>'Cidade'
,p_source=>'CIDADE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189773359764085477)
,p_name=>'P3_CLIENTE_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_item_source_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_source=>'CLIENTE_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189776163338085483)
,p_name=>'P3_CRIADO_EM'
,p_source_data_type=>'TIMESTAMP'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_item_source_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_prompt=>'Criado Em'
,p_source=>'CRIADO_EM'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189774524092085480)
,p_name=>'P3_EMAIL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_item_source_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_prompt=>'Email'
,p_source=>'EMAIL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>150
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189774105727085479)
,p_name=>'P3_NIF'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_item_source_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_prompt=>'Nif'
,p_source=>'NIF'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>9
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189773775476085478)
,p_name=>'P3_NOME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_item_source_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_prompt=>'Nome'
,p_source=>'NOME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>150
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189774990377085481)
,p_name=>'P3_TELEFONE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_item_source_plug_id=>wwv_flow_imp.id(24189773037959085475)
,p_prompt=>'Telefone'
,p_source=>'TELEFONE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(24189776515493085485)
,p_validation_name=>'P3_CRIADO_EM must be timestamp'
,p_static_id=>'p3-criado-em-must-be-timestamp'
,p_validation_sequence=>70
,p_validation=>'P3_CRIADO_EM'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(24189776163338085483)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24189783192025085495)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>24189783192025085495
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24189782318780085493)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(24189773037959085475)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Cliente'
,p_static_id=>'initialize-form-cliente'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>24189782318780085493
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24189782778766085494)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(24189773037959085475)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Cliente'
,p_static_id=>'process-form-cliente'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>24189782778766085494
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Produtos'
,p_alias=>'PRODUTOS1'
,p_step_title=>'Produtos'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261214153316Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_last_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24189965740143087047)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24189751347748085094)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153317Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24189959071285087016)
,p_plug_name=>'Produtos'
,p_static_id=>'produtos'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ERP_PRODUTOS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24189959106540087016)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:RP:P5_PRODUTO_ID:\#PRODUTO_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>24189959106540087016
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189963963645087043)
,p_db_column_name=>'ATIVO'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Ativo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189961530462087030)
,p_db_column_name=>'CATEGORIA_ID'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Categoria'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(24189948665462087001)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189962334556087034)
,p_db_column_name=>'CUSTO'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Custo'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189961128312087028)
,p_db_column_name=>'NOME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Nome'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189961930377087032)
,p_db_column_name=>'PRECO'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Preco'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189960350176087023)
,p_db_column_name=>'PRODUTO_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Produto ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189960731885087026)
,p_db_column_name=>'SKU'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Sku'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189963131966087039)
,p_db_column_name=>'STOCK_ATUAL'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Stock Atual'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189963502499087041)
,p_db_column_name=>'STOCK_MINIMO'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Stock Minimo'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24189962757149087037)
,p_db_column_name=>'TAXA_IVA'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Taxa Iva'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24192293579429088679)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'SKU:NOME:CATEGORIA_ID:PRECO:CUSTO:TAXA_IVA:STOCK_ATUAL:STOCK_MINIMO:ATIVO'
,p_sort_column_1=>'SKU'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261214153333Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153333Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24189964440584087046)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24189959071285087016)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:5::'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153317Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(24189964877874087046)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(24189959071285087016)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153317Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24189965253770087047)
,p_event_id=>wwv_flow_imp.id(24189964877874087046)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(24189959071285087016)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214153317Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153317Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/pages/page_00005
begin
wwv_flow_imp_page.create_page(
 p_id=>5
,p_name=>'Produtos'
,p_alias=>'PRODUTOS'
,p_page_mode=>'MODAL'
,p_step_title=>'Produtos'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(911000000000200)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24189954772858087009)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24189946866733086996)
,p_plug_name=>'Produtos'
,p_static_id=>'produtos'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ERP_PRODUTOS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24189955192741087010)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24189954772858087009)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(24189955692144087011)
,p_button_id=>wwv_flow_imp.id(24189955192741087010)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_stop_execution_on_error=>true
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24189957186906087013)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24189954772858087009)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_PRODUTO_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24189956117962087012)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(24189954772858087009)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P5_PRODUTO_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24189956797534087013)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(24189954772858087009)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_PRODUTO_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189951391639087006)
,p_name=>'P5_ATIVO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_item_source_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_prompt=>'Ativo'
,p_source=>'ATIVO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189948567400087001)
,p_name=>'P5_CATEGORIA_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_item_source_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_prompt=>'Categoria'
,p_source=>'CATEGORIA_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'ERP_CATEGORIAS.NOME'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189949703446087004)
,p_name=>'P5_CUSTO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_item_source_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_prompt=>'Custo'
,p_source=>'CUSTO'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189948195677087000)
,p_name=>'P5_NOME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_item_source_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_prompt=>'Nome'
,p_source=>'NOME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>150
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189949359196087003)
,p_name=>'P5_PRECO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_item_source_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_prompt=>'Preco'
,p_source=>'PRECO'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189947111769086998)
,p_name=>'P5_PRODUTO_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_item_source_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_source=>'PRODUTO_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189947766301086999)
,p_name=>'P5_SKU'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_item_source_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_prompt=>'Sku'
,p_source=>'SKU'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>30
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189950503799087005)
,p_name=>'P5_STOCK_ATUAL'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_item_source_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_prompt=>'Stock Atual'
,p_source=>'STOCK_ATUAL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_read_only_when_type=>'ALWAYS'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189950951143087006)
,p_name=>'P5_STOCK_MINIMO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_item_source_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_prompt=>'Stock Minimo'
,p_source=>'STOCK_MINIMO'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189950116613087004)
,p_name=>'P5_TAXA_IVA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_item_source_plug_id=>wwv_flow_imp.id(24189946866733086996)
,p_prompt=>'Taxa Iva'
,p_source=>'TAXA_IVA'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24189958306594087015)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>24189958306594087015
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24189957597961087014)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(24189946866733086996)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Produtos'
,p_static_id=>'initialize-form-produtos'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>24189957597961087014
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24189957951285087014)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(24189946866733086996)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Produtos'
,p_static_id=>'process-form-produtos'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>24189957951285087014
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>unistr('Funcion\00E1rios')
,p_alias=>unistr('FUNCION\00C1RIOS')
,p_step_title=>unistr('Funcion\00E1rios')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(911000000000200)
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24190028405919087946)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24189751347748085094)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24190021096204087917)
,p_plug_name=>'Funcionarios'
,p_static_id=>unistr('funcion\00E1rios')
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ERP_FUNCIONARIOS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24190021179357087917)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:RP:P7_FUNCIONARIO_ID:\#FUNCIONARIO_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>24190021179357087917
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190026760315087942)
,p_db_column_name=>'ATIVO'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Ativo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190025188937087932)
,p_db_column_name=>'CARGO_ID'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Cargo'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(24190011763590087900)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190026364083087939)
,p_db_column_name=>'DATA_ADMISSAO'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Data Admissao'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190025502586087935)
,p_db_column_name=>'DEPARTAMENTO_ID'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Departamento'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(24190012436793087901)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190023307948087928)
,p_db_column_name=>'EMAIL'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Email'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190022496637087923)
,p_db_column_name=>'FUNCIONARIO_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Funcionario ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190022825836087926)
,p_db_column_name=>'NOME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Nome'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190025916739087937)
,p_db_column_name=>'SALARIO'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Salario'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190024731800087930)
,p_db_column_name=>'USERNAME'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Username'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(24190011047502087897)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24192311029205088699)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'NOME:EMAIL:USERNAME:CARGO_ID:DEPARTAMENTO_ID:SALARIO:DATA_ADMISSAO:ATIVO'
,p_sort_column_1=>'NOME'
,p_sort_direction_1=>'ASC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24190027124063087944)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24190021096204087917)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:7::'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(24190027553202087945)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(24190021096204087917)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(24190027978154087945)
,p_event_id=>wwv_flow_imp.id(24190027553202087945)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(24190021096204087917)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00007
begin
wwv_flow_imp_page.create_page(
 p_id=>7
,p_name=>'Funcionarios'
,p_alias=>'FUNCIONARIOS'
,p_page_mode=>'MODAL'
,p_step_title=>'Funcionarios'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(911000000000200)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24190016925249087910)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24190009336986087893)
,p_plug_name=>'Funcionarios'
,p_static_id=>'funcionarios'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ERP_FUNCIONARIOS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24190017362471087910)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24190016925249087910)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(24190017800787087911)
,p_button_id=>wwv_flow_imp.id(24190017362471087910)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_stop_execution_on_error=>true
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24190019160825087913)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24190016925249087910)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P7_FUNCIONARIO_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24190018308898087912)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(24190016925249087910)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P7_FUNCIONARIO_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24190018768629087913)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(24190016925249087910)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P7_FUNCIONARIO_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24190013830188087905)
,p_name=>'P7_ATIVO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_item_source_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_prompt=>'Ativo'
,p_source=>'ATIVO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24190011664106087900)
,p_name=>'P7_CARGO_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_item_source_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_prompt=>'Cargo'
,p_source=>'CARGO_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'ERP_CARGOS.NOME'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24190013465598087904)
,p_name=>'P7_DATA_ADMISSAO'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_item_source_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_prompt=>'Data Admissao'
,p_source=>'DATA_ADMISSAO'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24190012342906087901)
,p_name=>'P7_DEPARTAMENTO_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_item_source_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_prompt=>'Departamento'
,p_source=>'DEPARTAMENTO_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'ERP_DEPARTAMENTOS.NOME'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24190010551733087896)
,p_name=>'P7_EMAIL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_item_source_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_prompt=>'Email'
,p_source=>'EMAIL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>150
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24190009749465087895)
,p_name=>'P7_FUNCIONARIO_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_item_source_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_source=>'FUNCIONARIO_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24190010107657087896)
,p_name=>'P7_NOME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_item_source_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_prompt=>'Nome'
,p_source=>'NOME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>150
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24190013092249087903)
,p_name=>'P7_SALARIO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_item_source_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_prompt=>'Salario'
,p_source=>'SALARIO'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24190010954644087897)
,p_name=>'P7_USERNAME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_item_source_plug_id=>wwv_flow_imp.id(24190009336986087893)
,p_prompt=>'Username'
,p_source=>'USERNAME'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'ERP_USUARIOS.USERNAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24190020323853087915)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>24190020323853087915
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24190019592098087914)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(24190009336986087893)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Funcionarios'
,p_static_id=>'initialize-form-funcionarios'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>24190019592098087914
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24190019969395087915)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(24190009336986087893)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Funcionarios'
,p_static_id=>'process-form-funcionarios'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>24190019969395087915
);
end;
/
prompt --application/pages/page_00008
begin
wwv_flow_imp_page.create_page(
 p_id=>8
,p_name=>'Movimentos de Estoque'
,p_alias=>'MOVIMENTOS-DE-ESTOQUE'
,p_step_title=>'Movimentos de Estoque'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(911000000000200)
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24190043570045088155)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24189751347748085094)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24190030426681087952)
,p_plug_name=>'Mov Estoque'
,p_static_id=>'movimentos-de-estoque'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ERP_MOV_ESTOQUE'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24190030555104087952)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_allow_save_rpt_public=>'Y'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>24190030555104087952
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190042433885088151)
,p_db_column_name=>'DATA_MOV'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Data Mov'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190042062254088149)
,p_db_column_name=>'FATURA_ID'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Fatura'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(24190038328716088135)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190041695818088148)
,p_db_column_name=>'MOTIVO'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Motivo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190039823144088141)
,p_db_column_name=>'MOVIMENTO_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Movimento ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190040414274088143)
,p_db_column_name=>'PRODUTO_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Produto'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(24190038196395088135)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190041248499088146)
,p_db_column_name=>'QUANTIDADE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Quantidade'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190040875543088145)
,p_db_column_name=>'TIPO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Tipo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190042853049088153)
,p_db_column_name=>'USUARIO'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Usuario'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24192324308243088717)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PRODUTO_ID:TIPO:QUANTIDADE:MOTIVO:FATURA_ID:DATA_MOV:USUARIO'
,p_sort_column_1=>'PRODUTO_ID'
,p_sort_direction_1=>'ASC'
);
end;
/
prompt --application/pages/page_00009
begin
wwv_flow_imp_page.create_page(
 p_id=>9
,p_name=>'Auditoria'
,p_alias=>'AUDITORIA'
,p_step_title=>'Auditoria'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(911000000000201)
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24190045202382088158)
,p_plug_name=>'Auditoria'
,p_static_id=>'auditoria'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ERP_AUDITORIA'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24190045321519088158)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_allow_save_rpt_public=>'Y'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>24190045321519088158
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190062939072088371)
,p_db_column_name=>'AUDITORIA_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Auditoria ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190065929999088384)
,p_db_column_name=>'DATA_HORA'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Data Hora'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190064390520088376)
,p_db_column_name=>'OPERACAO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Operacao'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190063739592088374)
,p_db_column_name=>'REGISTRO_ID'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Registro ID'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190063391007088373)
,p_db_column_name=>'TABELA'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Tabela'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190065516131088382)
,p_db_column_name=>'USUARIO'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Usuario'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190064700676088378)
,p_db_column_name=>'VALORES_ANTES'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Valores Antes'
,p_allow_highlighting=>'N'
,p_allow_ctrl_breaks=>'N'
,p_allow_aggregations=>'N'
,p_allow_computations=>'N'
,p_allow_charting=>'N'
,p_allow_group_by=>'N'
,p_allow_hide=>'N'
,p_column_type=>'CLOB'
,p_heading_alignment=>'LEFT'
,p_rpt_show_filter_lov=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24190065146902088380)
,p_db_column_name=>'VALORES_DEPOIS'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Valores Depois'
,p_allow_highlighting=>'N'
,p_allow_ctrl_breaks=>'N'
,p_allow_aggregations=>'N'
,p_allow_computations=>'N'
,p_allow_charting=>'N'
,p_allow_group_by=>'N'
,p_allow_hide=>'N'
,p_column_type=>'CLOB'
,p_heading_alignment=>'LEFT'
,p_rpt_show_filter_lov=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24192330829582088728)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'TABELA:OPERACAO:VALORES_ANTES:VALORES_DEPOIS:USUARIO:DATA_HORA'
,p_sort_column_1=>'TABELA'
,p_sort_direction_1=>'ASC'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24190066799459088386)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24189751347748085094)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Faturas'
,p_alias=>'FATURAS'
,p_step_title=>'Faturas'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24192280405318088659)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(24189751347748085094)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24190068474188088390)
,p_plug_name=>'Faturas'
,p_static_id=>'faturas'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ERP_FATURAS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(24190068572316088390)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_allow_save_rpt_public=>'Y'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:11:P11_FATURA_ID:#FATURA_ID#'
,p_detail_link_text=>'<span role="img" aria-label="Abrir fatura" class="fa fa-file-text-o" title="Abrir fatura"></span>'
,p_internal_uid=>24190068572316088390
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192275146346088634)
,p_db_column_name=>'ANO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Ano'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192275953843088637)
,p_db_column_name=>'CLIENTE_ID'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Cliente'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(24192272512759088624)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192279799896088656)
,p_db_column_name=>'CRIADO_EM'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Criado Em'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192277113590088642)
,p_db_column_name=>'DATA_EMISSAO'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Data Emissao'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192277626499088645)
,p_db_column_name=>'DATA_PAGAMENTO'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Data Pagamento'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192274205921088630)
,p_db_column_name=>'FATURA_ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Fatura ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192274756272088633)
,p_db_column_name=>'NUMERO'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Numero'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192279268434088654)
,p_db_column_name=>'OBSERVACOES'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Observacoes'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192275599892088636)
,p_db_column_name=>'SEQUENCIAL'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Sequencial'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192276789863088640)
,p_db_column_name=>'STATUS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192278822508088652)
,p_db_column_name=>'TOTAL'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Total'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990D00'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192278459632088650)
,p_db_column_name=>'TOTAL_IVA'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Total Iva'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990D00'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192278098493088647)
,p_db_column_name=>'TOTAL_LIQUIDO'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Total Liquido'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(24192276365710088638)
,p_db_column_name=>'VENDEDOR_ID'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Vendedor'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(24192272706758088625)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(24192337399253088738)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'NUMERO:ANO:SEQUENCIAL:CLIENTE_ID:VENDEDOR_ID:STATUS:DATA_EMISSAO:DATA_PAGAMENTO:TOTAL_LIQUIDO:TOTAL_IVA:TOTAL:OBSERVACOES:CRIADO_EM'
,p_sort_column_1=>'NUMERO'
,p_sort_direction_1=>'ASC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(911000000000100)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(24190068474188088390)
,p_button_name=>'NOVA'
,p_static_id=>'nova'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Nova fatura'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:11::'
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Fatura'
,p_alias=>'FATURA'
,p_step_title=>'Fatura'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'25'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(911000000000005)
,p_plug_name=>unistr('A\00E7\00F5es')
,p_static_id=>unistr('a\00E7\00F5es')
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(911000000000001)
,p_plug_name=>'Estado'
,p_static_id=>'estado'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>5
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(911000000000002)
,p_plug_name=>'Fatura'
,p_static_id=>'fatura'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_function_body_language=>'PLSQL'
,p_plug_source=>'return pkg_fatura_ui.render(:P11_FATURA_ID);'
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P11_FATURA_ID'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(911000000000004)
,p_plug_name=>'Itens'
,p_static_id=>'itens'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P11_STATUS'
,p_plug_display_when_cond2=>'RASCUNHO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(911000000000003)
,p_plug_name=>'Nova fatura'
,p_static_id=>'nova-fatura'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P11_FATURA_ID'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(911000000000021)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(911000000000004)
,p_button_name=>'ADICIONAR'
,p_static_id=>'adicionar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Adicionar item'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(911000000000026)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(911000000000005)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancelar fatura'
,p_button_position=>'PREVIOUS'
,p_confirm_message=>'Cancelar a fatura? O stock volta a entrar.'
,p_confirm_style=>'danger'
,p_button_condition=>'P11_STATUS'
,p_button_condition2=>'EMITIDA'
,p_button_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_security_scheme=>wwv_flow_imp.id(911000000000200)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(911000000000020)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(911000000000003)
,p_button_name=>'CRIAR'
,p_static_id=>'criar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Criar rascunho'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(911000000000023)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(911000000000005)
,p_button_name=>'EMITIR'
,p_static_id=>'emitir'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Emitir fatura'
,p_button_position=>'NEXT'
,p_confirm_message=>unistr('Emitir a fatura? O stock sai e o n\00FAmero fica atribu\00EDdo.')
,p_button_condition=>'P11_STATUS'
,p_button_condition2=>'RASCUNHO'
,p_button_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(911000000000024)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(911000000000005)
,p_button_name=>'EXCLUIR'
,p_static_id=>'excluir'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Excluir rascunho'
,p_button_position=>'PREVIOUS'
,p_confirm_message=>'Excluir este rascunho?'
,p_confirm_style=>'danger'
,p_button_condition=>'P11_STATUS'
,p_button_condition2=>'RASCUNHO'
,p_button_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(911000000000025)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(911000000000005)
,p_button_name=>'PAGAR'
,p_static_id=>'pagar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Marcar como paga'
,p_button_position=>'NEXT'
,p_button_condition=>'P11_STATUS'
,p_button_condition2=>'EMITIDA'
,p_button_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(911000000000022)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(911000000000004)
,p_button_name=>'REMOVER'
,p_static_id=>'remover'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Remover produto'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(911000000000027)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(911000000000005)
,p_button_name=>'VOLTAR'
,p_static_id=>'voltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('Voltar \00E0s faturas')
,p_button_position=>'PREVIOUS'
,p_button_redirect_url=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:::'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(911000000000040)
,p_branch_name=>unistr('Voltar \00E0 fatura')
,p_branch_action=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(911000000000012)
,p_name=>'P11_CLIENTE_ID'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(911000000000003)
,p_prompt=>'Cliente'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select nome || '' (NIF '' || nif || '')'' d, cliente_id r from erp_clientes where ativo = ''S'' order by nome'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(911000000000010)
,p_name=>'P11_FATURA_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(911000000000001)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(911000000000016)
,p_name=>'P11_MOTIVO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(911000000000005)
,p_prompt=>'Motivo do cancelamento'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>200
,p_display_when=>'P11_STATUS'
,p_display_when2=>'EMITIDA'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(911000000000014)
,p_name=>'P11_PRODUTO_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(911000000000004)
,p_prompt=>'Produto'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select nome || '' ('' || stock_atual || '' em stock)'' d, produto_id r from erp_produtos where ativo = ''S'' order by nome'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(911000000000015)
,p_name=>'P11_QUANTIDADE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(911000000000004)
,p_item_default=>'1'
,p_prompt=>'Quantidade'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>10
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(911000000000011)
,p_name=>'P11_STATUS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(911000000000001)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(911000000000013)
,p_name=>'P11_VENDEDOR_ID'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(911000000000003)
,p_prompt=>'Vendedor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select nome d, funcionario_id r from erp_funcionarios where ativo = ''S'' order by nome'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(911000000000030)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Carregar estado'
,p_static_id=>'carregar-estado'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P11_STATUS := pkg_fatura_ui.status_de(:P11_FATURA_ID);',
'if :P11_FATURA_ID is null then',
'  :P11_VENDEDOR_ID := coalesce(:P11_VENDEDOR_ID, pkg_fatura_ui.vendedor_do_usuario);',
'end if;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>911000000000030
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(911000000000031)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Executar a\00E7\00E3o')
,p_static_id=>unistr('executar-a\00E7\00E3o')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'  l_id number := :P11_FATURA_ID;',
'begin',
'  pkg_fatura_ui.processar(:REQUEST, l_id, :P11_CLIENTE_ID, :P11_VENDEDOR_ID,',
'                          :P11_PRODUTO_ID, :P11_QUANTIDADE, :P11_MOTIVO);',
'  :P11_FATURA_ID := l_id;',
'  :P11_PRODUTO_ID := null;',
'  :P11_MOTIVO := null;',
'exception',
'  when others then',
'    -- business rules (ORA-20xxx) become a clean message; anything else is raised as is',
'    if pkg_fatura_ui.mensagem_de_erro(sqlcode, sqlerrm) is null then',
'      raise;',
'    end if;',
'    apex_error.add_error(',
'      p_message          => pkg_fatura_ui.mensagem_de_erro(sqlcode, sqlerrm),',
'      p_display_location => apex_error.c_inline_in_notification);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CRIAR,ADICIONAR,REMOVER,EMITIR,PAGAR,CANCELAR,EXCLUIR'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_process_success_message=>'Fatura atualizada.'
,p_internal_uid=>911000000000031
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Enterprise ERP - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(911000000000300)
,p_plug_name=>'Demo'
,p_static_id=>'demo'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>99
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>unistr('<div style="max-width:360px;margin:16px auto 0;padding:14px 16px;border:1px dashed #9CA3AF;border-radius:10px;font-size:13px;line-height:1.6"><b>Demo p\00FAblica</b>: entre com uma destas contas (senha <code>Demo@2026</code>):<br><code>ADMIN_DEMO</code> ')
||unistr('\2014 acesso total<br><code>GERENTE_DEMO</code> \2014 sem auditoria<br><code>VENDEDOR_DEMO</code> \2014 vendas, sem cancelar faturas<br><span style="color:#6B7280">Dados fict\00EDcios. N\00E3o insira dados pessoais reais.</span></div>')
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24189764141199085124)
,p_plug_name=>'Enterprise ERP'
,p_static_id=>'enterprise-erp'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(24189765777696085177)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(24189764141199085124)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189765080410085175)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(24189764141199085124)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189765495302085176)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(24189764141199085124)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24189764640201085174)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24189764141199085124)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24189769920496085182)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>24189769920496085182
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24189769562122085182)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>24189769562122085182
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24189766247265085177)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>24189766247265085177
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24189767261762085179)
,p_page_process_id=>wwv_flow_imp.id(24189766247265085177)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24189767737393085180)
,p_page_process_id=>wwv_flow_imp.id(24189766247265085177)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24189766788031085178)
,p_page_process_id=>wwv_flow_imp.id(24189766247265085177)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(24189768134355085180)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>24189768134355085180
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24189769174354085181)
,p_page_process_id=>wwv_flow_imp.id(24189768134355085180)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(24189768619560085181)
,p_page_process_id=>wwv_flow_imp.id(24189768134355085180)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
);
end;
/
prompt --application/pages/page_10010
begin
wwv_flow_imp_page.create_page(
 p_id=>10010
,p_name=>'About'
,p_alias=>'ABOUT'
,p_step_title=>'About'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(24189757161022085110)
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(24189756251762085108)
,p_protection_level=>'C'
,p_help_text=>'All application help text can be accessed from this page. The links in the "Documentation" region give a much more in-depth explanation of the application''s features and functionality.'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_last_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24192353504935088767)
,p_plug_name=>'About Page'
,p_static_id=>'about-page'
,p_region_template_options=>'#DEFAULT#:t-ContentBlock--padded:t-ContentBlock--h1:t-ContentBlock--lightBG'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2325543309974442989
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'Text about this application can be placed here.'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/pages/page_10011
begin
wwv_flow_imp_page.create_page(
 p_id=>10011
,p_name=>'Help'
,p_alias=>'HELP'
,p_page_mode=>'MODAL'
,p_step_title=>'Help'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(24189756251762085108)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_last_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(24192354213024088769)
,p_plug_name=>'Search Dialog'
,p_static_id=>'search-dialog'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'for l_page in ( select page_title,',
'                       help_text',
'                  from apex_application_pages',
'                 where application_id = :APP_ID',
'                   and page_id = :P10011_PAGE_ID )',
'loop',
'    if l_page.help_text is null then',
'        return ''No help is available for this page.'';',
'    else',
'        return case when substr(l_page.help_text, 1, 3) != ''<p>'' then ''<p>'' end ||',
'               apex_application.do_substitutions(l_page.help_text) ||',
'               case when substr(trim(l_page.help_text), -4) != ''</p>'' then ''</p>'' end;',
'    end if;',
'end loop;'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(24192354663308088769)
,p_name=>'P10011_PAGE_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(24192354213024088769)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261214153334Z')
,p_updated_on=>wwv_flow_imp.dz('20261214153334Z')
,p_created_by=>'DEVELOPER'
,p_updated_by=>'DEVELOPER'
);
end;
/
prompt --application/deployment/definition
begin
null;
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
