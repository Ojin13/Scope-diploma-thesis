// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:scope/app/services/connectivity/connectivity_bloc.dart'
    as _i711;
import 'package:scope/app/services/device_info_service.dart' as _i340;
import 'package:scope/app/services/image_picker_service.dart' as _i1017;
import 'package:scope/app/services/recovery_code_holder.dart' as _i903;
import 'package:scope/app/services/snackbar_service.dart' as _i337;
import 'package:scope/app/services/user_event_queuer.dart' as _i313;
import 'package:scope/app/services/user_event_service.dart' as _i377;
import 'package:scope/app/services/version_check_service.dart' as _i507;
import 'package:scope/app/sync/cleanup_ephemeral_entities_usecase.dart'
    as _i829;
import 'package:scope/features/achievements/data/repository/achievement_definition_repository_impl.dart'
    as _i243;
import 'package:scope/features/achievements/data/repository/user_achievement_repository_impl.dart'
    as _i221;
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart'
    as _i336;
import 'package:scope/features/achievements/domain/di/achievement_checker_module.dart'
    as _i732;
import 'package:scope/features/achievements/domain/repository/achievement_definition_repository.dart'
    as _i385;
import 'package:scope/features/achievements/domain/repository/user_achievement_repository.dart'
    as _i278;
import 'package:scope/features/achievements/domain/services/achievement_check_service.dart'
    as _i248;
import 'package:scope/features/achievements/domain/services/achievement_facade.dart'
    as _i822;
import 'package:scope/features/achievements/domain/usecases/get_achievement_unlock_percentages_usecase.dart'
    as _i698;
import 'package:scope/features/achievements/domain/usecases/get_all_achievement_definitions_usecase.dart'
    as _i29;
import 'package:scope/features/achievements/presentation/global_bloc/achievement_bloc.dart'
    as _i630;
import 'package:scope/features/adventure_board/data/repository/adventure_quest_monster_repository_impl.dart'
    as _i683;
import 'package:scope/features/adventure_board/data/repository/adventure_quest_repository_impl.dart'
    as _i130;
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_monster_repository.dart'
    as _i317;
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_repository.dart'
    as _i515;
import 'package:scope/features/adventure_board/domain/services/adventure_board_facade.dart'
    as _i784;
import 'package:scope/features/adventure_board/domain/services/daily_quest_service.dart'
    as _i706;
import 'package:scope/features/adventure_board/domain/services/squad_generation_service.dart'
    as _i299;
import 'package:scope/features/adventure_board/domain/usecases/crud/complete_adventure_quest_usecase.dart'
    as _i349;
import 'package:scope/features/adventure_board/domain/usecases/crud/get_all_adventure_quests_usecase.dart'
    as _i112;
import 'package:scope/features/adventure_board/domain/usecases/crud/retry_adventure_quest_usecase.dart'
    as _i275;
import 'package:scope/features/adventure_board/domain/usecases/crud/start_adventure_battle_usecase.dart'
    as _i412;
import 'package:scope/features/adventure_board/domain/usecases/notification/cancel_quest_notification_usecase.dart'
    as _i949;
import 'package:scope/features/adventure_board/domain/usecases/notification/schedule_quest_notification_usecase.dart'
    as _i816;
import 'package:scope/features/adventure_board/presentation/pages/adventure_board_page/bloc/adventure_board_bloc.dart'
    as _i616;
import 'package:scope/features/arena/data/repository/arena_fight_repository_impl.dart'
    as _i962;
import 'package:scope/features/arena/data/repository/arena_repository_impl.dart'
    as _i32;
import 'package:scope/features/arena/domain/repository/arena_fight_repository.dart'
    as _i601;
import 'package:scope/features/arena/domain/repository/arena_repository.dart'
    as _i934;
import 'package:scope/features/arena/domain/services/arena_facade.dart' as _i56;
import 'package:scope/features/arena/domain/services/arena_opponent_holder.dart'
    as _i94;
import 'package:scope/features/arena/domain/usecases/buy_arena_entry_usecase.dart'
    as _i134;
import 'package:scope/features/arena/domain/usecases/get_all_arena_fights_usecase.dart'
    as _i91;
import 'package:scope/features/arena/domain/usecases/get_arena_charges_usecase.dart'
    as _i1060;
import 'package:scope/features/arena/domain/usecases/get_arena_fight_history_usecase.dart'
    as _i375;
import 'package:scope/features/arena/domain/usecases/grant_arena_victory_reward_usecase.dart'
    as _i1058;
import 'package:scope/features/arena/domain/usecases/matchmake_arena_opponent_usecase.dart'
    as _i756;
import 'package:scope/features/arena/domain/usecases/record_arena_fight_usecase.dart'
    as _i924;
import 'package:scope/features/arena/presentation/pages/arena_page/bloc/arena_bloc.dart'
    as _i1028;
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart'
    as _i843;
import 'package:scope/features/battle/data/repository/dungeon_fight_repository_impl.dart'
    as _i70;
import 'package:scope/features/battle/domain/engine/soldier_ai.dart' as _i17;
import 'package:scope/features/battle/domain/repository/dungeon_fight_repository.dart'
    as _i455;
import 'package:scope/features/battle/domain/services/avatar_unit_factory.dart'
    as _i475;
import 'package:scope/features/battle/domain/services/battle_facade.dart'
    as _i1016;
import 'package:scope/features/battle/domain/services/battle_loading_service.dart'
    as _i550;
import 'package:scope/features/battle/domain/services/battle_real_life_stats_service.dart'
    as _i840;
import 'package:scope/features/battle/domain/services/battle_setup_service.dart'
    as _i245;
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart'
    as _i947;
import 'package:scope/features/battle/domain/services/dungeon_detail_facade.dart'
    as _i640;
import 'package:scope/features/battle/domain/services/encounter_budget_service.dart'
    as _i756;
import 'package:scope/features/battle/domain/services/equipment_stats_aggregator.dart'
    as _i910;
import 'package:scope/features/battle/domain/services/monster_unit_factory.dart'
    as _i477;
import 'package:scope/features/battle/domain/services/pvp_battle_facade.dart'
    as _i692;
import 'package:scope/features/battle/domain/services/soldier_unit_factory.dart'
    as _i111;
import 'package:scope/features/battle/domain/services/stat_allocation_projection_service.dart'
    as _i679;
import 'package:scope/features/battle/domain/usecases/crud/apply_battle_rewards_usecase.dart'
    as _i317;
import 'package:scope/features/battle/domain/usecases/crud/check_dungeon_won_usecase.dart'
    as _i665;
import 'package:scope/features/battle/domain/usecases/crud/get_all_dungeon_fights_usecase.dart'
    as _i511;
import 'package:scope/features/battle/domain/usecases/crud/get_dungeon_recommended_level_usecase.dart'
    as _i308;
import 'package:scope/features/battle/domain/usecases/crud/record_dungeon_fight_usecase.dart'
    as _i1056;
import 'package:scope/features/battle/domain/usecases/crud/run_pvp_fight_usecase.dart'
    as _i941;
import 'package:scope/features/battle/domain/usecases/crud/start_battle_usecase.dart'
    as _i659;
import 'package:scope/features/battle/domain/usecases/crud/start_boss_phase_usecase.dart'
    as _i517;
import 'package:scope/features/battle/domain/usecases/crud/start_pvp_battle_usecase.dart'
    as _i20;
import 'package:scope/features/battle/presentation/pages/battle_page/bloc/battle_bloc.dart'
    as _i966;
import 'package:scope/features/battle/presentation/pages/dungeon_detail_page/bloc/dungeon_detail_bloc.dart'
    as _i534;
import 'package:scope/features/battle/presentation/pages/habit_timer_battle_page/bloc/habit_timer_battle_bloc.dart'
    as _i931;
import 'package:scope/features/battle/presentation/pages/pvp_battle_page/bloc/pvp_battle_bloc.dart'
    as _i482;
import 'package:scope/features/bug_report/domain/services/bug_report_facade.dart'
    as _i71;
import 'package:scope/features/bug_report/presentation/pages/bug_report_page/bloc/bug_report_bloc.dart'
    as _i941;
import 'package:scope/features/checklist/data/repository/checklist_item_repository_impl.dart'
    as _i874;
import 'package:scope/features/checklist/domain/repository/checklist_item_repository.dart'
    as _i1061;
import 'package:scope/features/checklist/domain/services/checklist_facade.dart'
    as _i346;
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart'
    as _i238;
import 'package:scope/features/checklist/domain/usecases/get_all_checklist_items_usecase.dart'
    as _i32;
import 'package:scope/features/checklist/domain/usecases/get_checklist_completed_usecase.dart'
    as _i586;
import 'package:scope/features/checklist/domain/usecases/mark_checklist_complete_usecase.dart'
    as _i558;
import 'package:scope/features/checklist/domain/usecases/seed_checklist_items_usecase.dart'
    as _i883;
import 'package:scope/features/checklist/presentation/global_bloc/checklist_bloc.dart'
    as _i594;
import 'package:scope/features/goals/data/repository/goal_habit_connector_repository_impl.dart'
    as _i1024;
import 'package:scope/features/goals/data/repository/goal_repository_impl.dart'
    as _i1045;
import 'package:scope/features/goals/data/repository/infocard_repository_impl.dart'
    as _i50;
import 'package:scope/features/goals/data/repository/premade_goal_guided_journal_repository_impl.dart'
    as _i660;
import 'package:scope/features/goals/data/repository/premade_goal_habit_connector_repository_impl.dart'
    as _i586;
import 'package:scope/features/goals/data/repository/premade_goal_repository_impl.dart'
    as _i1037;
import 'package:scope/features/goals/data/repository/premade_infocard_repository_impl.dart'
    as _i727;
import 'package:scope/features/goals/data/repository/premade_task_repository_impl.dart'
    as _i915;
import 'package:scope/features/goals/data/repository/task_goal_connector_repository_impl.dart'
    as _i59;
import 'package:scope/features/goals/domain/repository/goal_habit_connector_repository.dart'
    as _i196;
import 'package:scope/features/goals/domain/repository/goal_repository.dart'
    as _i818;
import 'package:scope/features/goals/domain/repository/infocard_repository.dart'
    as _i302;
import 'package:scope/features/goals/domain/repository/premade_goal_guided_journal_repository.dart'
    as _i95;
import 'package:scope/features/goals/domain/repository/premade_goal_habit_connector_repository.dart'
    as _i900;
import 'package:scope/features/goals/domain/repository/premade_goal_repository.dart'
    as _i504;
import 'package:scope/features/goals/domain/repository/premade_infocard_repository.dart'
    as _i947;
import 'package:scope/features/goals/domain/repository/premade_task_repository.dart'
    as _i552;
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart'
    as _i459;
import 'package:scope/features/goals/domain/services/auto_sub_goal_creator_service.dart'
    as _i946;
import 'package:scope/features/goals/domain/services/early_sub_goal_unlock_service.dart'
    as _i294;
import 'package:scope/features/goals/domain/services/goal_facade.dart' as _i18;
import 'package:scope/features/goals/domain/services/goal_period_validation_service.dart'
    as _i484;
import 'package:scope/features/goals/domain/services/premade_task_creator_service.dart'
    as _i1030;
import 'package:scope/features/goals/domain/usecases/activate_goal_linked_habit_usecase.dart'
    as _i168;
import 'package:scope/features/goals/domain/usecases/add_task_to_goal_usecase.dart'
    as _i420;
import 'package:scope/features/goals/domain/usecases/auto_complete_leaf_goal_usecase.dart'
    as _i96;
import 'package:scope/features/goals/domain/usecases/auto_unlock_sub_goals_usecase.dart'
    as _i104;
import 'package:scope/features/goals/domain/usecases/crud/add_goal_period_usecase.dart'
    as _i254;
import 'package:scope/features/goals/domain/usecases/crud/clone_premade_goal_usecase.dart'
    as _i483;
import 'package:scope/features/goals/domain/usecases/crud/complete_infocard_usecase.dart'
    as _i21;
import 'package:scope/features/goals/domain/usecases/crud/create_goal_usecase.dart'
    as _i752;
import 'package:scope/features/goals/domain/usecases/crud/create_goal_with_milestones_usecase.dart'
    as _i443;
import 'package:scope/features/goals/domain/usecases/crud/create_next_sub_goal_usecase.dart'
    as _i886;
import 'package:scope/features/goals/domain/usecases/crud/create_period_sub_goal_usecase.dart'
    as _i560;
import 'package:scope/features/goals/domain/usecases/crud/delete_goal_usecase.dart'
    as _i526;
import 'package:scope/features/goals/domain/usecases/crud/get_all_goals_usecase.dart'
    as _i242;
import 'package:scope/features/goals/domain/usecases/crud/get_goal_by_id_usecase.dart'
    as _i462;
import 'package:scope/features/goals/domain/usecases/crud/unlock_sub_goal_early_usecase.dart'
    as _i180;
import 'package:scope/features/goals/domain/usecases/crud/update_goal_settings_usecase.dart'
    as _i102;
import 'package:scope/features/goals/domain/usecases/crud/update_goal_usecase.dart'
    as _i299;
import 'package:scope/features/goals/domain/usecases/get_premade_goal_habit_connectors_usecase.dart'
    as _i743;
import 'package:scope/features/goals/domain/usecases/get_premade_goals_usecase.dart'
    as _i804;
import 'package:scope/features/goals/domain/usecases/handle_goal_post_completion_usecase.dart'
    as _i222;
import 'package:scope/features/goals/domain/usecases/notification/reconcile_retrospection_notifications_usecase.dart'
    as _i868;
import 'package:scope/features/goals/domain/usecases/notification/reschedule_all_retrospection_reminders_usecase.dart'
    as _i126;
import 'package:scope/features/goals/domain/usecases/notification/schedule_retrospection_reminder_usecase.dart'
    as _i534;
import 'package:scope/features/goals/domain/usecases/remove_task_from_goal_usecase.dart'
    as _i192;
import 'package:scope/features/goals/domain/usecases/trigger_goal_completion_usecase.dart'
    as _i86;
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart'
    as _i388;
import 'package:scope/features/goals/presentation/pages/premade_goal_detail/bloc/premade_goal_detail_bloc.dart'
    as _i822;
import 'package:scope/features/goals/presentation/pages/premade_goal_list/bloc/premade_goal_list_bloc.dart'
    as _i308;
import 'package:scope/features/habits/data/cache/in_memory_custom_habit_repository_impl.dart'
    as _i368;
import 'package:scope/features/habits/data/repository/habit_completion_log_repository_impl.dart'
    as _i473;
import 'package:scope/features/habits/data/repository/habit_completion_projection_repository_impl.dart'
    as _i868;
import 'package:scope/features/habits/data/repository/habit_interval_repository_impl.dart'
    as _i185;
import 'package:scope/features/habits/data/repository/habit_repository_impl.dart'
    as _i950;
import 'package:scope/features/habits/data/repository/habit_unit_repository_impl.dart'
    as _i201;
import 'package:scope/features/habits/data/repository/premade_habit_repository_impl.dart'
    as _i957;
import 'package:scope/features/habits/data/repository/user_event_repository_impl.dart'
    as _i964;
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart'
    as _i669;
import 'package:scope/features/habits/domain/repository/habit_completion_projection_repository.dart'
    as _i533;
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart'
    as _i880;
import 'package:scope/features/habits/domain/repository/habit_repository.dart'
    as _i443;
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart'
    as _i1034;
import 'package:scope/features/habits/domain/repository/in_memory_custom_habit_repository.dart'
    as _i311;
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart'
    as _i678;
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart'
    as _i1012;
import 'package:scope/features/habits/domain/services/habit_facade.dart'
    as _i432;
import 'package:scope/features/habits/domain/services/interval_navigator_service.dart'
    as _i807;
import 'package:scope/features/habits/domain/usecases/complete_habit_usecase.dart'
    as _i740;
import 'package:scope/features/habits/domain/usecases/crud/archive_published_habit_usecase.dart'
    as _i329;
import 'package:scope/features/habits/domain/usecases/crud/check_habit_slot_limit_usecase.dart'
    as _i194;
import 'package:scope/features/habits/domain/usecases/crud/create_habit_unit_usecase.dart'
    as _i111;
import 'package:scope/features/habits/domain/usecases/crud/create_habit_usecase.dart'
    as _i634;
import 'package:scope/features/habits/domain/usecases/crud/delete_habit_completion_log_usecase.dart'
    as _i857;
import 'package:scope/features/habits/domain/usecases/crud/delete_habit_unit_usecase.dart'
    as _i16;
import 'package:scope/features/habits/domain/usecases/crud/delete_habit_usecase.dart'
    as _i374;
import 'package:scope/features/habits/domain/usecases/crud/get_all_habits_usecase.dart'
    as _i280;
import 'package:scope/features/habits/domain/usecases/crud/prepare_cached_premade_habit_usecase.dart'
    as _i270;
import 'package:scope/features/habits/domain/usecases/crud/publish_habit_usecase.dart'
    as _i1051;
import 'package:scope/features/habits/domain/usecases/crud/reset_habit_usecase.dart'
    as _i952;
import 'package:scope/features/habits/domain/usecases/crud/undo_habit_completion_log_deletion_usecase.dart'
    as _i90;
import 'package:scope/features/habits/domain/usecases/crud/undo_habit_unit_deletion_usecase.dart'
    as _i5;
import 'package:scope/features/habits/domain/usecases/crud/unlink_premade_habit_usecase.dart'
    as _i112;
import 'package:scope/features/habits/domain/usecases/crud/update_habit_banner_usecase.dart'
    as _i20;
import 'package:scope/features/habits/domain/usecases/crud/update_habit_completion_log_usecase.dart'
    as _i559;
import 'package:scope/features/habits/domain/usecases/crud/update_habit_unit_usecase.dart'
    as _i244;
import 'package:scope/features/habits/domain/usecases/crud/update_habit_usecase.dart'
    as _i696;
import 'package:scope/features/habits/domain/usecases/crud/update_local_habits_from_premade_habits_usecase.dart'
    as _i202;
import 'package:scope/features/habits/domain/usecases/get_all_habit_units_usecase.dart'
    as _i1030;
import 'package:scope/features/habits/domain/usecases/get_current_streak_usecase.dart'
    as _i942;
import 'package:scope/features/habits/domain/usecases/get_custom_premade_habits_usecase.dart'
    as _i653;
import 'package:scope/features/habits/domain/usecases/get_habit_all_time_max_usecase.dart'
    as _i728;
import 'package:scope/features/habits/domain/usecases/get_habit_completion_projections_usecase.dart'
    as _i732;
import 'package:scope/features/habits/domain/usecases/get_habit_period_statistics_usecase.dart'
    as _i989;
import 'package:scope/features/habits/domain/usecases/get_habit_statistics_for_journal_suggestion_usecase.dart'
    as _i1003;
import 'package:scope/features/habits/domain/usecases/get_habits_for_day.dart'
    as _i976;
import 'package:scope/features/habits/domain/usecases/get_premade_habits.dart'
    as _i870;
import 'package:scope/features/habits/domain/usecases/get_projections_by_premade_habit_id_usecase.dart'
    as _i308;
import 'package:scope/features/habits/domain/usecases/get_real_life_stats_usecase.dart'
    as _i653;
import 'package:scope/features/habits/domain/usecases/get_total_habit_completions_usecase.dart'
    as _i896;
import 'package:scope/features/habits/domain/usecases/notification/cancel_habit_reminder_usecase.dart'
    as _i264;
import 'package:scope/features/habits/domain/usecases/notification/habit_completion_checker.dart'
    as _i630;
import 'package:scope/features/habits/domain/usecases/notification/reconcile_habit_notifications_usecase.dart'
    as _i1042;
import 'package:scope/features/habits/domain/usecases/notification/schedule_habit_reminder_usecase.dart'
    as _i778;
import 'package:scope/features/habits/domain/usecases/refresh_user_real_life_stats_usecase.dart'
    as _i190;
import 'package:scope/features/habits/domain/usecases/timer/grant_timer_battle_victory_usecase.dart'
    as _i811;
import 'package:scope/features/habits/domain/usecases/timer/log_habit_timer_completion_usecase.dart'
    as _i954;
import 'package:scope/features/habits/domain/usecases/timer/start_habit_timer_battle_usecase.dart'
    as _i627;
import 'package:scope/features/habits/domain/usecases/update_published_habit_usecase.dart'
    as _i761;
import 'package:scope/features/habits/presentation/global_bloc/custom_habit_unit_bloc.dart'
    as _i352;
import 'package:scope/features/habits/presentation/global_bloc/habit_bloc.dart'
    as _i277;
import 'package:scope/features/habits/presentation/global_bloc/habit_timer/habit_timer_bloc.dart'
    as _i551;
import 'package:scope/features/habits/presentation/pages/custom_premade_habit_list/bloc/custom_premade_habit_list_bloc.dart'
    as _i668;
import 'package:scope/features/habits/presentation/pages/habit_detail_page/bloc/habit_detail_bloc.dart'
    as _i698;
import 'package:scope/features/habits/presentation/pages/habit_intervals_page/bloc/habit_interval_list_bloc.dart'
    as _i332;
import 'package:scope/features/habits/presentation/pages/habit_list_page/bloc/habit_timeline_bloc.dart'
    as _i456;
import 'package:scope/features/habits/presentation/pages/habit_log_list_page/bloc/habit_log_list_bloc.dart'
    as _i683;
import 'package:scope/features/habits/presentation/pages/habit_publish_page/bloc/habit_publish_bloc.dart'
    as _i975;
import 'package:scope/features/habits/presentation/pages/modify_habit_page/bloc/habit_modification_bloc.dart'
    as _i661;
import 'package:scope/features/habits/presentation/pages/premade_habit_detail_page/bloc/premade_habit_detail_bloc.dart'
    as _i384;
import 'package:scope/features/habits/presentation/pages/premade_habit_list/bloc/premade_habit_list_bloc.dart'
    as _i358;
import 'package:scope/features/habits/presentation/services/habit_timer_service.dart'
    as _i499;
import 'package:scope/features/habits/presentation/widgets/category_selector/bloc/habit_categories_bloc.dart'
    as _i617;
import 'package:scope/features/habits/presentation/widgets/completion_history/bloc/habit_completion_history_bloc.dart'
    as _i73;
import 'package:scope/features/habits/presentation/widgets/completion_panel/bloc/habit_completion_log_cubit.dart'
    as _i868;
import 'package:scope/features/habits/presentation/widgets/log_card/bloc/habit_log_card_cubit.dart'
    as _i1006;
import 'package:scope/features/habits/presentation/widgets/performance_graphs/bloc/habit_performance_bloc.dart'
    as _i658;
import 'package:scope/features/habits/presentation/widgets/unit_selector/bloc/habit_units_bloc.dart'
    as _i764;
import 'package:scope/features/inventory/data/repository/equipment_repository_impl.dart'
    as _i442;
import 'package:scope/features/inventory/data/repository/inventory_repository_impl.dart'
    as _i503;
import 'package:scope/features/inventory/data/repository/item_instance_repository_impl.dart'
    as _i914;
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart'
    as _i619;
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart'
    as _i547;
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart'
    as _i274;
import 'package:scope/features/inventory/domain/services/inventory_facade.dart'
    as _i1;
import 'package:scope/features/inventory/domain/services/item_generation_service.dart'
    as _i1069;
import 'package:scope/features/inventory/domain/usecases/crud/equip_item_usecase.dart'
    as _i352;
import 'package:scope/features/inventory/domain/usecases/crud/get_all_inventory_entries_usecase.dart'
    as _i744;
import 'package:scope/features/inventory/domain/usecases/crud/get_all_item_instances_usecase.dart'
    as _i559;
import 'package:scope/features/inventory/domain/usecases/crud/get_equipped_loadout_usecase.dart'
    as _i479;
import 'package:scope/features/inventory/domain/usecases/crud/grant_inventory_item_usecase.dart'
    as _i520;
import 'package:scope/features/inventory/domain/usecases/crud/remove_inventory_items_usecase.dart'
    as _i539;
import 'package:scope/features/inventory/domain/usecases/crud/sell_item_usecase.dart'
    as _i722;
import 'package:scope/features/inventory/domain/usecases/crud/unequip_item_usecase.dart'
    as _i964;
import 'package:scope/features/inventory/presentation/pages/inventory_page/bloc/inventory_bloc.dart'
    as _i486;
import 'package:scope/features/journal/data/repository/guided_journal_question_set_repository_impl.dart'
    as _i935;
import 'package:scope/features/journal/data/repository/journal_entry_repository_impl.dart'
    as _i437;
import 'package:scope/features/journal/domain/repository/guided_journal_question_set_repository.dart'
    as _i895;
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart'
    as _i993;
import 'package:scope/features/journal/domain/services/journal_entry_facade.dart'
    as _i635;
import 'package:scope/features/journal/domain/usecases/analyze_journal_entry_stats_usecase.dart'
    as _i611;
import 'package:scope/features/journal/domain/usecases/crud/create_journal_entry_usecase.dart'
    as _i964;
import 'package:scope/features/journal/domain/usecases/crud/delete_journal_entry_usecase.dart'
    as _i41;
import 'package:scope/features/journal/domain/usecases/crud/get_all_journal_entries_usecase.dart'
    as _i362;
import 'package:scope/features/journal/domain/usecases/crud/get_journal_entry_by_id_usecase.dart'
    as _i437;
import 'package:scope/features/journal/domain/usecases/crud/get_question_set_by_id_usecase.dart'
    as _i810;
import 'package:scope/features/journal/domain/usecases/crud/undo_journal_entry_deletion_usecase.dart'
    as _i804;
import 'package:scope/features/journal/domain/usecases/crud/update_journal_entry_usecase.dart'
    as _i916;
import 'package:scope/features/journal/domain/usecases/crud/watch_global_question_sets_usecase.dart'
    as _i289;
import 'package:scope/features/journal/presentation/pages/all_journal_entries_page/bloc/all_journal_entries_bloc.dart'
    as _i904;
import 'package:scope/features/journal/presentation/pages/create_journal_entry_page/bloc/create_journal_entry_bloc.dart'
    as _i562;
import 'package:scope/features/journal/presentation/pages/guided_journal_entry_page/bloc/guided_journal_entry_bloc.dart'
    as _i71;
import 'package:scope/features/journal/presentation/pages/guided_journal_entry_page/guided_journal_entry_page.dart'
    as _i707;
import 'package:scope/features/journal/presentation/pages/journal_entry_detail_page/bloc/journal_entry_detail_bloc.dart'
    as _i963;
import 'package:scope/features/key_transfer/presentation/bloc/key_transfer_bloc.dart'
    as _i808;
import 'package:scope/features/leaderboard/data/repository/leaderboard_repository_impl.dart'
    as _i820;
import 'package:scope/features/leaderboard/domain/repository/leaderboard_repository.dart'
    as _i277;
import 'package:scope/features/leaderboard/domain/services/leaderboard_facade.dart'
    as _i770;
import 'package:scope/features/leaderboard/domain/usecases/get_leaderboard_page_usecase.dart'
    as _i826;
import 'package:scope/features/leaderboard/domain/usecases/get_my_rank_usecase.dart'
    as _i312;
import 'package:scope/features/leaderboard/domain/usecases/get_user_equipment_usecase.dart'
    as _i362;
import 'package:scope/features/leaderboard/presentation/global_bloc/user_rank_cubit.dart'
    as _i1053;
import 'package:scope/features/leaderboard/presentation/pages/leaderboard_page/bloc/leaderboard_bloc.dart'
    as _i204;
import 'package:scope/features/leaderboard/presentation/pages/user_equipment_page/bloc/user_equipment_bloc.dart'
    as _i752;
import 'package:scope/features/monsters/data/repository/premade_dungeon_encounter_repository_impl.dart'
    as _i136;
import 'package:scope/features/monsters/data/repository/premade_dungeon_monster_repository_impl.dart'
    as _i85;
import 'package:scope/features/monsters/data/repository/premade_dungeon_repository_impl.dart'
    as _i859;
import 'package:scope/features/monsters/data/repository/premade_monster_repository_impl.dart'
    as _i1044;
import 'package:scope/features/monsters/domain/repository/premade_dungeon_encounter_repository.dart'
    as _i201;
import 'package:scope/features/monsters/domain/repository/premade_dungeon_monster_repository.dart'
    as _i24;
import 'package:scope/features/monsters/domain/repository/premade_dungeon_repository.dart'
    as _i323;
import 'package:scope/features/monsters/domain/repository/premade_monster_repository.dart'
    as _i699;
import 'package:scope/features/notification/domain/usecases/check_exact_alarm_permission_usecase.dart'
    as _i601;
import 'package:scope/features/notification/domain/usecases/check_notification_permission_usecase.dart'
    as _i178;
import 'package:scope/features/notification/domain/usecases/open_notification_settings_usecase.dart'
    as _i327;
import 'package:scope/features/notification/domain/usecases/request_exact_alarm_permission_usecase.dart'
    as _i1064;
import 'package:scope/features/notification/domain/usecases/request_notification_permission_usecase.dart'
    as _i266;
import 'package:scope/features/onboarding/domain/services/onboarding_facade.dart'
    as _i298;
import 'package:scope/features/onboarding/domain/usecases/clear_onboarding_prefs_usecase.dart'
    as _i177;
import 'package:scope/features/onboarding/domain/usecases/get_onboarding_from_prefs_usecase.dart'
    as _i702;
import 'package:scope/features/onboarding/domain/usecases/mark_onboarding_complete_usecase.dart'
    as _i627;
import 'package:scope/features/onboarding/domain/usecases/save_onboarding_to_prefs_usecase.dart'
    as _i350;
import 'package:scope/features/onboarding/presentation/pages/notification_permission_page/notification_permission_cubit.dart'
    as _i300;
import 'package:scope/features/profile/domain/services/profile_facade.dart'
    as _i641;
import 'package:scope/features/profile/domain/usecases/crud/apply_avatar_stats_usecase.dart'
    as _i638;
import 'package:scope/features/profile/domain/usecases/crud/select_avatar_class_usecase.dart'
    as _i795;
import 'package:scope/features/profile/domain/usecases/get_user_level_stream_usecase.dart'
    as _i185;
import 'package:scope/features/profile/presentation/bloc/avatar/avatar_bloc.dart'
    as _i1022;
import 'package:scope/features/profile/presentation/bloc/profile_bloc.dart'
    as _i383;
import 'package:scope/features/profile/presentation/pages/avatar_page/bloc/avatar_detail_bloc.dart'
    as _i659;
import 'package:scope/features/profile/presentation/pages/avatar_page/equipment_bloc/equipment_bloc.dart'
    as _i286;
import 'package:scope/features/projects/data/repository/project_repository_impl.dart'
    as _i1053;
import 'package:scope/features/projects/domain/repository/project_repository.dart'
    as _i714;
import 'package:scope/features/projects/domain/services/project_facade.dart'
    as _i290;
import 'package:scope/features/projects/domain/usecases/crud/create_project_usecase.dart'
    as _i48;
import 'package:scope/features/projects/domain/usecases/crud/delete_project_usecase.dart'
    as _i335;
import 'package:scope/features/projects/domain/usecases/crud/get_all_projects_usecase.dart'
    as _i445;
import 'package:scope/features/projects/domain/usecases/crud/update_project_usecase.dart'
    as _i1019;
import 'package:scope/features/projects/presentation/global_bloc/project_bloc.dart'
    as _i560;
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart'
    as _i273;
import 'package:scope/features/shop/data/repository/daily_shop_item_repository_impl.dart'
    as _i619;
import 'package:scope/features/shop/domain/repository/daily_shop_item_repository.dart'
    as _i483;
import 'package:scope/features/shop/domain/services/daily_shop_service.dart'
    as _i968;
import 'package:scope/features/shop/domain/services/shop_facade.dart' as _i391;
import 'package:scope/features/shop/domain/usecases/crud/buy_shop_item_usecase.dart'
    as _i397;
import 'package:scope/features/shop/domain/usecases/crud/reroll_shop_items_usecase.dart'
    as _i711;
import 'package:scope/features/shop/presentation/pages/shop_page/bloc/shop_bloc.dart'
    as _i680;
import 'package:scope/features/soldiers/data/repository/soldier_repository_impl.dart'
    as _i979;
import 'package:scope/features/soldiers/domain/repository/soldier_repository.dart'
    as _i795;
import 'package:scope/features/soldiers/domain/services/soldier_facade.dart'
    as _i49;
import 'package:scope/features/soldiers/domain/usecases/crud/apply_stats_usecase.dart'
    as _i204;
import 'package:scope/features/soldiers/domain/usecases/crud/get_all_soldiers_usecase.dart'
    as _i7;
import 'package:scope/features/soldiers/domain/usecases/crud/update_soldier_usecase.dart'
    as _i314;
import 'package:scope/features/soldiers/presentation/pages/soldier_detail_page/bloc/soldier_detail_bloc.dart'
    as _i670;
import 'package:scope/features/tasks/data/repository/task_repository_impl.dart'
    as _i153;
import 'package:scope/features/tasks/domain/repository/task_repository.dart'
    as _i102;
import 'package:scope/features/tasks/domain/services/task_facade.dart' as _i147;
import 'package:scope/features/tasks/domain/usecases/change_parent_task_usecase.dart'
    as _i1035;
import 'package:scope/features/tasks/domain/usecases/change_task_deadline_usecase.dart'
    as _i809;
import 'package:scope/features/tasks/domain/usecases/crud/create_task_usecase.dart'
    as _i897;
import 'package:scope/features/tasks/domain/usecases/crud/delete_task_usecase.dart'
    as _i968;
import 'package:scope/features/tasks/domain/usecases/crud/get_all_tasks_usecase.dart'
    as _i779;
import 'package:scope/features/tasks/domain/usecases/crud/undo_task_deletion_usecase.dart'
    as _i750;
import 'package:scope/features/tasks/domain/usecases/crud/update_task_usecase.dart'
    as _i802;
import 'package:scope/features/tasks/domain/usecases/get_tasks_for_journal_suggestion_usecase.dart'
    as _i654;
import 'package:scope/features/tasks/domain/usecases/get_tasks_in_time_period_usecase.dart'
    as _i5;
import 'package:scope/features/tasks/domain/usecases/trigger_task_completion_usecase.dart'
    as _i920;
import 'package:scope/features/tasks/presentation/global_bloc/tasks_bloc.dart'
    as _i642;
import 'package:scope/features/tasks/presentation/pages/task_search/search_bloc/task_search_bloc.dart'
    as _i428;
import 'package:scope/features/tasks/presentation/services/lifegrid_tutorial_preferences_service.dart'
    as _i160;
import 'package:scope/features/timeline/domain/services/timeline_service.dart'
    as _i844;
import 'package:scope/features/timeline/presentation/global_bloc/timeline_bloc.dart'
    as _i913;
import 'package:scope/features/whats_new/domain/usecases/get_last_seen_whats_new_at_usecase.dart'
    as _i782;
import 'package:scope/features/whats_new/domain/usecases/get_whats_new_items_usecase.dart'
    as _i786;
import 'package:scope/features/whats_new/domain/usecases/mark_whats_new_as_seen_usecase.dart'
    as _i416;
import 'package:scope/features/whats_new/presentation/pages/whats_new_page/bloc/whats_new_bloc.dart'
    as _i497;
import 'package:scope/features/wishlist/data/repository/wishlist_item_repository_impl.dart'
    as _i777;
import 'package:scope/features/wishlist/domain/repository/wishlist_item_repository.dart'
    as _i43;
import 'package:scope/features/wishlist/domain/services/wishlist_facade.dart'
    as _i916;
import 'package:scope/features/wishlist/domain/usecases/wishlist/buy_wishlist_item_usecase.dart'
    as _i268;
import 'package:scope/features/wishlist/domain/usecases/wishlist/create_wishlist_item_usecase.dart'
    as _i283;
import 'package:scope/features/wishlist/domain/usecases/wishlist/delete_wishlist_item_usecase.dart'
    as _i656;
import 'package:scope/features/wishlist/domain/usecases/wishlist/get_wishlist_items_stream_usecase.dart'
    as _i383;
import 'package:scope/features/wishlist/domain/usecases/wishlist/update_wishlist_item_usecase.dart'
    as _i139;
import 'package:scope/features/wishlist/domain/usecases/wishlist/upload_wishlist_item_image_usecase.dart'
    as _i503;
import 'package:scope/features/wishlist/presentation/bloc/wishlist_image/wishlist_image_bloc.dart'
    as _i391;
import 'package:scope/features/wishlist/presentation/pages/modify_wishlist_item_page/bloc/wishlist_item_modification_bloc.dart'
    as _i278;
import 'package:scope/features/wishlist/presentation/pages/wishlist_item_detail_page/bloc/wishlist_item_detail_bloc.dart'
    as _i539;
import 'package:scope/features/wishlist/presentation/pages/wishlist_tab/bloc/wishlist_bloc.dart'
    as _i1059;
import 'package:scope_core/layers/data/local/daos/achievements/user_achievement_dao.dart'
    as _i577;
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_dao.dart'
    as _i537;
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_monster_dao.dart'
    as _i612;
import 'package:scope_core/layers/data/local/daos/arena/arena_fight_dao.dart'
    as _i10;
import 'package:scope_core/layers/data/local/daos/battle/dungeon_fight_dao.dart'
    as _i512;
import 'package:scope_core/layers/data/local/daos/checklist/checklist_item_dao.dart'
    as _i764;
import 'package:scope_core/layers/data/local/daos/events/user_event_dao.dart'
    as _i228;
import 'package:scope_core/layers/data/local/daos/goals/goal_dao.dart' as _i660;
import 'package:scope_core/layers/data/local/daos/goals/goal_habit_connector_dao.dart'
    as _i680;
import 'package:scope_core/layers/data/local/daos/goals/infocard_dao.dart'
    as _i310;
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_dao.dart'
    as _i264;
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_guided_journal_dao.dart'
    as _i977;
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_habit_connector_dao.dart'
    as _i3;
import 'package:scope_core/layers/data/local/daos/goals/premade_infocard_dao.dart'
    as _i479;
import 'package:scope_core/layers/data/local/daos/goals/premade_task_dao.dart'
    as _i248;
import 'package:scope_core/layers/data/local/daos/goals/task_goal_connector_dao.dart'
    as _i647;
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_logs_dao.dart'
    as _i88;
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_projection_dao.dart'
    as _i981;
import 'package:scope_core/layers/data/local/daos/habits/habit_dao.dart'
    as _i545;
import 'package:scope_core/layers/data/local/daos/habits/habit_intervals_dao.dart'
    as _i429;
import 'package:scope_core/layers/data/local/daos/habits/habit_units_dao.dart'
    as _i878;
import 'package:scope_core/layers/data/local/daos/habits/premade_habits_dao.dart'
    as _i938;
import 'package:scope_core/layers/data/local/daos/inventory/daily_shop_items_dao.dart'
    as _i110;
import 'package:scope_core/layers/data/local/daos/inventory/equipped_item_dao.dart'
    as _i1051;
import 'package:scope_core/layers/data/local/daos/inventory/inventory_dao.dart'
    as _i102;
import 'package:scope_core/layers/data/local/daos/inventory/item_instances_dao.dart'
    as _i634;
import 'package:scope_core/layers/data/local/daos/inventory/wishlist_items_dao.dart'
    as _i417;
import 'package:scope_core/layers/data/local/daos/journal/guided_journal_question_set_dao.dart'
    as _i908;
import 'package:scope_core/layers/data/local/daos/journal/journal_entry_dao.dart'
    as _i113;
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_dao.dart'
    as _i777;
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_encounter_dao.dart'
    as _i693;
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_monster_dao.dart'
    as _i714;
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_required_habit_dao.dart'
    as _i991;
import 'package:scope_core/layers/data/local/daos/monsters/premade_monster_dao.dart'
    as _i504;
import 'package:scope_core/layers/data/local/daos/projects/project_dao.dart'
    as _i613;
import 'package:scope_core/layers/data/local/daos/soldiers/soldier_dao.dart'
    as _i1070;
import 'package:scope_core/layers/data/local/daos/tasks/task_dao.dart' as _i759;
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart'
    as _i38;
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart'
    as _i282;
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart'
    as _i26;
import 'package:scope_core/layers/domain/repository/image_storage/image_storage_repository.dart'
    as _i1022;
import 'package:scope_core/layers/domain/repository/notification/notification_repository.dart'
    as _i875;
import 'package:scope_core/layers/domain/repository/remote_config/remote_config_repository.dart'
    as _i260;
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart'
    as _i79;
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart'
    as _i160;
import 'package:scope_core/layers/domain/repository/user/user_repository.dart'
    as _i271;
import 'package:scope_core/layers/domain/services/auth_facade.dart' as _i940;
import 'package:scope_core/layers/domain/services/key_transfer_facade.dart'
    as _i166;
import 'package:scope_core/layers/domain/services/settings_facade.dart'
    as _i769;
import 'package:scope_core/layers/domain/unit_of_work.dart' as _i667;
import 'package:scope_core/layers/domain/usecases/bug_report/submit_bug_report_usecase.dart'
    as _i456;
import 'package:scope_core/layers/domain/usecases/image_storage/upload_profile_image_usecase.dart'
    as _i783;
import 'package:scope_core/layers/domain/usecases/users/get_current_user_data_usecase.dart'
    as _i450;
import 'package:scope_core/layers/domain/usecases/users/update_current_user_usecase.dart'
    as _i573;
import 'package:scope_core/layers/domain/usecases/version_check/check_app_version_usecase.dart'
    as _i290;
import 'package:scope_core/scope_core.dart' as _i394;
import 'package:scope_core/services/analytics/analytics_service.dart' as _i635;
import 'package:scope_core/services/connectivity_service.dart' as _i467;
import 'package:scope_core/services/encryption_service.dart' as _i330;
import 'package:scope_core/services/session_cleanup_service.dart' as _i1070;
import 'package:scope_core/services/settings_service.dart' as _i746;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    await _i394.ScopeCorePackageModule().init(gh);
    final achievementCheckerModule = _$AchievementCheckerModule();
    gh.factory<List<_i336.AchievementChecker>>(
      () => achievementCheckerModule.achievementCheckers,
    );
    gh.factory<_i947.CombatSheetService>(() => _i947.CombatSheetService());
    gh.factory<_i910.EquipmentStatsAggregator>(
      () => _i910.EquipmentStatsAggregator(),
    );
    gh.factory<_i941.RunPvpFightUseCase>(() => _i941.RunPvpFightUseCase());
    gh.factory<_i484.GoalPeriodValidationService>(
      () => _i484.GoalPeriodValidationService(),
    );
    gh.factory<_i807.IntervalNavigatorService>(
      () => _i807.IntervalNavigatorService(),
    );
    gh.factory<_i942.GetCurrentStreakUseCase>(
      () => _i942.GetCurrentStreakUseCase(),
    );
    gh.factory<_i728.GetHabitAllTimeMaxUseCase>(
      () => _i728.GetHabitAllTimeMaxUseCase(),
    );
    gh.factory<_i989.GetHabitPeriodStatisticsUseCase>(
      () => _i989.GetHabitPeriodStatisticsUseCase(),
    );
    gh.factory<_i617.HabitCategoriesBloc>(() => _i617.HabitCategoriesBloc());
    gh.factory<_i1069.ItemGenerationService>(
      () => _i1069.ItemGenerationService(),
    );
    gh.lazySingleton<_i340.DeviceInfoService>(() => _i340.DeviceInfoService());
    gh.lazySingleton<_i1017.ImagePickerService>(
      () => _i1017.ImagePickerService(),
    );
    gh.lazySingleton<_i903.RecoveryCodeHolder>(
      () => _i903.RecoveryCodeHolder(),
    );
    gh.lazySingleton<_i337.SnackBarService>(
      () => const _i337.SnackBarService(),
    );
    gh.lazySingleton<_i94.ArenaOpponentHolder>(
      () => _i94.ArenaOpponentHolder(),
    );
    gh.lazySingleton<_i160.LifegridTutorialPreferencesService>(
      () => _i160.LifegridTutorialPreferencesService(),
    );
    gh.lazySingleton<_i844.TimelineService>(() => _i844.TimelineService());
    gh.lazySingleton<_i17.SoldierAIStrategy>(
      () => const _i17.HeuristicSoldierAI(),
    );
    gh.lazySingleton<_i1012.UserEventRepository>(
      () => _i964.UserEventRepositoryImpl(gh<_i228.UserEventsDao>()),
    );
    gh.lazySingleton<_i947.PremadeInfocardRepository>(
      () => _i727.PremadeInfocardRepositoryImpl(gh<_i479.PremadeInfocardDao>()),
    );
    gh.lazySingleton<_i795.SoldierRepository>(
      () => _i979.SoldierRepositoryImpl(gh<_i1070.SoldierDao>()),
    );
    gh.factory<_i756.EncounterBudgetService>(
      () => _i756.EncounterBudgetService(gh<_i947.CombatSheetService>()),
    );
    gh.factory<_i111.SoldierUnitFactory>(
      () => _i111.SoldierUnitFactory(gh<_i947.CombatSheetService>()),
    );
    gh.factory<_i679.StatAllocationProjectionService>(
      () =>
          _i679.StatAllocationProjectionService(gh<_i947.CombatSheetService>()),
    );
    gh.factory<_i795.SelectAvatarClassUseCase>(
      () => _i795.SelectAvatarClassUseCase(
        gh<_i271.UserRepository>(),
        gh<_i394.AnalyticsService>(),
        gh<_i38.RemoteDbDataSource>(),
      ),
    );
    gh.factory<_i786.GetWhatsNewItemsUseCase>(
      () => _i786.GetWhatsNewItemsUseCase(gh<_i38.RemoteDbDataSource>()),
    );
    gh.factory<_i558.MarkChecklistCompleteUseCase>(
      () => _i558.MarkChecklistCompleteUseCase(
        gh<_i271.UserRepository>(),
        gh<_i1012.UserEventRepository>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.lazySingleton<_i313.UserEventQueuer>(
      () => _i313.UserEventQueuer(gh<_i1012.UserEventRepository>()),
    );
    gh.lazySingleton<_i934.ArenaRepository>(
      () => _i32.ArenaRepositoryImpl(gh<_i38.RemoteDbDataSource>()),
    );
    gh.lazySingleton<_i880.HabitIntervalRepository>(
      () => _i185.HabitIntervalRepositoryImpl(gh<_i429.HabitIntervalsDao>()),
    );
    gh.factory<_i294.EarlySubGoalUnlockService>(
      () => _i294.EarlySubGoalUnlockService(gh<_i160.TimePeriodRepository>()),
    );
    gh.lazySingleton<_i1034.HabitUnitRepository>(
      () => _i201.HabitUnitRepositoryImpl(gh<_i878.HabitUnitsDao>()),
    );
    gh.factory<_i71.BugReportFacade>(
      () => _i71.BugReportFacade(gh<_i456.SubmitBugReportUseCase>()),
    );
    gh.factory<_i185.GetUserLevelStreamUseCase>(
      () => _i185.GetUserLevelStreamUseCase(
        gh<_i271.UserRepository>(),
        gh<_i282.AuthRepository>(),
      ),
    );
    gh.factory<_i586.GetChecklistCompletedUseCase>(
      () => _i586.GetChecklistCompletedUseCase(gh<_i271.UserRepository>()),
    );
    gh.lazySingleton<_i515.AdventureQuestRepository>(
      () => _i130.AdventureQuestRepositoryImpl(gh<_i537.AdventureQuestDao>()),
    );
    gh.lazySingleton<_i547.InventoryRepository>(
      () => _i503.InventoryRepositoryImpl(gh<_i102.InventoryDao>()),
    );
    gh.lazySingleton<_i699.PremadeMonsterRepository>(
      () => _i1044.PremadeMonsterRepositoryImpl(gh<_i504.PremadeMonsterDao>()),
    );
    gh.factory<_i1030.GetAllHabitUnitsUsecase>(
      () => _i1030.GetAllHabitUnitsUsecase(gh<_i1034.HabitUnitRepository>()),
    );
    gh.lazySingleton<_i714.ProjectRepository>(
      () => _i1053.ProjectRepositoryImpl(gh<_i613.ProjectDao>()),
    );
    gh.lazySingleton<_i459.TaskGoalConnectorRepository>(
      () => _i59.TaskGoalConnectorRepositoryImpl(
        gh<_i647.TaskGoalConnectorDao>(),
      ),
    );
    gh.lazySingleton<_i669.HabitCompletionLogRepository>(
      () => _i473.HabitCompletionLogRepositoryImpl(
        gh<_i88.HabitCompletionLogsDao>(),
        gh<_i282.AuthRepository>(),
      ),
    );
    gh.factory<_i134.BuyArenaEntryUseCase>(
      () => _i134.BuyArenaEntryUseCase(
        gh<_i271.UserRepository>(),
        gh<_i38.RemoteDbDataSource>(),
      ),
    );
    gh.lazySingleton<_i274.ItemInstanceRepository>(
      () => _i914.ItemInstanceRepositoryImpl(gh<_i634.ItemInstancesDao>()),
    );
    gh.lazySingleton<_i993.JournalEntryRepository>(
      () => _i437.JournalEntryRepositoryImpl(
        gh<_i113.JournalEntryDao>(),
        gh<_i160.TimePeriodRepository>(),
      ),
    );
    gh.factory<_i41.DeleteJournalEntryUsecase>(
      () => _i41.DeleteJournalEntryUsecase(
        gh<_i993.JournalEntryRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i313.UserEventQueuer>(),
      ),
    );
    gh.factory<_i177.ClearOnboardingPrefsUseCase>(
      () => _i177.ClearOnboardingPrefsUseCase(gh<_i79.SettingsRepository>()),
    );
    gh.factory<_i702.GetOnboardingFromPrefsUseCase>(
      () => _i702.GetOnboardingFromPrefsUseCase(gh<_i79.SettingsRepository>()),
    );
    gh.factory<_i350.SaveOnboardingToPrefsUseCase>(
      () => _i350.SaveOnboardingToPrefsUseCase(gh<_i79.SettingsRepository>()),
    );
    gh.factory<_i782.GetLastSeenWhatsNewAtUseCase>(
      () => _i782.GetLastSeenWhatsNewAtUseCase(gh<_i79.SettingsRepository>()),
    );
    gh.factory<_i416.MarkWhatsNewAsSeenUseCase>(
      () => _i416.MarkWhatsNewAsSeenUseCase(gh<_i79.SettingsRepository>()),
    );
    gh.factory<_i275.RetryAdventureQuestUseCase>(
      () => _i275.RetryAdventureQuestUseCase(
        gh<_i271.UserRepository>(),
        gh<_i515.AdventureQuestRepository>(),
        gh<_i313.UserEventQueuer>(),
      ),
    );
    gh.lazySingleton<_i311.InMemoryCustomHabitRepository>(
      () => _i368.InMemoryCustomHabitRepositoryImpl(),
    );
    gh.factory<_i7.GetAllSoldiersUseCase>(
      () => _i7.GetAllSoldiersUseCase(gh<_i795.SoldierRepository>()),
    );
    gh.factory<_i314.UpdateSoldierUseCase>(
      () => _i314.UpdateSoldierUseCase(gh<_i795.SoldierRepository>()),
    );
    gh.lazySingleton<_i1061.ChecklistItemRepository>(
      () => _i874.ChecklistItemRepositoryImpl(gh<_i764.ChecklistItemDao>()),
    );
    gh.factory<_i445.GetAllProjectsUsecase>(
      () => _i445.GetAllProjectsUsecase(gh<_i714.ProjectRepository>()),
    );
    gh.factory<_i1019.UpdateProjectUsecase>(
      () => _i1019.UpdateProjectUsecase(gh<_i714.ProjectRepository>()),
    );
    gh.lazySingleton<_i619.EquipmentRepository>(
      () => _i442.EquipmentRepositoryImpl(
        gh<_i1051.EquippedItemDao>(),
        gh<_i274.ItemInstanceRepository>(),
      ),
    );
    gh.factory<_i362.GetAllJournalEntriesUsecase>(
      () =>
          _i362.GetAllJournalEntriesUsecase(gh<_i993.JournalEntryRepository>()),
    );
    gh.factory<_i916.UpdateJournalEntryUsecase>(
      () => _i916.UpdateJournalEntryUsecase(gh<_i993.JournalEntryRepository>()),
    );
    gh.factory<_i627.MarkOnboardingCompleteUseCase>(
      () => _i627.MarkOnboardingCompleteUseCase(
        gh<_i79.SettingsRepository>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i238.CompleteChecklistItemUseCase>(
      () => _i238.CompleteChecklistItemUseCase(
        gh<_i1061.ChecklistItemRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i635.AnalyticsService>(),
        gh<_i313.UserEventQueuer>(),
      ),
    );
    gh.factory<_i475.AvatarUnitFactory>(
      () => _i475.AvatarUnitFactory(
        gh<_i947.CombatSheetService>(),
        gh<_i619.EquipmentRepository>(),
        gh<_i910.EquipmentStatsAggregator>(),
      ),
    );
    gh.factory<_i477.MonsterUnitFactory>(
      () => _i477.MonsterUnitFactory(gh<_i756.EncounterBudgetService>()),
    );
    gh.singleton<_i913.TimelineBloc>(
      () => _i913.TimelineBloc(timelineService: gh<_i844.TimelineService>()),
    );
    gh.factory<_i245.BattleSetupService>(
      () => _i245.BattleSetupService(
        gh<_i111.SoldierUnitFactory>(),
        gh<_i477.MonsterUnitFactory>(),
        gh<_i475.AvatarUnitFactory>(),
      ),
    );
    gh.lazySingleton<_i483.DailyShopItemRepository>(
      () => _i619.DailyShopItemRepositoryImpl(gh<_i110.DailyShopItemsDao>()),
    );
    gh.lazySingleton<_i317.AdventureQuestMonsterRepository>(
      () => _i683.AdventureQuestMonsterRepositoryImpl(
        gh<_i612.AdventureQuestMonsterDao>(),
      ),
    );
    gh.lazySingleton<_i808.KeyTransferBloc>(
      () => _i808.KeyTransferBloc(
        keyTransferFacade: gh<_i166.KeyTransferFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.lazySingleton<_i302.InfocardRepository>(
      () => _i50.InfocardRepositoryImpl(gh<_i310.InfocardDao>()),
    );
    gh.lazySingleton<_i196.GoalHabitConnectorRepository>(
      () => _i1024.GoalHabitConnectorRepositoryImpl(
        gh<_i680.GoalHabitConnectorDao>(),
      ),
    );
    gh.lazySingleton<_i102.TaskRepository>(
      () => _i153.TaskRepositoryImpl(
        gh<_i759.TaskDao>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i459.TaskGoalConnectorRepository>(),
        gh<_i714.ProjectRepository>(),
      ),
    );
    gh.factory<_i1022.AvatarBloc>(
      () => _i1022.AvatarBloc(
        imageCacheRepository: gh<_i26.ImageCacheRepository>(),
        authRepository: gh<_i282.AuthRepository>(),
        getCurrentUserDataUseCase: gh<_i450.GetCurrentUserDataUseCase>(),
        userRepository: gh<_i271.UserRepository>(),
      ),
    );
    gh.factory<_i335.DeleteProjectUsecase>(
      () => _i335.DeleteProjectUsecase(
        gh<_i714.ProjectRepository>(),
        gh<_i102.TaskRepository>(),
        gh<_i459.TaskGoalConnectorRepository>(),
        gh<_i667.UnitOfWork>(),
      ),
    );
    gh.factory<_i897.CreateTaskUsecase>(
      () => _i897.CreateTaskUsecase(
        gh<_i102.TaskRepository>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i459.TaskGoalConnectorRepository>(),
        gh<_i714.ProjectRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i394.AnalyticsService>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
      ),
    );
    gh.factory<_i949.CancelQuestNotificationUseCase>(
      () => _i949.CancelQuestNotificationUseCase(
        gh<_i875.NotificationRepository>(),
      ),
    );
    gh.factory<_i601.CheckExactAlarmPermissionUseCase>(
      () => _i601.CheckExactAlarmPermissionUseCase(
        gh<_i875.NotificationRepository>(),
      ),
    );
    gh.factory<_i178.CheckNotificationPermissionUseCase>(
      () => _i178.CheckNotificationPermissionUseCase(
        gh<_i875.NotificationRepository>(),
      ),
    );
    gh.factory<_i327.OpenNotificationSettingsUseCase>(
      () => _i327.OpenNotificationSettingsUseCase(
        gh<_i875.NotificationRepository>(),
      ),
    );
    gh.factory<_i1064.RequestExactAlarmPermissionUseCase>(
      () => _i1064.RequestExactAlarmPermissionUseCase(
        gh<_i875.NotificationRepository>(),
      ),
    );
    gh.factory<_i266.RequestNotificationPermissionUseCase>(
      () => _i266.RequestNotificationPermissionUseCase(
        gh<_i875.NotificationRepository>(),
      ),
    );
    gh.factory<_i479.GetEquippedLoadoutUseCase>(
      () => _i479.GetEquippedLoadoutUseCase(gh<_i619.EquipmentRepository>()),
    );
    gh.lazySingleton<_i278.UserAchievementRepository>(
      () => _i221.UserAchievementRepositoryImpl(gh<_i577.UserAchievementDao>()),
    );
    gh.lazySingleton<_i507.VersionCheckService>(
      () => _i507.VersionCheckService(
        gh<_i260.RemoteConfigRepository>(),
        gh<_i290.CheckAppVersionUseCase>(),
      ),
    );
    gh.lazySingleton<_i552.PremadeTaskRepository>(
      () => _i915.PremadeTaskRepositoryImpl(gh<_i248.PremadeTaskDao>()),
    );
    gh.singleton<_i843.AuthBloc>(
      () => _i843.AuthBloc(
        authFacade: gh<_i940.AuthFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        sessionCleanupService: gh<_i1070.SessionCleanupService>(),
      ),
    );
    gh.factory<_i1035.ChangeParentTaskUsecase>(
      () => _i1035.ChangeParentTaskUsecase(
        gh<_i102.TaskRepository>(),
        gh<_i667.UnitOfWork>(),
      ),
    );
    gh.lazySingleton<_i900.PremadeGoalHabitConnectorRepository>(
      () => _i586.PremadeGoalHabitConnectorRepositoryImpl(
        gh<_i3.PremadeGoalHabitConnectorDao>(),
      ),
    );
    gh.factory<_i539.RemoveInventoryItemsUseCase>(
      () => _i539.RemoveInventoryItemsUseCase(
        gh<_i547.InventoryRepository>(),
        gh<_i619.EquipmentRepository>(),
        gh<_i274.ItemInstanceRepository>(),
      ),
    );
    gh.singleton<_i711.ConnectivityBloc>(
      () => _i711.ConnectivityBloc(
        connectivityService: gh<_i467.ConnectivityService>(),
      ),
    );
    gh.lazySingleton<_i895.GuidedJournalQuestionSetRepository>(
      () => _i935.GuidedJournalQuestionSetRepositoryImpl(
        gh<_i908.GuidedJournalQuestionSetDao>(),
      ),
    );
    gh.lazySingleton<_i43.WishlistItemRepository>(
      () => _i777.WishlistItemRepositoryImpl(gh<_i417.WishlistItemsDao>()),
    );
    gh.lazySingleton<_i377.UserEventService>(
      () => _i377.UserEventService(
        gh<_i1012.UserEventRepository>(),
        gh<_i38.RemoteDbDataSource>(),
        gh<_i282.AuthRepository>(),
      ),
    );
    gh.factory<_i391.WishlistImageBloc>(
      () => _i391.WishlistImageBloc(
        imageCacheRepository: gh<_i26.ImageCacheRepository>(),
      ),
    );
    gh.factory<_i952.ResetHabitUseCase>(
      () => _i952.ResetHabitUseCase(
        habitIntervalRepository: gh<_i880.HabitIntervalRepository>(),
        habitCompletionLogRepository: gh<_i669.HabitCompletionLogRepository>(),
        unitOfWork: gh<_i667.UnitOfWork>(),
      ),
    );
    gh.lazySingleton<_i24.PremadeDungeonMonsterRepository>(
      () => _i85.PremadeDungeonMonsterRepositoryImpl(
        gh<_i714.PremadeDungeonMonsterDao>(),
      ),
    );
    gh.factory<_i5.GetTasksInTimePeriodUsecase>(
      () => _i5.GetTasksInTimePeriodUsecase(
        gh<_i102.TaskRepository>(),
        gh<_i160.TimePeriodRepository>(),
      ),
    );
    gh.lazySingleton<_i323.PremadeDungeonRepository>(
      () => _i859.PremadeDungeonRepositoryImpl(
        gh<_i777.PremadeDungeonDao>(),
        gh<_i991.PremadeDungeonRequiredHabitDao>(),
      ),
    );
    gh.lazySingleton<_i201.PremadeDungeonEncounterRepository>(
      () => _i136.PremadeDungeonEncounterRepositoryImpl(
        gh<_i693.PremadeDungeonEncounterDao>(),
      ),
    );
    gh.factory<_i750.UndoTaskDeletionUsecase>(
      () => _i750.UndoTaskDeletionUsecase(
        gh<_i102.TaskRepository>(),
        gh<_i459.TaskGoalConnectorRepository>(),
        gh<_i667.UnitOfWork>(),
      ),
    );
    gh.lazySingleton<_i455.DungeonFightRepository>(
      () => _i70.DungeonFightRepositoryImpl(gh<_i512.DungeonFightDao>()),
    );
    gh.factory<_i883.SeedChecklistItemsUseCase>(
      () => _i883.SeedChecklistItemsUseCase(
        gh<_i1061.ChecklistItemRepository>(),
        gh<_i282.AuthRepository>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.factory<_i559.UpdateHabitCompletionLogUseCase>(
      () => _i559.UpdateHabitCompletionLogUseCase(
        habitCompletionLogRepository: gh<_i669.HabitCompletionLogRepository>(),
      ),
    );
    gh.lazySingleton<_i601.ArenaFightRepository>(
      () => _i962.ArenaFightRepositoryImpl(gh<_i10.ArenaFightDao>()),
    );
    gh.lazySingleton<_i277.LeaderboardRepository>(
      () => _i820.LeaderboardRepositoryImpl(
        gh<_i38.RemoteDbDataSource>(),
        gh<_i271.UserRepository>(),
      ),
    );
    gh.factory<_i744.GetAllInventoryEntriesUseCase>(
      () =>
          _i744.GetAllInventoryEntriesUseCase(gh<_i547.InventoryRepository>()),
    );
    gh.factory<_i90.UndoHabitCompletionLogDeletionUseCase>(
      () => _i90.UndoHabitCompletionLogDeletionUseCase(
        habitCompletionLogRepository: gh<_i669.HabitCompletionLogRepository>(),
        userRepository: gh<_i271.UserRepository>(),
        completionEventService: gh<_i313.UserEventQueuer>(),
        unitOfWork: gh<_i667.UnitOfWork>(),
      ),
    );
    gh.factory<_i964.UnequipItemUseCase>(
      () => _i964.UnequipItemUseCase(
        gh<_i619.EquipmentRepository>(),
        gh<_i547.InventoryRepository>(),
        gh<_i667.UnitOfWork>(),
      ),
    );
    gh.factory<_i743.GetPremadeGoalHabitConnectorsUseCase>(
      () => _i743.GetPremadeGoalHabitConnectorsUseCase(
        gh<_i900.PremadeGoalHabitConnectorRepository>(),
      ),
    );
    gh.factory<_i300.NotificationPermissionCubit>(
      () => _i300.NotificationPermissionCubit(
        checkNotificationPermissionUseCase:
            gh<_i178.CheckNotificationPermissionUseCase>(),
        requestNotificationPermissionUseCase:
            gh<_i266.RequestNotificationPermissionUseCase>(),
        openNotificationSettingsUseCase:
            gh<_i327.OpenNotificationSettingsUseCase>(),
        checkExactAlarmPermissionUseCase:
            gh<_i601.CheckExactAlarmPermissionUseCase>(),
        requestExactAlarmPermissionUseCase:
            gh<_i1064.RequestExactAlarmPermissionUseCase>(),
      ),
    );
    gh.factory<_i1058.GrantArenaVictoryRewardUseCase>(
      () => _i1058.GrantArenaVictoryRewardUseCase(
        gh<_i271.UserRepository>(),
        gh<_i601.ArenaFightRepository>(),
        gh<_i313.UserEventQueuer>(),
      ),
    );
    gh.factory<_i192.RemoveTaskFromGoalUsecase>(
      () => _i192.RemoveTaskFromGoalUsecase(
        gh<_i459.TaskGoalConnectorRepository>(),
      ),
    );
    gh.factory<_i298.OnboardingFacade>(
      () => _i298.OnboardingFacade(
        gh<_i350.SaveOnboardingToPrefsUseCase>(),
        gh<_i702.GetOnboardingFromPrefsUseCase>(),
        gh<_i177.ClearOnboardingPrefsUseCase>(),
        gh<_i627.MarkOnboardingCompleteUseCase>(),
      ),
    );
    gh.factory<_i1060.GetArenaChargesUseCase>(
      () => _i1060.GetArenaChargesUseCase(gh<_i38.RemoteDbDataSource>()),
    );
    gh.lazySingleton<_i499.HabitTimerService>(
      () => _i499.HabitTimerService(
        gh<_i875.NotificationRepository>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i816.ScheduleQuestNotificationUseCase>(
      () => _i816.ScheduleQuestNotificationUseCase(
        gh<_i875.NotificationRepository>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i534.ScheduleRetrospectionReminderUseCase>(
      () => _i534.ScheduleRetrospectionReminderUseCase(
        gh<_i875.NotificationRepository>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i665.CheckDungeonWonUseCase>(
      () => _i665.CheckDungeonWonUseCase(gh<_i455.DungeonFightRepository>()),
    );
    gh.factory<_i1056.RecordDungeonFightUseCase>(
      () =>
          _i1056.RecordDungeonFightUseCase(gh<_i455.DungeonFightRepository>()),
    );
    gh.factory<_i559.GetAllItemInstancesUseCase>(
      () =>
          _i559.GetAllItemInstancesUseCase(gh<_i274.ItemInstanceRepository>()),
    );
    gh.lazySingleton<_i443.HabitRepository>(
      () => _i950.HabitRepositoryImpl(
        gh<_i545.HabitDao>(),
        gh<_i330.EncryptionService>(),
        gh<_i1034.HabitUnitRepository>(),
        gh<_i880.HabitIntervalRepository>(),
        gh<_i669.HabitCompletionLogRepository>(),
        gh<_i795.SoldierRepository>(),
        gh<_i394.DayChangeService>(),
      ),
    );
    gh.factory<_i964.CreateJournalEntryUsecase>(
      () => _i964.CreateJournalEntryUsecase(
        gh<_i993.JournalEntryRepository>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i394.AnalyticsService>(),
        gh<_i271.UserRepository>(),
        gh<_i313.UserEventQueuer>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
      ),
    );
    gh.factory<_i811.GrantTimerBattleVictoryUseCase>(
      () => _i811.GrantTimerBattleVictoryUseCase(
        gh<_i669.HabitCompletionLogRepository>(),
        gh<_i443.HabitRepository>(),
      ),
    );
    gh.factory<_i656.DeleteWishlistItemUseCase>(
      () => _i656.DeleteWishlistItemUseCase(gh<_i43.WishlistItemRepository>()),
    );
    gh.factory<_i383.GetWishlistItemsStreamUseCase>(
      () => _i383.GetWishlistItemsStreamUseCase(
        gh<_i43.WishlistItemRepository>(),
      ),
    );
    gh.factory<_i139.UpdateWishlistItemUseCase>(
      () => _i139.UpdateWishlistItemUseCase(gh<_i43.WishlistItemRepository>()),
    );
    gh.factory<_i111.CreateHabitUnitUseCase>(
      () => _i111.CreateHabitUnitUseCase(gh<_i1034.HabitUnitRepository>()),
    );
    gh.factory<_i16.DeleteHabitUnitUseCase>(
      () => _i16.DeleteHabitUnitUseCase(gh<_i1034.HabitUnitRepository>()),
    );
    gh.factory<_i5.UndoHabitUnitDeletionUseCase>(
      () => _i5.UndoHabitUnitDeletionUseCase(gh<_i1034.HabitUnitRepository>()),
    );
    gh.factory<_i244.UpdateHabitUnitUseCase>(
      () => _i244.UpdateHabitUnitUseCase(gh<_i1034.HabitUnitRepository>()),
    );
    gh.factory<_i204.ApplyStatsUseCase>(
      () => _i204.ApplyStatsUseCase(
        gh<_i795.SoldierRepository>(),
        gh<_i394.AnalyticsService>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
      ),
    );
    gh.lazySingleton<_i497.WhatsNewBloc>(
      () => _i497.WhatsNewBloc(
        gh<_i786.GetWhatsNewItemsUseCase>(),
        gh<_i782.GetLastSeenWhatsNewAtUseCase>(),
        gh<_i416.MarkWhatsNewAsSeenUseCase>(),
      ),
    );
    gh.factory<_i779.GetAllTasksUsecase>(
      () => _i779.GetAllTasksUsecase(gh<_i102.TaskRepository>()),
    );
    gh.lazySingleton<_i533.HabitCompletionProjectionRepository>(
      () => _i868.HabitCompletionProjectionRepositoryImpl(
        gh<_i981.HabitCompletionProjectionDao>(),
        gh<_i1034.HabitUnitRepository>(),
      ),
    );
    gh.factory<_i968.DeleteTaskUsecase>(
      () => _i968.DeleteTaskUsecase(
        gh<_i102.TaskRepository>(),
        gh<_i459.TaskGoalConnectorRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.lazySingleton<_i678.PremadeHabitRepository>(
      () => _i957.PremadeHabitRepositoryImpl(
        gh<_i938.PremadeHabitsDao>(),
        gh<_i1034.HabitUnitRepository>(),
        gh<_i880.HabitIntervalRepository>(),
        gh<_i271.UserRepository>(),
      ),
    );
    gh.lazySingleton<_i95.PremadeGoalGuidedJournalRepository>(
      () => _i660.PremadeGoalGuidedJournalRepositoryImpl(
        gh<_i977.PremadeGoalGuidedJournalDao>(),
        gh<_i895.GuidedJournalQuestionSetRepository>(),
      ),
    );
    gh.factory<_i810.GetQuestionSetByIdUsecase>(
      () => _i810.GetQuestionSetByIdUsecase(
        gh<_i895.GuidedJournalQuestionSetRepository>(),
      ),
    );
    gh.factory<_i756.MatchmakeArenaOpponentUseCase>(
      () => _i756.MatchmakeArenaOpponentUseCase(gh<_i934.ArenaRepository>()),
    );
    gh.factory<_i941.BugReportBloc>(
      () => _i941.BugReportBloc(
        bugReportFacade: gh<_i71.BugReportFacade>(),
        deviceInfoService: gh<_i340.DeviceInfoService>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i268.BuyWishlistItemUseCase>(
      () => _i268.BuyWishlistItemUseCase(
        gh<_i43.WishlistItemRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i313.UserEventQueuer>(),
      ),
    );
    gh.factory<_i1030.PremadeTaskCreatorService>(
      () => _i1030.PremadeTaskCreatorService(
        gh<_i102.TaskRepository>(),
        gh<_i459.TaskGoalConnectorRepository>(),
        gh<_i302.InfocardRepository>(),
      ),
    );
    gh.factory<_i308.GetDungeonRecommendedLevelUseCase>(
      () => _i308.GetDungeonRecommendedLevelUseCase(
        gh<_i201.PremadeDungeonEncounterRepository>(),
        gh<_i24.PremadeDungeonMonsterRepository>(),
      ),
    );
    gh.factory<_i112.GetAllAdventureQuestsUseCase>(
      () => _i112.GetAllAdventureQuestsUseCase(
        gh<_i515.AdventureQuestRepository>(),
      ),
    );
    gh.factory<_i857.DeleteHabitCompletionLogUseCase>(
      () => _i857.DeleteHabitCompletionLogUseCase(
        habitCompletionLogRepository: gh<_i669.HabitCompletionLogRepository>(),
        userRepository: gh<_i271.UserRepository>(),
        completionEventService: gh<_i313.UserEventQueuer>(),
      ),
    );
    gh.factory<_i375.GetArenaFightHistoryUseCase>(
      () => _i375.GetArenaFightHistoryUseCase(
        gh<_i601.ArenaFightRepository>(),
        gh<_i934.ArenaRepository>(),
      ),
    );
    gh.factory<_i299.SquadGenerationService>(
      () => _i299.SquadGenerationService(
        gh<_i699.PremadeMonsterRepository>(),
        gh<_i317.AdventureQuestMonsterRepository>(),
      ),
    );
    gh.factory<_i611.AnalyzeJournalEntryStatsUseCase>(
      () => _i611.AnalyzeJournalEntryStatsUseCase(
        gh<_i38.RemoteDbDataSource>(),
        gh<_i993.JournalEntryRepository>(),
      ),
    );
    gh.factory<_i283.CreateWishlistItemUseCase>(
      () => _i283.CreateWishlistItemUseCase(
        gh<_i43.WishlistItemRepository>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
      ),
    );
    gh.factory<_i289.WatchGlobalQuestionSetsUsecase>(
      () => _i289.WatchGlobalQuestionSetsUsecase(
        gh<_i895.GuidedJournalQuestionSetRepository>(),
        gh<_i95.PremadeGoalGuidedJournalRepository>(),
      ),
    );
    gh.factory<_i112.UnlinkPremadeHabitUseCase>(
      () => _i112.UnlinkPremadeHabitUseCase(
        habitRepository: gh<_i443.HabitRepository>(),
        habitIntervalRepository: gh<_i880.HabitIntervalRepository>(),
        userEventRepository: gh<_i1012.UserEventRepository>(),
        premadeHabitRepository: gh<_i678.PremadeHabitRepository>(),
        habitUnitRepository: gh<_i1034.HabitUnitRepository>(),
        unitOfWork: gh<_i667.UnitOfWork>(),
      ),
    );
    gh.factory<_i804.UndoJournalEntryDeletionUsecase>(
      () => _i804.UndoJournalEntryDeletionUsecase(
        gh<_i993.JournalEntryRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i313.UserEventQueuer>(),
        gh<_i667.UnitOfWork>(),
      ),
    );
    gh.factory<_i826.GetLeaderboardPageUseCase>(
      () => _i826.GetLeaderboardPageUseCase(gh<_i277.LeaderboardRepository>()),
    );
    gh.factory<_i312.GetMyRankUseCase>(
      () => _i312.GetMyRankUseCase(gh<_i277.LeaderboardRepository>()),
    );
    gh.factory<_i362.GetUserEquipmentUseCase>(
      () => _i362.GetUserEquipmentUseCase(gh<_i277.LeaderboardRepository>()),
    );
    gh.factory<_i21.CompleteInfocardUsecase>(
      () => _i21.CompleteInfocardUsecase(
        gh<_i302.InfocardRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i313.UserEventQueuer>(),
      ),
    );
    gh.factory<_i920.TriggerTaskCompletionUsecase>(
      () => _i920.TriggerTaskCompletionUsecase(
        gh<_i102.TaskRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i394.AnalyticsService>(),
        gh<_i271.UserRepository>(),
        gh<_i313.UserEventQueuer>(),
      ),
    );
    gh.factory<_i653.GetRealLifeStatsUseCase>(
      () => _i653.GetRealLifeStatsUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i443.HabitRepository>(),
        gh<_i993.JournalEntryRepository>(),
        gh<_i394.DayChangeService>(),
      ),
    );
    gh.factory<_i520.GrantInventoryItemUseCase>(
      () => _i520.GrantInventoryItemUseCase(
        gh<_i547.InventoryRepository>(),
        gh<_i274.ItemInstanceRepository>(),
      ),
    );
    gh.factory<_i437.GetJournalEntryByIdUsecase>(
      () =>
          _i437.GetJournalEntryByIdUsecase(gh<_i993.JournalEntryRepository>()),
    );
    gh.factory<_i48.CreateProjectUsecase>(
      () => _i48.CreateProjectUsecase(
        gh<_i714.ProjectRepository>(),
        gh<_i394.AnalyticsService>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
      ),
    );
    gh.factory<_i732.GetHabitCompletionProjectionsUseCase>(
      () => _i732.GetHabitCompletionProjectionsUseCase(
        gh<_i533.HabitCompletionProjectionRepository>(),
      ),
    );
    gh.factory<_i308.GetProjectionsByPremadeHabitIdUseCase>(
      () => _i308.GetProjectionsByPremadeHabitIdUseCase(
        gh<_i533.HabitCompletionProjectionRepository>(),
      ),
    );
    gh.factory<_i32.GetAllChecklistItemsUseCase>(
      () => _i32.GetAllChecklistItemsUseCase(
        gh<_i1061.ChecklistItemRepository>(),
      ),
    );
    gh.factory<_i653.GetCustomPremadeHabitsUseCase>(
      () => _i653.GetCustomPremadeHabitsUseCase(
        gh<_i38.RemoteDbDataSource>(),
        gh<_i311.InMemoryCustomHabitRepository>(),
      ),
    );
    gh.factory<_i503.UploadWishlistItemImageUseCase>(
      () => _i503.UploadWishlistItemImageUseCase(
        gh<_i1022.ImageStorageRepository>(),
        gh<_i38.RemoteDbDataSource>(),
        gh<_i282.AuthRepository>(),
        gh<_i43.WishlistItemRepository>(),
      ),
    );
    gh.factory<_i722.SellItemUseCase>(
      () => _i722.SellItemUseCase(
        gh<_i547.InventoryRepository>(),
        gh<_i619.EquipmentRepository>(),
        gh<_i274.ItemInstanceRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i313.UserEventQueuer>(),
      ),
    );
    gh.factory<_i627.StartHabitTimerBattleUseCase>(
      () => _i627.StartHabitTimerBattleUseCase(
        gh<_i795.SoldierRepository>(),
        gh<_i699.PremadeMonsterRepository>(),
        gh<_i245.BattleSetupService>(),
      ),
    );
    gh.factory<_i638.ApplyAvatarStatsUseCase>(
      () => _i638.ApplyAvatarStatsUseCase(
        gh<_i271.UserRepository>(),
        gh<_i394.AnalyticsService>(),
        gh<_i1012.UserEventRepository>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
      ),
    );
    gh.factory<_i190.RefreshUserRealLifeStatsUseCase>(
      () => _i190.RefreshUserRealLifeStatsUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i443.HabitRepository>(),
        gh<_i993.JournalEntryRepository>(),
        gh<_i1012.UserEventRepository>(),
      ),
    );
    gh.factory<_i352.EquipItemUseCase>(
      () => _i352.EquipItemUseCase(
        gh<_i619.EquipmentRepository>(),
        gh<_i547.InventoryRepository>(),
        gh<_i274.ItemInstanceRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i394.AnalyticsService>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
      ),
    );
    gh.factory<_i517.StartBossPhaseUseCase>(
      () => _i517.StartBossPhaseUseCase(gh<_i245.BattleSetupService>()),
    );
    gh.lazySingleton<_i968.DailyShopService>(
      () => _i968.DailyShopService(
        gh<_i483.DailyShopItemRepository>(),
        gh<_i1069.ItemGenerationService>(),
        gh<_i271.UserRepository>(),
      ),
    );
    gh.factory<_i809.ChangeTaskDeadlineUsecase>(
      () => _i809.ChangeTaskDeadlineUsecase(
        gh<_i102.TaskRepository>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i667.UnitOfWork>(),
      ),
    );
    gh.factory<_i802.UpdateTaskUsecase>(
      () => _i802.UpdateTaskUsecase(
        gh<_i102.TaskRepository>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i667.UnitOfWork>(),
      ),
    );
    gh.factory<_i20.UpdateHabitBannerUseCase>(
      () => _i20.UpdateHabitBannerUseCase(
        gh<_i1022.ImageStorageRepository>(),
        gh<_i38.RemoteDbDataSource>(),
        gh<_i678.PremadeHabitRepository>(),
      ),
    );
    gh.factory<_i428.TaskSearchBloc>(
      () => _i428.TaskSearchBloc(
        getAllTasks: gh<_i779.GetAllTasksUsecase>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i654.GetTasksForJournalSuggestionUsecase>(
      () =>
          _i654.GetTasksForJournalSuggestionUsecase(gh<_i102.TaskRepository>()),
    );
    gh.factory<_i91.GetAllArenaFightsUseCase>(
      () => _i91.GetAllArenaFightsUseCase(gh<_i601.ArenaFightRepository>()),
    );
    gh.factory<_i761.UpdatePublishedHabitUseCase>(
      () => _i761.UpdatePublishedHabitUseCase(
        gh<_i38.RemoteDbDataSource>(),
        gh<_i282.AuthRepository>(),
        gh<_i678.PremadeHabitRepository>(),
        gh<_i880.HabitIntervalRepository>(),
        gh<_i311.InMemoryCustomHabitRepository>(),
      ),
    );
    gh.factory<_i49.SoldierFacade>(
      () => _i49.SoldierFacade(
        gh<_i314.UpdateSoldierUseCase>(),
        gh<_i204.ApplyStatsUseCase>(),
      ),
    );
    gh.factory<_i641.ProfileFacade>(
      () => _i641.ProfileFacade(
        gh<_i783.UploadProfileImageUseCase>(),
        gh<_i573.UpdateCurrentUserUsecase>(),
        gh<_i185.GetUserLevelStreamUseCase>(),
        gh<_i450.GetCurrentUserDataUseCase>(),
        gh<_i638.ApplyAvatarStatsUseCase>(),
        gh<_i795.SelectAvatarClassUseCase>(),
      ),
    );
    gh.factory<_i924.RecordArenaFightUseCase>(
      () => _i924.RecordArenaFightUseCase(
        gh<_i601.ArenaFightRepository>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.factory<_i270.PrepareCachedPremadeHabitUseCase>(
      () => _i270.PrepareCachedPremadeHabitUseCase(
        gh<_i678.PremadeHabitRepository>(),
        gh<_i1034.HabitUnitRepository>(),
        gh<_i880.HabitIntervalRepository>(),
        gh<_i667.UnitOfWork>(),
      ),
    );
    gh.factory<_i511.GetAllDungeonFightsUseCase>(
      () =>
          _i511.GetAllDungeonFightsUseCase(gh<_i455.DungeonFightRepository>()),
    );
    gh.lazySingleton<_i385.AchievementDefinitionRepository>(
      () => _i243.AchievementDefinitionRepositoryImpl(
        gh<_i278.UserAchievementRepository>(),
        gh<_i38.RemoteDbDataSource>(),
      ),
    );
    gh.factory<_i829.CleanupEphemeralEntitiesUseCase>(
      () => _i829.CleanupEphemeralEntitiesUseCase(
        gh<_i483.DailyShopItemRepository>(),
        gh<_i317.AdventureQuestMonsterRepository>(),
        gh<_i515.AdventureQuestRepository>(),
        gh<_i601.ArenaFightRepository>(),
      ),
    );
    gh.factory<_i770.LeaderboardFacade>(
      () => _i770.LeaderboardFacade(
        gh<_i826.GetLeaderboardPageUseCase>(),
        gh<_i312.GetMyRankUseCase>(),
        gh<_i362.GetUserEquipmentUseCase>(),
      ),
    );
    gh.factory<_i550.BattleLoadingService>(
      () => _i550.BattleLoadingService(
        gh<_i443.HabitRepository>(),
        gh<_i245.BattleSetupService>(),
        gh<_i271.UserRepository>(),
      ),
    );
    gh.factory<_i317.ApplyBattleRewardsUseCase>(
      () => _i317.ApplyBattleRewardsUseCase(
        gh<_i394.AnalyticsService>(),
        gh<_i1056.RecordDungeonFightUseCase>(),
        gh<_i271.UserRepository>(),
        gh<_i313.UserEventQueuer>(),
        gh<_i1069.ItemGenerationService>(),
        gh<_i274.ItemInstanceRepository>(),
        gh<_i547.InventoryRepository>(),
      ),
    );
    gh.lazySingleton<_i504.PremadeGoalRepository>(
      () => _i1037.PremadeGoalRepositoryImpl(
        gh<_i264.PremadeGoalDao>(),
        gh<_i552.PremadeTaskRepository>(),
        gh<_i947.PremadeInfocardRepository>(),
        gh<_i95.PremadeGoalGuidedJournalRepository>(),
        gh<_i678.PremadeHabitRepository>(),
        gh<_i900.PremadeGoalHabitConnectorRepository>(),
      ),
    );
    gh.factory<_i630.HabitCompletionChecker>(
      () => _i630.HabitCompletionChecker(gh<_i443.HabitRepository>()),
    );
    gh.factory<_i194.CheckHabitSlotLimitUseCase>(
      () => _i194.CheckHabitSlotLimitUseCase(
        gh<_i443.HabitRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i282.AuthRepository>(),
      ),
    );
    gh.factory<_i204.LeaderboardBloc>(
      () => _i204.LeaderboardBloc(gh<_i770.LeaderboardFacade>()),
    );
    gh.factory<_i752.UserEquipmentBloc>(
      () => _i752.UserEquipmentBloc(gh<_i770.LeaderboardFacade>()),
    );
    gh.singleton<_i1053.UserRankCubit>(
      () => _i1053.UserRankCubit(gh<_i770.LeaderboardFacade>()),
    );
    gh.factory<_i248.AchievementCheckService>(
      () => _i248.AchievementCheckService(
        gh<_i278.UserAchievementRepository>(),
        gh<_i385.AchievementDefinitionRepository>(),
        gh<_i271.UserRepository>(),
        gh<List<_i336.AchievementChecker>>(),
        gh<_i313.UserEventQueuer>(),
        gh<_i635.AnalyticsService>(),
      ),
    );
    gh.factory<_i870.GetPremadeHabitsUseCase>(
      () => _i870.GetPremadeHabitsUseCase(gh<_i678.PremadeHabitRepository>()),
    );
    gh.lazySingleton<_i706.DailyQuestService>(
      () => _i706.DailyQuestService(
        gh<_i515.AdventureQuestRepository>(),
        gh<_i317.AdventureQuestMonsterRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i299.SquadGenerationService>(),
        gh<_i816.ScheduleQuestNotificationUseCase>(),
        gh<_i949.CancelQuestNotificationUseCase>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.factory<_i280.GetAllHabitsUseCase>(
      () => _i280.GetAllHabitsUseCase(gh<_i443.HabitRepository>()),
    );
    gh.factory<_i202.UpdateLocalHabitsFromPremadeHabitsUseCase>(
      () => _i202.UpdateLocalHabitsFromPremadeHabitsUseCase(
        gh<_i443.HabitRepository>(),
      ),
    );
    gh.factory<_i1003.GetHabitStatisticsForJournalSuggestionUsecase>(
      () => _i1003.GetHabitStatisticsForJournalSuggestionUsecase(
        gh<_i443.HabitRepository>(),
      ),
    );
    gh.factory<_i976.GetHabitsForDay>(
      () => _i976.GetHabitsForDay(gh<_i443.HabitRepository>()),
    );
    gh.factory<_i640.DungeonDetailFacade>(
      () => _i640.DungeonDetailFacade(
        gh<_i665.CheckDungeonWonUseCase>(),
        gh<_i455.DungeonFightRepository>(),
        gh<_i323.PremadeDungeonRepository>(),
        gh<_i678.PremadeHabitRepository>(),
        gh<_i308.GetDungeonRecommendedLevelUseCase>(),
      ),
    );
    gh.factory<_i840.BattleRealLifeStatsService>(
      () => _i840.BattleRealLifeStatsService(
        gh<_i443.HabitRepository>(),
        gh<_i993.JournalEntryRepository>(),
      ),
    );
    gh.factory<_i896.GetTotalHabitCompletionsUseCase>(
      () => _i896.GetTotalHabitCompletionsUseCase(
        gh<_i443.HabitRepository>(),
        gh<_i880.HabitIntervalRepository>(),
        gh<_i669.HabitCompletionLogRepository>(),
      ),
    );
    gh.factory<_i916.WishlistFacade>(
      () => _i916.WishlistFacade(
        gh<_i283.CreateWishlistItemUseCase>(),
        gh<_i139.UpdateWishlistItemUseCase>(),
        gh<_i656.DeleteWishlistItemUseCase>(),
        gh<_i268.BuyWishlistItemUseCase>(),
        gh<_i383.GetWishlistItemsStreamUseCase>(),
        gh<_i503.UploadWishlistItemImageUseCase>(),
      ),
    );
    gh.factory<_i278.WishlistItemModificationBloc>(
      () => _i278.WishlistItemModificationBloc(
        gh<_i916.WishlistFacade>(),
        gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i1059.WishlistBloc>(
      () => _i1059.WishlistBloc(
        gh<_i916.WishlistFacade>(),
        gh<_i337.SnackBarService>(),
      ),
    );
    gh.lazySingleton<_i818.GoalRepository>(
      () => _i1045.GoalRepositoryImpl(
        gh<_i660.GoalDao>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i102.TaskRepository>(),
        gh<_i459.TaskGoalConnectorRepository>(),
        gh<_i302.InfocardRepository>(),
        gh<_i443.HabitRepository>(),
        gh<_i196.GoalHabitConnectorRepository>(),
        gh<_i95.PremadeGoalGuidedJournalRepository>(),
        gh<_i993.JournalEntryRepository>(),
        gh<_i455.DungeonFightRepository>(),
        gh<_i323.PremadeDungeonRepository>(),
      ),
    );
    gh.factory<_i329.ArchivePublishedHabitUseCase>(
      () => _i329.ArchivePublishedHabitUseCase(
        gh<_i38.RemoteDbDataSource>(),
        gh<_i443.HabitRepository>(),
        gh<_i678.PremadeHabitRepository>(),
        gh<_i880.HabitIntervalRepository>(),
        gh<_i1034.HabitUnitRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i394.AnalyticsService>(),
        gh<_i282.AuthRepository>(),
      ),
    );
    gh.factory<_i711.RerollShopItemsUseCase>(
      () => _i711.RerollShopItemsUseCase(
        gh<_i271.UserRepository>(),
        gh<_i968.DailyShopService>(),
        gh<_i313.UserEventQueuer>(),
      ),
    );
    gh.factory<_i635.JournalEntryFacade>(
      () => _i635.JournalEntryFacade(
        gh<_i964.CreateJournalEntryUsecase>(),
        gh<_i916.UpdateJournalEntryUsecase>(),
        gh<_i41.DeleteJournalEntryUsecase>(),
        gh<_i362.GetAllJournalEntriesUsecase>(),
        gh<_i804.UndoJournalEntryDeletionUsecase>(),
        gh<_i611.AnalyzeJournalEntryStatsUseCase>(),
        gh<_i289.WatchGlobalQuestionSetsUsecase>(),
        gh<_i810.GetQuestionSetByIdUsecase>(),
        gh<_i437.GetJournalEntryByIdUsecase>(),
      ),
    );
    gh.factory<_i299.UpdateGoalUsecase>(
      () => _i299.UpdateGoalUsecase(
        gh<_i818.GoalRepository>(),
        gh<_i667.UnitOfWork>(),
      ),
    );
    gh.factory<_i290.ProjectFacade>(
      () => _i290.ProjectFacade(
        gh<_i48.CreateProjectUsecase>(),
        gh<_i1019.UpdateProjectUsecase>(),
        gh<_i335.DeleteProjectUsecase>(),
        gh<_i445.GetAllProjectsUsecase>(),
      ),
    );
    gh.factory<_i20.StartPvpBattleUseCase>(
      () => _i20.StartPvpBattleUseCase(
        gh<_i282.AuthRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i840.BattleRealLifeStatsService>(),
        gh<_i245.BattleSetupService>(),
      ),
    );
    gh.factory<_i659.AvatarDetailBloc>(
      () => _i659.AvatarDetailBloc(
        profileFacade: gh<_i641.ProfileFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i868.ReconcileRetrospectionNotificationsUseCase>(
      () => _i868.ReconcileRetrospectionNotificationsUseCase(
        gh<_i818.GoalRepository>(),
        gh<_i394.NotificationRepository>(),
        gh<_i534.ScheduleRetrospectionReminderUseCase>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i346.ChecklistFacade>(
      () => _i346.ChecklistFacade(
        gh<_i883.SeedChecklistItemsUseCase>(),
        gh<_i32.GetAllChecklistItemsUseCase>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
        gh<_i558.MarkChecklistCompleteUseCase>(),
        gh<_i586.GetChecklistCompletedUseCase>(),
      ),
    );
    gh.factory<_i534.DungeonDetailBloc>(
      () => _i534.DungeonDetailBloc(gh<_i640.DungeonDetailFacade>()),
    );
    gh.factory<_i931.HabitTimerBattleBloc>(
      () => _i931.HabitTimerBattleBloc(
        gh<_i627.StartHabitTimerBattleUseCase>(),
        gh<_i811.GrantTimerBattleVictoryUseCase>(),
      ),
    );
    gh.factory<_i102.UpdateGoalSettingsUsecase>(
      () => _i102.UpdateGoalSettingsUsecase(
        gh<_i818.GoalRepository>(),
        gh<_i868.ReconcileRetrospectionNotificationsUseCase>(),
      ),
    );
    gh.factory<_i96.CheckLeafGoalAutoCompletionUsecase>(
      () => _i96.CheckLeafGoalAutoCompletionUsecase(gh<_i818.GoalRepository>()),
    );
    gh.factory<_i242.GetAllGoalsUsecase>(
      () => _i242.GetAllGoalsUsecase(gh<_i818.GoalRepository>()),
    );
    gh.factory<_i397.BuyShopItemUseCase>(
      () => _i397.BuyShopItemUseCase(
        gh<_i483.DailyShopItemRepository>(),
        gh<_i274.ItemInstanceRepository>(),
        gh<_i547.InventoryRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i968.DailyShopService>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
        gh<_i313.UserEventQueuer>(),
      ),
    );
    gh.factory<_i1051.PublishHabitUseCase>(
      () => _i1051.PublishHabitUseCase(
        gh<_i38.RemoteDbDataSource>(),
        gh<_i678.PremadeHabitRepository>(),
        gh<_i443.HabitRepository>(),
        gh<_i1034.HabitUnitRepository>(),
        gh<_i880.HabitIntervalRepository>(),
        gh<_i20.UpdateHabitBannerUseCase>(),
        gh<_i282.AuthRepository>(),
      ),
    );
    gh.factory<_i1.InventoryFacade>(
      () => _i1.InventoryFacade(
        gh<_i744.GetAllInventoryEntriesUseCase>(),
        gh<_i559.GetAllItemInstancesUseCase>(),
        gh<_i520.GrantInventoryItemUseCase>(),
        gh<_i539.RemoveInventoryItemsUseCase>(),
        gh<_i722.SellItemUseCase>(),
        gh<_i352.EquipItemUseCase>(),
        gh<_i964.UnequipItemUseCase>(),
        gh<_i479.GetEquippedLoadoutUseCase>(),
      ),
    );
    gh.factory<_i539.WishlistItemDetailBloc>(
      () => _i539.WishlistItemDetailBloc(
        gh<_i43.WishlistItemRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i916.WishlistFacade>(),
        gh<_i337.SnackBarService>(),
      ),
    );
    gh.factoryParam<
      _i71.GuidedJournalEntryBloc,
      _i707.GuidedJournalEntryPageParams,
      dynamic
    >(
      (params, _) => _i71.GuidedJournalEntryBloc(
        facade: gh<_i635.JournalEntryFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        params: params,
      ),
    );
    gh.factory<_i391.ShopFacade>(
      () => _i391.ShopFacade(
        gh<_i968.DailyShopService>(),
        gh<_i397.BuyShopItemUseCase>(),
        gh<_i711.RerollShopItemsUseCase>(),
      ),
    );
    gh.factory<_i752.CreateGoalUsecase>(
      () => _i752.CreateGoalUsecase(
        gh<_i818.GoalRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i394.AnalyticsService>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
        gh<_i484.GoalPeriodValidationService>(),
      ),
    );
    gh.factory<_i680.ShopBloc>(
      () => _i680.ShopBloc(
        gh<_i391.ShopFacade>(),
        gh<_i337.SnackBarService>(),
        gh<_i394.DayChangeService>(),
      ),
    );
    gh.factory<_i254.AddGoalPeriodUsecase>(
      () => _i254.AddGoalPeriodUsecase(
        gh<_i818.GoalRepository>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i459.TaskGoalConnectorRepository>(),
        gh<_i196.GoalHabitConnectorRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i868.ReconcileRetrospectionNotificationsUseCase>(),
      ),
    );
    gh.factory<_i1042.ReconcileHabitNotificationsUseCase>(
      () => _i1042.ReconcileHabitNotificationsUseCase(
        gh<_i630.HabitCompletionChecker>(),
        gh<_i875.NotificationRepository>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i56.ArenaFacade>(
      () => _i56.ArenaFacade(
        gh<_i756.MatchmakeArenaOpponentUseCase>(),
        gh<_i1060.GetArenaChargesUseCase>(),
        gh<_i375.GetArenaFightHistoryUseCase>(),
        gh<_i924.RecordArenaFightUseCase>(),
        gh<_i20.StartPvpBattleUseCase>(),
        gh<_i134.BuyArenaEntryUseCase>(),
      ),
    );
    gh.factory<_i349.CompleteAdventureQuestUseCase>(
      () => _i349.CompleteAdventureQuestUseCase(
        gh<_i706.DailyQuestService>(),
        gh<_i271.UserRepository>(),
        gh<_i1069.ItemGenerationService>(),
        gh<_i274.ItemInstanceRepository>(),
        gh<_i547.InventoryRepository>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
        gh<_i313.UserEventQueuer>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.factory<_i692.PvpBattleFacade>(
      () => _i692.PvpBattleFacade(
        gh<_i20.StartPvpBattleUseCase>(),
        gh<_i941.RunPvpFightUseCase>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
        gh<_i924.RecordArenaFightUseCase>(),
        gh<_i1058.GrantArenaVictoryRewardUseCase>(),
        gh<_i248.AchievementCheckService>(),
      ),
    );
    gh.factory<_i804.GetPremadeGoalsUseCase>(
      () => _i804.GetPremadeGoalsUseCase(gh<_i504.PremadeGoalRepository>()),
    );
    gh.singleton<_i560.ProjectBloc>(
      () => _i560.ProjectBloc(
        projectFacade: gh<_i290.ProjectFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i147.TaskFacade>(
      () => _i147.TaskFacade(
        gh<_i897.CreateTaskUsecase>(),
        gh<_i802.UpdateTaskUsecase>(),
        gh<_i968.DeleteTaskUsecase>(),
        gh<_i779.GetAllTasksUsecase>(),
        gh<_i920.TriggerTaskCompletionUsecase>(),
        gh<_i5.GetTasksInTimePeriodUsecase>(),
        gh<_i654.GetTasksForJournalSuggestionUsecase>(),
        gh<_i809.ChangeTaskDeadlineUsecase>(),
        gh<_i1035.ChangeParentTaskUsecase>(),
        gh<_i750.UndoTaskDeletionUsecase>(),
      ),
    );
    gh.factory<_i778.ScheduleHabitReminderUseCase>(
      () => _i778.ScheduleHabitReminderUseCase(
        gh<_i875.NotificationRepository>(),
        gh<_i630.HabitCompletionChecker>(),
        gh<_i746.SettingsService>(),
      ),
    );
    gh.factory<_i264.CancelHabitReminderUseCase>(
      () => _i264.CancelHabitReminderUseCase(
        gh<_i875.NotificationRepository>(),
        gh<_i630.HabitCompletionChecker>(),
      ),
    );
    gh.factory<_i946.AutoSubGoalCreatorService>(
      () => _i946.AutoSubGoalCreatorService(
        gh<_i818.GoalRepository>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i484.GoalPeriodValidationService>(),
        gh<_i667.UnitOfWork>(),
      ),
    );
    gh.factory<_i696.UpdateHabitUseCase>(
      () => _i696.UpdateHabitUseCase(
        gh<_i443.HabitRepository>(),
        gh<_i1034.HabitUnitRepository>(),
        gh<_i880.HabitIntervalRepository>(),
        gh<_i669.HabitCompletionLogRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i1042.ReconcileHabitNotificationsUseCase>(),
      ),
    );
    gh.factory<_i462.GetGoalByIdUsecase>(
      () => _i462.GetGoalByIdUsecase(gh<_i818.GoalRepository>()),
    );
    gh.factory<_i698.GetAchievementUnlockPercentagesUseCase>(
      () => _i698.GetAchievementUnlockPercentagesUseCase(
        gh<_i385.AchievementDefinitionRepository>(),
      ),
    );
    gh.factory<_i29.GetAllAchievementDefinitionsUseCase>(
      () => _i29.GetAllAchievementDefinitionsUseCase(
        gh<_i385.AchievementDefinitionRepository>(),
      ),
    );
    gh.factory<_i560.CreatePeriodSubGoalUsecase>(
      () => _i560.CreatePeriodSubGoalUsecase(
        gh<_i818.GoalRepository>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i868.ReconcileRetrospectionNotificationsUseCase>(),
      ),
    );
    gh.factory<_i526.DeleteGoalUsecase>(
      () => _i526.DeleteGoalUsecase(
        gh<_i818.GoalRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i394.AnalyticsService>(),
        gh<_i302.InfocardRepository>(),
        gh<_i196.GoalHabitConnectorRepository>(),
        gh<_i459.TaskGoalConnectorRepository>(),
        gh<_i102.TaskRepository>(),
        gh<_i993.JournalEntryRepository>(),
        gh<_i868.ReconcileRetrospectionNotificationsUseCase>(),
        gh<_i504.PremadeGoalRepository>(),
        gh<_i1012.UserEventRepository>(),
      ),
    );
    gh.factory<_i740.CompleteHabitUseCase>(
      () => _i740.CompleteHabitUseCase(
        gh<_i669.HabitCompletionLogRepository>(),
        gh<_i993.JournalEntryRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i394.AnalyticsService>(),
        gh<_i313.UserEventQueuer>(),
        gh<_i264.CancelHabitReminderUseCase>(),
        gh<_i1042.ReconcileHabitNotificationsUseCase>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
      ),
    );
    gh.factory<_i126.RescheduleAllRetrospectionRemindersUseCase>(
      () => _i126.RescheduleAllRetrospectionRemindersUseCase(
        gh<_i868.ReconcileRetrospectionNotificationsUseCase>(),
      ),
    );
    gh.factory<_i374.DeleteHabitUseCase>(
      () => _i374.DeleteHabitUseCase(
        habitRepository: gh<_i443.HabitRepository>(),
        habitIntervalRepository: gh<_i880.HabitIntervalRepository>(),
        habitCompletionLogRepository: gh<_i669.HabitCompletionLogRepository>(),
        userEventRepository: gh<_i1012.UserEventRepository>(),
        premadeHabitRepository: gh<_i678.PremadeHabitRepository>(),
        habitUnitRepository: gh<_i1034.HabitUnitRepository>(),
        goalHabitConnectorRepository: gh<_i196.GoalHabitConnectorRepository>(),
        soldierRepository: gh<_i795.SoldierRepository>(),
        unitOfWork: gh<_i667.UnitOfWork>(),
        analyticsService: gh<_i394.AnalyticsService>(),
        reconcileHabitNotificationsUseCase:
            gh<_i1042.ReconcileHabitNotificationsUseCase>(),
      ),
    );
    gh.factory<_i822.AchievementFacade>(
      () => _i822.AchievementFacade(
        gh<_i29.GetAllAchievementDefinitionsUseCase>(),
        gh<_i698.GetAchievementUnlockPercentagesUseCase>(),
      ),
    );
    gh.factory<_i443.CreateGoalWithMilestonesUsecase>(
      () => _i443.CreateGoalWithMilestonesUsecase(
        gh<_i818.GoalRepository>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i394.AnalyticsService>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
        gh<_i868.ReconcileRetrospectionNotificationsUseCase>(),
      ),
    );
    gh.factory<_i482.PvpBattleBloc>(
      () => _i482.PvpBattleBloc(gh<_i692.PvpBattleFacade>()),
    );
    gh.factory<_i420.AddTaskToGoalUsecase>(
      () => _i420.AddTaskToGoalUsecase(
        gh<_i459.TaskGoalConnectorRepository>(),
        gh<_i818.GoalRepository>(),
        gh<_i102.TaskRepository>(),
        gh<_i484.GoalPeriodValidationService>(),
        gh<_i946.AutoSubGoalCreatorService>(),
      ),
    );
    gh.factory<_i486.InventoryBloc>(
      () => _i486.InventoryBloc(
        gh<_i1.InventoryFacade>(),
        gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i286.EquipmentBloc>(
      () => _i286.EquipmentBloc(
        gh<_i1.InventoryFacade>(),
        gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i1028.ArenaBloc>(
      () => _i1028.ArenaBloc(
        gh<_i56.ArenaFacade>(),
        gh<_i94.ArenaOpponentHolder>(),
        gh<_i337.SnackBarService>(),
      ),
    );
    gh.singleton<_i630.AchievementBloc>(
      () => _i630.AchievementBloc(
        achievementFacade: gh<_i822.AchievementFacade>(),
        achievementCheckService: gh<_i248.AchievementCheckService>(),
        getRealLifeStatsUseCase: gh<_i653.GetRealLifeStatsUseCase>(),
        getAllHabitsUseCase: gh<_i280.GetAllHabitsUseCase>(),
        getAllGoalsUseCase: gh<_i242.GetAllGoalsUsecase>(),
        getAllJournalEntriesUseCase: gh<_i362.GetAllJournalEntriesUsecase>(),
        getAllSoldiersUseCase: gh<_i7.GetAllSoldiersUseCase>(),
        getEquippedLoadoutUseCase: gh<_i479.GetEquippedLoadoutUseCase>(),
        getAllTasksUseCase: gh<_i779.GetAllTasksUsecase>(),
        getAllProjectsUseCase: gh<_i445.GetAllProjectsUsecase>(),
        getAllDungeonFightsUseCase: gh<_i511.GetAllDungeonFightsUseCase>(),
        getAllArenaFightsUseCase: gh<_i91.GetAllArenaFightsUseCase>(),
        getAllAdventureQuestsUseCase: gh<_i112.GetAllAdventureQuestsUseCase>(),
      ),
    );
    gh.factory<_i659.StartBattleUseCase>(
      () => _i659.StartBattleUseCase(
        gh<_i245.BattleSetupService>(),
        gh<_i550.BattleLoadingService>(),
        gh<_i201.PremadeDungeonEncounterRepository>(),
        gh<_i24.PremadeDungeonMonsterRepository>(),
        gh<_i699.PremadeMonsterRepository>(),
        gh<_i323.PremadeDungeonRepository>(),
        gh<_i840.BattleRealLifeStatsService>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.factory<_i412.StartAdventureBattleUseCase>(
      () => _i412.StartAdventureBattleUseCase(
        gh<_i515.AdventureQuestRepository>(),
        gh<_i245.BattleSetupService>(),
        gh<_i550.BattleLoadingService>(),
        gh<_i317.AdventureQuestMonsterRepository>(),
        gh<_i699.PremadeMonsterRepository>(),
        gh<_i840.BattleRealLifeStatsService>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.factory<_i1016.BattleFacade>(
      () => _i1016.BattleFacade(
        gh<_i659.StartBattleUseCase>(),
        gh<_i317.ApplyBattleRewardsUseCase>(),
        gh<_i412.StartAdventureBattleUseCase>(),
        gh<_i349.CompleteAdventureQuestUseCase>(),
        gh<_i517.StartBossPhaseUseCase>(),
        gh<_i248.AchievementCheckService>(),
      ),
    );
    gh.factory<_i904.AllJournalEntriesBloc>(
      () => _i904.AllJournalEntriesBloc(
        facade: gh<_i635.JournalEntryFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.singleton<_i594.ChecklistBloc>(
      () => _i594.ChecklistBloc(checklistFacade: gh<_i346.ChecklistFacade>()),
    );
    gh.factory<_i886.CreateNextSubGoalUseCase>(
      () => _i886.CreateNextSubGoalUseCase(
        gh<_i818.GoalRepository>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i1030.PremadeTaskCreatorService>(),
        gh<_i667.UnitOfWork>(),
        gh<_i294.EarlySubGoalUnlockService>(),
        gh<_i868.ReconcileRetrospectionNotificationsUseCase>(),
        gh<_i394.AnalyticsService>(),
      ),
    );
    gh.factory<_i358.PremadeHabitListBloc>(
      () => _i358.PremadeHabitListBloc(
        getPremadeHabits: gh<_i870.GetPremadeHabitsUseCase>(),
        getAllHabits: gh<_i280.GetAllHabitsUseCase>(),
        getAllGoals: gh<_i242.GetAllGoalsUsecase>(),
        getPremadeGoalHabitConnectors:
            gh<_i743.GetPremadeGoalHabitConnectorsUseCase>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i634.CreateHabitUseCase>(
      () => _i634.CreateHabitUseCase(
        gh<_i443.HabitRepository>(),
        gh<_i1034.HabitUnitRepository>(),
        gh<_i880.HabitIntervalRepository>(),
        gh<_i1012.UserEventRepository>(),
        gh<_i678.PremadeHabitRepository>(),
        gh<_i795.SoldierRepository>(),
        gh<_i196.GoalHabitConnectorRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i394.AnalyticsService>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
        gh<_i1042.ReconcileHabitNotificationsUseCase>(),
        gh<_i194.CheckHabitSlotLimitUseCase>(),
      ),
    );
    gh.factory<_i222.HandleGoalPostCompletionUseCase>(
      () => _i222.HandleGoalPostCompletionUseCase(
        gh<_i818.GoalRepository>(),
        gh<_i504.PremadeGoalRepository>(),
        gh<_i294.EarlySubGoalUnlockService>(),
        gh<_i886.CreateNextSubGoalUseCase>(),
      ),
    );
    gh.factory<_i483.ClonePremadeGoalUseCase>(
      () => _i483.ClonePremadeGoalUseCase(
        gh<_i818.GoalRepository>(),
        gh<_i504.PremadeGoalRepository>(),
        gh<_i160.TimePeriodRepository>(),
        gh<_i667.UnitOfWork>(),
        gh<_i394.AnalyticsService>(),
        gh<_i1030.PremadeTaskCreatorService>(),
        gh<_i238.CompleteChecklistItemUseCase>(),
        gh<_i886.CreateNextSubGoalUseCase>(),
        gh<_i868.ReconcileRetrospectionNotificationsUseCase>(),
        gh<_i1012.UserEventRepository>(),
      ),
    );
    gh.factory<_i432.HabitFacade>(
      () => _i432.HabitFacade(
        gh<_i740.CompleteHabitUseCase>(),
        gh<_i634.CreateHabitUseCase>(),
        gh<_i111.CreateHabitUnitUseCase>(),
        gh<_i280.GetAllHabitsUseCase>(),
        gh<_i1030.GetAllHabitUnitsUsecase>(),
        gh<_i374.DeleteHabitUseCase>(),
        gh<_i16.DeleteHabitUnitUseCase>(),
        gh<_i857.DeleteHabitCompletionLogUseCase>(),
        gh<_i90.UndoHabitCompletionLogDeletionUseCase>(),
        gh<_i5.UndoHabitUnitDeletionUseCase>(),
        gh<_i559.UpdateHabitCompletionLogUseCase>(),
        gh<_i244.UpdateHabitUnitUseCase>(),
        gh<_i696.UpdateHabitUseCase>(),
        gh<_i952.ResetHabitUseCase>(),
        gh<_i976.GetHabitsForDay>(),
        gh<_i942.GetCurrentStreakUseCase>(),
        gh<_i989.GetHabitPeriodStatisticsUseCase>(),
        gh<_i1003.GetHabitStatisticsForJournalSuggestionUsecase>(),
        gh<_i896.GetTotalHabitCompletionsUseCase>(),
        gh<_i653.GetRealLifeStatsUseCase>(),
        gh<_i1051.PublishHabitUseCase>(),
        gh<_i653.GetCustomPremadeHabitsUseCase>(),
        gh<_i870.GetPremadeHabitsUseCase>(),
        gh<_i308.GetProjectionsByPremadeHabitIdUseCase>(),
        gh<_i270.PrepareCachedPremadeHabitUseCase>(),
        gh<_i761.UpdatePublishedHabitUseCase>(),
        gh<_i329.ArchivePublishedHabitUseCase>(),
        gh<_i112.UnlinkPremadeHabitUseCase>(),
        gh<_i20.UpdateHabitBannerUseCase>(),
        gh<_i194.CheckHabitSlotLimitUseCase>(),
        gh<_i728.GetHabitAllTimeMaxUseCase>(),
      ),
    );
    gh.factory<_i168.ActivateGoalLinkedHabitUsecase>(
      () => _i168.ActivateGoalLinkedHabitUsecase(
        gh<_i443.HabitRepository>(),
        gh<_i678.PremadeHabitRepository>(),
        gh<_i634.CreateHabitUseCase>(),
        gh<_i196.GoalHabitConnectorRepository>(),
      ),
    );
    gh.factory<_i868.HabitCompletionLogCubit>(
      () => _i868.HabitCompletionLogCubit(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        userRepository: gh<_i271.UserRepository>(),
      ),
    );
    gh.factory<_i668.CustomPremadeHabitListBloc>(
      () => _i668.CustomPremadeHabitListBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i332.HabitIntervalListBloc>(
      () => _i332.HabitIntervalListBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i683.HabitLogListBloc>(
      () => _i683.HabitLogListBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i661.HabitModificationBloc>(
      () => _i661.HabitModificationBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i1006.HabitLogCardCubit>(
      () => _i1006.HabitLogCardCubit(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i764.HabitUnitsBloc>(
      () => _i764.HabitUnitsBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.singleton<_i352.CustomHabitUnitBloc>(
      () => _i352.CustomHabitUnitBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.singleton<_i277.HabitBloc>(
      () => _i277.HabitBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i562.CreateJournalEntryBloc>(
      () => _i562.CreateJournalEntryBloc(
        facade: gh<_i635.JournalEntryFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        taskFacade: gh<_i147.TaskFacade>(),
        habitFacade: gh<_i432.HabitFacade>(),
      ),
    );
    gh.singleton<_i273.SettingsBloc>(
      () => _i273.SettingsBloc(
        settingsFacade: gh<_i769.SettingsFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        scheduleHabitReminderUseCase: gh<_i778.ScheduleHabitReminderUseCase>(),
        notificationRepository: gh<_i394.NotificationRepository>(),
        remoteConfigRepository: gh<_i394.RemoteConfigRepository>(),
        updateCurrentUserUsecase: gh<_i573.UpdateCurrentUserUsecase>(),
        userEventRepository: gh<_i1012.UserEventRepository>(),
        reconcileHabitNotificationsUseCase:
            gh<_i1042.ReconcileHabitNotificationsUseCase>(),
        rescheduleAllRetrospectionRemindersUseCase:
            gh<_i126.RescheduleAllRetrospectionRemindersUseCase>(),
      ),
    );
    gh.singleton<_i456.HabitTimelineBloc>(
      () => _i456.HabitTimelineBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        timelineService: gh<_i844.TimelineService>(),
      ),
    );
    gh.factory<_i954.LogHabitTimerCompletionUseCase>(
      () => _i954.LogHabitTimerCompletionUseCase(
        gh<_i499.HabitTimerService>(),
        gh<_i740.CompleteHabitUseCase>(),
        gh<_i1034.HabitUnitRepository>(),
      ),
    );
    gh.factory<_i966.BattleBloc>(
      () => _i966.BattleBloc(
        battleFacade: gh<_i1016.BattleFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        soldierAI: gh<_i17.SoldierAIStrategy>(),
      ),
    );
    gh.factory<_i104.AutoUnlockSubGoalsUsecase>(
      () => _i104.AutoUnlockSubGoalsUsecase(
        gh<_i818.GoalRepository>(),
        gh<_i504.PremadeGoalRepository>(),
        gh<_i886.CreateNextSubGoalUseCase>(),
        gh<_i294.EarlySubGoalUnlockService>(),
      ),
    );
    gh.factory<_i86.TriggerGoalCompletionUsecase>(
      () => _i86.TriggerGoalCompletionUsecase(
        gh<_i818.GoalRepository>(),
        gh<_i271.UserRepository>(),
        gh<_i313.UserEventQueuer>(),
        gh<_i394.AnalyticsService>(),
        gh<_i222.HandleGoalPostCompletionUseCase>(),
        gh<_i868.ReconcileRetrospectionNotificationsUseCase>(),
      ),
    );
    gh.factory<_i784.AdventureBoardFacade>(
      () => _i784.AdventureBoardFacade(
        gh<_i706.DailyQuestService>(),
        gh<_i412.StartAdventureBattleUseCase>(),
        gh<_i349.CompleteAdventureQuestUseCase>(),
        gh<_i275.RetryAdventureQuestUseCase>(),
      ),
    );
    gh.factory<_i180.UnlockSubGoalEarlyUseCase>(
      () => _i180.UnlockSubGoalEarlyUseCase(
        gh<_i271.UserRepository>(),
        gh<_i313.UserEventQueuer>(),
        gh<_i886.CreateNextSubGoalUseCase>(),
      ),
    );
    gh.factory<_i18.GoalFacade>(
      () => _i18.GoalFacade(
        gh<_i752.CreateGoalUsecase>(),
        gh<_i299.UpdateGoalUsecase>(),
        gh<_i526.DeleteGoalUsecase>(),
        gh<_i242.GetAllGoalsUsecase>(),
        gh<_i86.TriggerGoalCompletionUsecase>(),
        gh<_i420.AddTaskToGoalUsecase>(),
        gh<_i192.RemoveTaskFromGoalUsecase>(),
        gh<_i804.GetPremadeGoalsUseCase>(),
        gh<_i483.ClonePremadeGoalUseCase>(),
        gh<_i168.ActivateGoalLinkedHabitUsecase>(),
        gh<_i104.AutoUnlockSubGoalsUsecase>(),
        gh<_i21.CompleteInfocardUsecase>(),
        gh<_i96.CheckLeafGoalAutoCompletionUsecase>(),
        gh<_i443.CreateGoalWithMilestonesUsecase>(),
        gh<_i254.AddGoalPeriodUsecase>(),
        gh<_i560.CreatePeriodSubGoalUsecase>(),
        gh<_i102.UpdateGoalSettingsUsecase>(),
        gh<_i462.GetGoalByIdUsecase>(),
        gh<_i180.UnlockSubGoalEarlyUseCase>(),
      ),
    );
    gh.factory<_i975.HabitPublishBloc>(
      () => _i975.HabitPublishBloc(habitFacade: gh<_i432.HabitFacade>()),
    );
    gh.factory<_i658.HabitPerformanceBloc>(
      () => _i658.HabitPerformanceBloc(habitFacade: gh<_i432.HabitFacade>()),
    );
    gh.singleton<_i388.GoalBloc>(
      () => _i388.GoalBloc(
        goalFacade: gh<_i18.GoalFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        dayChangeService: gh<_i394.DayChangeService>(),
      ),
    );
    gh.factory<_i384.PremadeHabitDetailBloc>(
      () => _i384.PremadeHabitDetailBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        inMemoryCustomHabitRepository:
            gh<_i311.InMemoryCustomHabitRepository>(),
        userRepository: gh<_i271.UserRepository>(),
        premadeHabitRepository: gh<_i678.PremadeHabitRepository>(),
      ),
    );
    gh.factoryParam<_i963.JournalEntryDetailBloc, String, dynamic>(
      (entryId, _) => _i963.JournalEntryDetailBloc(
        journalFacade: gh<_i635.JournalEntryFacade>(),
        goalFacade: gh<_i18.GoalFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        entryId: entryId,
      ),
    );
    gh.factory<_i616.AdventureBoardBloc>(
      () => _i616.AdventureBoardBloc(
        gh<_i784.AdventureBoardFacade>(),
        gh<_i443.HabitRepository>(),
        gh<_i337.SnackBarService>(),
        gh<_i394.DayChangeService>(),
      ),
    );
    gh.factory<_i383.ProfileBloc>(
      () => _i383.ProfileBloc(
        profileFacade: gh<_i641.ProfileFacade>(),
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        userEventRepository: gh<_i1012.UserEventRepository>(),
      ),
    );
    gh.factory<_i73.HabitCompletionHistoryBloc>(
      () => _i73.HabitCompletionHistoryBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        timelineService: gh<_i844.TimelineService>(),
        intervalNavigatorService: gh<_i807.IntervalNavigatorService>(),
      ),
    );
    gh.factory<_i670.SoldierDetailBloc>(
      () => _i670.SoldierDetailBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        soldierFacade: gh<_i49.SoldierFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        projectionService: gh<_i679.StatAllocationProjectionService>(),
      ),
    );
    gh.factory<_i698.HabitDetailBloc>(
      () => _i698.HabitDetailBloc(
        habitFacade: gh<_i432.HabitFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
        timelineService: gh<_i844.TimelineService>(),
        intervalNavigatorService: gh<_i807.IntervalNavigatorService>(),
      ),
    );
    gh.singleton<_i551.HabitTimerBloc>(
      () => _i551.HabitTimerBloc(
        service: gh<_i499.HabitTimerService>(),
        logHabitTimerCompletionUseCase:
            gh<_i954.LogHabitTimerCompletionUseCase>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.singleton<_i642.TasksBloc>(
      () => _i642.TasksBloc(
        taskFacade: gh<_i147.TaskFacade>(),
        goalFacade: gh<_i18.GoalFacade>(),
        journalEntryFacade: gh<_i635.JournalEntryFacade>(),
        snackBarService: gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i822.PremadeGoalDetailBloc>(
      () => _i822.PremadeGoalDetailBloc(
        gh<_i18.GoalFacade>(),
        gh<_i337.SnackBarService>(),
      ),
    );
    gh.factory<_i308.PremadeGoalListBloc>(
      () => _i308.PremadeGoalListBloc(
        gh<_i18.GoalFacade>(),
        gh<_i337.SnackBarService>(),
      ),
    );
    return this;
  }
}

class _$AchievementCheckerModule extends _i732.AchievementCheckerModule {}
