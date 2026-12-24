//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:chatpanel/src/date_serializer.dart';
import 'package:chatpanel/src/model/date.dart';

import 'package:chatpanel/src/model/a2_a_result.dart';
import 'package:chatpanel/src/model/a2_a_send_request.dart';
import 'package:chatpanel/src/model/a2a_agents200_response.dart';
import 'package:chatpanel/src/model/a2a_card200_response.dart';
import 'package:chatpanel/src/model/a2a_card_request.dart';
import 'package:chatpanel/src/model/a2a_task_request.dart';
import 'package:chatpanel/src/model/agent_browser_status.dart';
import 'package:chatpanel/src/model/agent_card.dart';
import 'package:chatpanel/src/model/agent_card_capabilities.dart';
import 'package:chatpanel/src/model/agent_card_provider.dart';
import 'package:chatpanel/src/model/agent_card_supported_interfaces_inner.dart';
import 'package:chatpanel/src/model/agent_def.dart';
import 'package:chatpanel/src/model/agent_export_plan.dart';
import 'package:chatpanel/src/model/agent_export_request.dart';
import 'package:chatpanel/src/model/agent_fidelity.dart';
import 'package:chatpanel/src/model/agent_fidelity_dropped_inner.dart';
import 'package:chatpanel/src/model/agents_export_def200_response.dart';
import 'package:chatpanel/src/model/agents_get_def200_response.dart';
import 'package:chatpanel/src/model/agents_list_defs200_response.dart';
import 'package:chatpanel/src/model/agents_rate_request.dart';
import 'package:chatpanel/src/model/agents_scorecards200_response.dart';
import 'package:chatpanel/src/model/audio_speech_request.dart';
import 'package:chatpanel/src/model/audit.dart';
import 'package:chatpanel/src/model/browser_announce.dart';
import 'package:chatpanel/src/model/browser_call.dart';
import 'package:chatpanel/src/model/browser_call_result.dart';
import 'package:chatpanel/src/model/browser_call_result_result.dart';
import 'package:chatpanel/src/model/browser_call_result_result_one_of.dart';
import 'package:chatpanel/src/model/browser_info.dart';
import 'package:chatpanel/src/model/browser_result.dart';
import 'package:chatpanel/src/model/browser_result_result.dart';
import 'package:chatpanel/src/model/browser_result_result_one_of.dart';
import 'package:chatpanel/src/model/browser_status.dart';
import 'package:chatpanel/src/model/browser_stream_event.dart';
import 'package:chatpanel/src/model/capabilities_delete_kept_audio200_response.dart';
import 'package:chatpanel/src/model/capabilities_document.dart';
import 'package:chatpanel/src/model/capabilities_document_server.dart';
import 'package:chatpanel/src/model/capabilities_forget_kept_audio_request.dart';
import 'package:chatpanel/src/model/capability.dart';
import 'package:chatpanel/src/model/capability_stats.dart';
import 'package:chatpanel/src/model/chat_completion.dart';
import 'package:chatpanel/src/model/chat_completion_choices_inner.dart';
import 'package:chatpanel/src/model/chat_completion_chunk.dart';
import 'package:chatpanel/src/model/chat_completion_chunk_choices_inner.dart';
import 'package:chatpanel/src/model/chat_completion_request.dart';
import 'package:chatpanel/src/model/chat_content_part.dart';
import 'package:chatpanel/src/model/chat_message.dart';
import 'package:chatpanel/src/model/chat_message_content.dart';
import 'package:chatpanel/src/model/cloud_event.dart';
import 'package:chatpanel/src/model/cloud_profile_list.dart';
import 'package:chatpanel/src/model/cloud_profile_list_profiles_inner.dart';
import 'package:chatpanel/src/model/context.dart';
import 'package:chatpanel/src/model/context_access.dart';
import 'package:chatpanel/src/model/context_chunk.dart';
import 'package:chatpanel/src/model/context_chunk_source.dart';
import 'package:chatpanel/src/model/context_counts.dart';
import 'package:chatpanel/src/model/context_edit.dart';
import 'package:chatpanel/src/model/context_provider_edit.dart';
import 'package:chatpanel/src/model/context_provider_list.dart';
import 'package:chatpanel/src/model/context_provider_list_providers_inner.dart';
import 'package:chatpanel/src/model/context_ref.dart';
import 'package:chatpanel/src/model/context_request.dart';
import 'package:chatpanel/src/model/context_response.dart';
import 'package:chatpanel/src/model/context_response_providers_value.dart';
import 'package:chatpanel/src/model/context_test_provider200_response.dart';
import 'package:chatpanel/src/model/context_turn.dart';
import 'package:chatpanel/src/model/context_turn_bases_inner.dart';
import 'package:chatpanel/src/model/context_turn_closed.dart';
import 'package:chatpanel/src/model/context_turn_closed_bases_inner.dart';
import 'package:chatpanel/src/model/context_turn_folders_inner.dart';
import 'package:chatpanel/src/model/context_turn_tools.dart';
import 'package:chatpanel/src/model/context_upload_to_bucket200_response.dart';
import 'package:chatpanel/src/model/context_upload_to_bucket_request.dart';
import 'package:chatpanel/src/model/contexts_get200_response.dart';
import 'package:chatpanel/src/model/contexts_get200_response_items_inner.dart';
import 'package:chatpanel/src/model/contexts_items_request.dart';
import 'package:chatpanel/src/model/contexts_list200_response.dart';
import 'package:chatpanel/src/model/contexts_remove200_response.dart';
import 'package:chatpanel/src/model/contexts_resources_request.dart';
import 'package:chatpanel/src/model/contexts_resources_request_add_inner.dart';
import 'package:chatpanel/src/model/contexts_scope200_response.dart';
import 'package:chatpanel/src/model/contexts_suggest200_response.dart';
import 'package:chatpanel/src/model/contexts_suggest200_response_suggestions_inner.dart';
import 'package:chatpanel/src/model/contexts_suggest_request.dart';
import 'package:chatpanel/src/model/contexts_turn200_response.dart';
import 'package:chatpanel/src/model/decide_answer.dart';
import 'package:chatpanel/src/model/decide_answer_option.dart';
import 'package:chatpanel/src/model/decide_option.dart';
import 'package:chatpanel/src/model/decide_question.dart';
import 'package:chatpanel/src/model/decide_question_options_inner.dart';
import 'package:chatpanel/src/model/decide_request.dart';
import 'package:chatpanel/src/model/decide_response.dart';
import 'package:chatpanel/src/model/destination.dart';
import 'package:chatpanel/src/model/destination_input.dart';
import 'package:chatpanel/src/model/destination_input_models.dart';
import 'package:chatpanel/src/model/destination_list.dart';
import 'package:chatpanel/src/model/destination_saved.dart';
import 'package:chatpanel/src/model/destinations_delete200_response.dart';
import 'package:chatpanel/src/model/destinations_get200_response.dart';
import 'package:chatpanel/src/model/detect_request.dart';
import 'package:chatpanel/src/model/detect_response.dart';
import 'package:chatpanel/src/model/detected_entity.dart';
import 'package:chatpanel/src/model/dictation_edit_decision.dart';
import 'package:chatpanel/src/model/dictation_edit_request.dart';
import 'package:chatpanel/src/model/dictation_edit_response.dart';
import 'package:chatpanel/src/model/dictation_edit_status.dart';
import 'package:chatpanel/src/model/embed_request.dart';
import 'package:chatpanel/src/model/embed_request_input.dart';
import 'package:chatpanel/src/model/embed_response.dart';
import 'package:chatpanel/src/model/embed_response_data_inner.dart';
import 'package:chatpanel/src/model/embed_response_usage.dart';
import 'package:chatpanel/src/model/engines_list200_response.dart';
import 'package:chatpanel/src/model/error_response.dart';
import 'package:chatpanel/src/model/error_response_error.dart';
import 'package:chatpanel/src/model/error_response_error_one_of.dart';
import 'package:chatpanel/src/model/events_cursor.dart';
import 'package:chatpanel/src/model/events_delete_dry_run.dart';
import 'package:chatpanel/src/model/events_delete_dry_run_error.dart';
import 'package:chatpanel/src/model/events_deleted.dart';
import 'package:chatpanel/src/model/events_page.dart';
import 'package:chatpanel/src/model/events_stats.dart';
import 'package:chatpanel/src/model/events_stats_stats.dart';
import 'package:chatpanel/src/model/events_stream_event.dart';
import 'package:chatpanel/src/model/extract_context_request.dart';
import 'package:chatpanel/src/model/extract_context_request_documents_inner.dart';
import 'package:chatpanel/src/model/extract_context_response.dart';
import 'package:chatpanel/src/model/extract_context_response_attachment.dart';
import 'package:chatpanel/src/model/extract_context_response_attachment_cites_inner.dart';
import 'package:chatpanel/src/model/extract_context_response_attachment_docs_inner.dart';
import 'package:chatpanel/src/model/extract_context_response_read_inner.dart';
import 'package:chatpanel/src/model/extract_context_response_skipped_inner.dart';
import 'package:chatpanel/src/model/extract_outline_entry.dart';
import 'package:chatpanel/src/model/extract_request.dart';
import 'package:chatpanel/src/model/extract_response.dart';
import 'package:chatpanel/src/model/facet_constraints.dart';
import 'package:chatpanel/src/model/facets_read.dart';
import 'package:chatpanel/src/model/fusion_list.dart';
import 'package:chatpanel/src/model/fusion_list_fusions_inner.dart';
import 'package:chatpanel/src/model/fusion_list_fusions_inner_members_inner.dart';
import 'package:chatpanel/src/model/fusion_list_fusions_inner_members_inner_one_of.dart';
import 'package:chatpanel/src/model/fusion_list_kinds_value.dart';
import 'package:chatpanel/src/model/gateway_pair_request.dart';
import 'package:chatpanel/src/model/gateway_settings.dart';
import 'package:chatpanel/src/model/health.dart';
import 'package:chatpanel/src/model/history_facets200_response.dart';
import 'package:chatpanel/src/model/history_get200_response.dart';
import 'package:chatpanel/src/model/history_index_sweep200_response.dart';
import 'package:chatpanel/src/model/history_index_sweep_request.dart';
import 'package:chatpanel/src/model/history_ingest200_response.dart';
import 'package:chatpanel/src/model/history_item.dart';
import 'package:chatpanel/src/model/history_links200_response.dart';
import 'package:chatpanel/src/model/history_links200_response_groups_inner.dart';
import 'package:chatpanel/src/model/history_page.dart';
import 'package:chatpanel/src/model/history_record.dart';
import 'package:chatpanel/src/model/history_related200_response.dart';
import 'package:chatpanel/src/model/history_status.dart';
import 'package:chatpanel/src/model/history_status_lossless.dart';
import 'package:chatpanel/src/model/history_stream_event.dart';
import 'package:chatpanel/src/model/ingest_request.dart';
import 'package:chatpanel/src/model/ingest_request_upserts_inner.dart';
import 'package:chatpanel/src/model/inline_object.dart';
import 'package:chatpanel/src/model/inline_object1.dart';
import 'package:chatpanel/src/model/inline_object2.dart';
import 'package:chatpanel/src/model/inline_object3.dart';
import 'package:chatpanel/src/model/inline_object4.dart';
import 'package:chatpanel/src/model/kb_access.dart';
import 'package:chatpanel/src/model/kb_access_agents.dart';
import 'package:chatpanel/src/model/kb_access_request.dart';
import 'package:chatpanel/src/model/kb_access_request_agents.dart';
import 'package:chatpanel/src/model/kb_access_response.dart';
import 'package:chatpanel/src/model/kb_add_file.dart';
import 'package:chatpanel/src/model/kb_add_request.dart';
import 'package:chatpanel/src/model/kb_add_response.dart';
import 'package:chatpanel/src/model/kb_add_response_added_inner.dart';
import 'package:chatpanel/src/model/kb_add_response_skipped_inner.dart';
import 'package:chatpanel/src/model/kb_add_response_unchanged_inner.dart';
import 'package:chatpanel/src/model/kb_add_running.dart';
import 'package:chatpanel/src/model/kb_card.dart';
import 'package:chatpanel/src/model/kb_card_health_inner.dart';
import 'package:chatpanel/src/model/kb_card_pill.dart';
import 'package:chatpanel/src/model/kb_card_strip_inner.dart';
import 'package:chatpanel/src/model/kb_card_team.dart';
import 'package:chatpanel/src/model/kb_card_team_freshness.dart';
import 'package:chatpanel/src/model/kb_card_types_inner.dart';
import 'package:chatpanel/src/model/kb_catalog.dart';
import 'package:chatpanel/src/model/kb_catalog_choice.dart';
import 'package:chatpanel/src/model/kb_catalog_field.dart';
import 'package:chatpanel/src/model/kb_catalog_field_values_inner.dart';
import 'package:chatpanel/src/model/kb_catalog_group.dart';
import 'package:chatpanel/src/model/kb_catalog_response.dart';
import 'package:chatpanel/src/model/kb_catalog_summary.dart';
import 'package:chatpanel/src/model/kb_cell_cite.dart';
import 'package:chatpanel/src/model/kb_changes.dart';
import 'package:chatpanel/src/model/kb_changes_answers.dart';
import 'package:chatpanel/src/model/kb_changes_answers_changed_inner.dart';
import 'package:chatpanel/src/model/kb_changes_documents_inner.dart';
import 'package:chatpanel/src/model/kb_changes_plan.dart';
import 'package:chatpanel/src/model/kb_changes_plan_ask_inner.dart';
import 'package:chatpanel/src/model/kb_changes_request.dart';
import 'package:chatpanel/src/model/kb_changes_request_since.dart';
import 'package:chatpanel/src/model/kb_changes_schema.dart';
import 'package:chatpanel/src/model/kb_changes_schema_changed_inner.dart';
import 'package:chatpanel/src/model/kb_create_request.dart';
import 'package:chatpanel/src/model/kb_document.dart';
import 'package:chatpanel/src/model/kb_document_pictures.dart';
import 'package:chatpanel/src/model/kb_document_seen_pages_inner.dart';
import 'package:chatpanel/src/model/kb_document_source.dart';
import 'package:chatpanel/src/model/kb_document_tables.dart';
import 'package:chatpanel/src/model/kb_documents.dart';
import 'package:chatpanel/src/model/kb_embed_response.dart';
import 'package:chatpanel/src/model/kb_extract_case.dart';
import 'package:chatpanel/src/model/kb_extract_cite.dart';
import 'package:chatpanel/src/model/kb_extract_field.dart';
import 'package:chatpanel/src/model/kb_extract_frame.dart';
import 'package:chatpanel/src/model/kb_extract_frame_field.dart';
import 'package:chatpanel/src/model/kb_extract_request.dart';
import 'package:chatpanel/src/model/kb_extract_request_cases_inner.dart';
import 'package:chatpanel/src/model/kb_extract_request_steps.dart';
import 'package:chatpanel/src/model/kb_extract_response.dart';
import 'package:chatpanel/src/model/kb_extract_result.dart';
import 'package:chatpanel/src/model/kb_extract_result_cases_inner.dart';
import 'package:chatpanel/src/model/kb_extract_result_trace.dart';
import 'package:chatpanel/src/model/kb_extract_value.dart';
import 'package:chatpanel/src/model/kb_extract_value_via.dart';
import 'package:chatpanel/src/model/kb_filters.dart';
import 'package:chatpanel/src/model/kb_graph_request.dart';
import 'package:chatpanel/src/model/kb_graph_response.dart';
import 'package:chatpanel/src/model/kb_graph_response_neighbours_inner.dart';
import 'package:chatpanel/src/model/kb_graph_response_next_inner.dart';
import 'package:chatpanel/src/model/kb_graph_response_node.dart';
import 'package:chatpanel/src/model/kb_graph_response_passages_inner.dart';
import 'package:chatpanel/src/model/kb_graph_response_path_inner.dart';
import 'package:chatpanel/src/model/kb_guide.dart';
import 'package:chatpanel/src/model/kb_guide_mark.dart';
import 'package:chatpanel/src/model/kb_instructions.dart';
import 'package:chatpanel/src/model/kb_instructions_request.dart';
import 'package:chatpanel/src/model/kb_instructions_response.dart';
import 'package:chatpanel/src/model/kb_items.dart';
import 'package:chatpanel/src/model/kb_items_items_inner.dart';
import 'package:chatpanel/src/model/kb_known_value.dart';
import 'package:chatpanel/src/model/kb_list.dart';
import 'package:chatpanel/src/model/kb_list_kbs_inner.dart';
import 'package:chatpanel/src/model/kb_list_remote_inner.dart';
import 'package:chatpanel/src/model/kb_mark.dart';
import 'package:chatpanel/src/model/kb_marks_request.dart';
import 'package:chatpanel/src/model/kb_marks_response.dart';
import 'package:chatpanel/src/model/kb_need.dart';
import 'package:chatpanel/src/model/kb_note.dart';
import 'package:chatpanel/src/model/kb_note_request.dart';
import 'package:chatpanel/src/model/kb_note_response.dart';
import 'package:chatpanel/src/model/kb_note_status_request.dart';
import 'package:chatpanel/src/model/kb_notes.dart';
import 'package:chatpanel/src/model/kb_ok_response.dart';
import 'package:chatpanel/src/model/kb_outline.dart';
import 'package:chatpanel/src/model/kb_outline_outline_inner.dart';
import 'package:chatpanel/src/model/kb_page.dart';
import 'package:chatpanel/src/model/kb_page_strip.dart';
import 'package:chatpanel/src/model/kb_page_strip_pages_inner.dart';
import 'package:chatpanel/src/model/kb_page_strip_pages_inner_forms.dart';
import 'package:chatpanel/src/model/kb_passage.dart';
import 'package:chatpanel/src/model/kb_pictures_request.dart';
import 'package:chatpanel/src/model/kb_pictures_response.dart';
import 'package:chatpanel/src/model/kb_policy.dart';
import 'package:chatpanel/src/model/kb_policy_response.dart';
import 'package:chatpanel/src/model/kb_prefer_group.dart';
import 'package:chatpanel/src/model/kb_prefer_group_one_of.dart';
import 'package:chatpanel/src/model/kb_reach.dart';
import 'package:chatpanel/src/model/kb_reach_part.dart';
import 'package:chatpanel/src/model/kb_record_counts.dart';
import 'package:chatpanel/src/model/kb_research_request.dart';
import 'package:chatpanel/src/model/kb_research_response.dart';
import 'package:chatpanel/src/model/kb_research_response_ask.dart';
import 'package:chatpanel/src/model/kb_research_response_attachment.dart';
import 'package:chatpanel/src/model/kb_research_response_family.dart';
import 'package:chatpanel/src/model/kb_research_response_family_groups_inner.dart';
import 'package:chatpanel/src/model/kb_research_response_family_groups_inner_also_inner.dart';
import 'package:chatpanel/src/model/kb_research_response_frame.dart';
import 'package:chatpanel/src/model/kb_research_response_hits_inner.dart';
import 'package:chatpanel/src/model/kb_research_response_set_out.dart';
import 'package:chatpanel/src/model/kb_reveal_request.dart';
import 'package:chatpanel/src/model/kb_reveal_response.dart';
import 'package:chatpanel/src/model/kb_run.dart';
import 'package:chatpanel/src/model/kb_score.dart';
import 'package:chatpanel/src/model/kb_score_request.dart';
import 'package:chatpanel/src/model/kb_score_request_known_inner.dart';
import 'package:chatpanel/src/model/kb_score_rows_inner.dart';
import 'package:chatpanel/src/model/kb_search_request.dart';
import 'package:chatpanel/src/model/kb_search_response.dart';
import 'package:chatpanel/src/model/kb_search_response_lanes.dart';
import 'package:chatpanel/src/model/kb_sight.dart';
import 'package:chatpanel/src/model/kb_sight_response.dart';
import 'package:chatpanel/src/model/kb_standing.dart';
import 'package:chatpanel/src/model/kb_statement.dart';
import 'package:chatpanel/src/model/kb_statement_numbers.dart';
import 'package:chatpanel/src/model/kb_status.dart';
import 'package:chatpanel/src/model/kb_status_response.dart';
import 'package:chatpanel/src/model/kb_table.dart';
import 'package:chatpanel/src/model/kb_table_cell.dart';
import 'package:chatpanel/src/model/kb_table_note.dart';
import 'package:chatpanel/src/model/kb_unread.dart';
import 'package:chatpanel/src/model/kb_versions.dart';
import 'package:chatpanel/src/model/kb_versions_works_inner.dart';
import 'package:chatpanel/src/model/kb_versions_works_inner_versions_inner.dart';
import 'package:chatpanel/src/model/kb_whole_graph.dart';
import 'package:chatpanel/src/model/kb_whole_graph_communities_inner.dart';
import 'package:chatpanel/src/model/kb_whole_graph_edges_inner.dart';
import 'package:chatpanel/src/model/kb_whole_graph_items_inner.dart';
import 'package:chatpanel/src/model/kb_whole_graph_nodes_inner.dart';
import 'package:chatpanel/src/model/kb_whole_graph_total.dart';
import 'package:chatpanel/src/model/kb_word_count.dart';
import 'package:chatpanel/src/model/kb_word_count_forms_inner.dart';
import 'package:chatpanel/src/model/kept_audio.dart';
import 'package:chatpanel/src/model/kept_audio_removed.dart';
import 'package:chatpanel/src/model/kept_audio_sessions_inner.dart';
import 'package:chatpanel/src/model/knowledge_rename_request.dart';
import 'package:chatpanel/src/model/knowledge_sync200_response.dart';
import 'package:chatpanel/src/model/knowledge_sync_request.dart';
import 'package:chatpanel/src/model/link_answer_approval_request.dart';
import 'package:chatpanel/src/model/link_approval.dart';
import 'package:chatpanel/src/model/link_approvals200_response.dart';
import 'package:chatpanel/src/model/link_device.dart';
import 'package:chatpanel/src/model/link_list_files200_response.dart';
import 'package:chatpanel/src/model/link_pair_request.dart';
import 'package:chatpanel/src/model/link_pair_request_partner.dart';
import 'package:chatpanel/src/model/link_pair_request_scopes.dart';
import 'package:chatpanel/src/model/link_pair_result.dart';
import 'package:chatpanel/src/model/link_pair_result_partner.dart';
import 'package:chatpanel/src/model/link_partner_file.dart';
import 'package:chatpanel/src/model/link_partner_preview.dart';
import 'package:chatpanel/src/model/link_route_request.dart';
import 'package:chatpanel/src/model/link_status.dart';
import 'package:chatpanel/src/model/link_tailscale_setup200_response.dart';
import 'package:chatpanel/src/model/link_tailscale_setup_request.dart';
import 'package:chatpanel/src/model/memory.dart';
import 'package:chatpanel/src/model/memory_forget200_response.dart';
import 'package:chatpanel/src/model/memory_forget_request.dart';
import 'package:chatpanel/src/model/memory_list.dart';
import 'package:chatpanel/src/model/memory_source.dart';
import 'package:chatpanel/src/model/memory_sync_request.dart';
import 'package:chatpanel/src/model/memory_sync_response.dart';
import 'package:chatpanel/src/model/model.dart';
import 'package:chatpanel/src/model/model_list.dart';
import 'package:chatpanel/src/model/ocr_page.dart';
import 'package:chatpanel/src/model/ocr_readers.dart';
import 'package:chatpanel/src/model/ocr_readers_readers_inner.dart';
import 'package:chatpanel/src/model/ocr_request.dart';
import 'package:chatpanel/src/model/ocr_response.dart';
import 'package:chatpanel/src/model/paired.dart';
import 'package:chatpanel/src/model/pairing_code.dart';
import 'package:chatpanel/src/model/pref_section.dart';
import 'package:chatpanel/src/model/prefs.dart';
import 'package:chatpanel/src/model/prefs_delete200_response.dart';
import 'package:chatpanel/src/model/prefs_event.dart';
import 'package:chatpanel/src/model/prefs_write.dart';
import 'package:chatpanel/src/model/prefs_write_result.dart';
import 'package:chatpanel/src/model/project.dart';
import 'package:chatpanel/src/model/projects_create_request.dart';
import 'package:chatpanel/src/model/projects_job_board200_response.dart';
import 'package:chatpanel/src/model/projects_list200_response.dart';
import 'package:chatpanel/src/model/projects_patch_job_request.dart';
import 'package:chatpanel/src/model/projects_post_job_request.dart';
import 'package:chatpanel/src/model/projects_recruit_request.dart';
import 'package:chatpanel/src/model/push_events_request.dart';
import 'package:chatpanel/src/model/push_events_response.dart';
import 'package:chatpanel/src/model/push_events_response_rejected_inner.dart';
import 'package:chatpanel/src/model/put_records_request.dart';
import 'package:chatpanel/src/model/put_records_response.dart';
import 'package:chatpanel/src/model/quarantined_skill.dart';
import 'package:chatpanel/src/model/read_request.dart';
import 'package:chatpanel/src/model/read_response.dart';
import 'package:chatpanel/src/model/read_restriction.dart';
import 'package:chatpanel/src/model/read_section.dart';
import 'package:chatpanel/src/model/recall_request.dart';
import 'package:chatpanel/src/model/recall_response.dart';
import 'package:chatpanel/src/model/record_guide.dart';
import 'package:chatpanel/src/model/record_guide_facets_inner.dart';
import 'package:chatpanel/src/model/record_guide_facets_inner_values_inner.dart';
import 'package:chatpanel/src/model/record_guide_scope.dart';
import 'package:chatpanel/src/model/record_type.dart';
import 'package:chatpanel/src/model/records_page.dart';
import 'package:chatpanel/src/model/redaction_preview.dart';
import 'package:chatpanel/src/model/redaction_preview_request.dart';
import 'package:chatpanel/src/model/remember_request.dart';
import 'package:chatpanel/src/model/remember_response.dart';
import 'package:chatpanel/src/model/rerank_request.dart';
import 'package:chatpanel/src/model/rerank_response.dart';
import 'package:chatpanel/src/model/rerank_result.dart';
import 'package:chatpanel/src/model/research_follow_up.dart';
import 'package:chatpanel/src/model/research_plan.dart';
import 'package:chatpanel/src/model/research_request.dart';
import 'package:chatpanel/src/model/research_request_facets.dart';
import 'package:chatpanel/src/model/research_response.dart';
import 'package:chatpanel/src/model/research_response_attachment.dart';
import 'package:chatpanel/src/model/research_response_groups_inner.dart';
import 'package:chatpanel/src/model/research_response_read_inner.dart';
import 'package:chatpanel/src/model/research_response_read_inner_speakers_inner.dart';
import 'package:chatpanel/src/model/research_response_rows_inner.dart';
import 'package:chatpanel/src/model/restore_item.dart';
import 'package:chatpanel/src/model/retrieval_read_alias200_response.dart';
import 'package:chatpanel/src/model/retrieval_search_alias200_response.dart';
import 'package:chatpanel/src/model/retrieval_search_alias200_response_data_inner.dart';
import 'package:chatpanel/src/model/retrieval_search_searxng200_response.dart';
import 'package:chatpanel/src/model/retrieval_search_searxng200_response_results_inner.dart';
import 'package:chatpanel/src/model/retrieval_search_tavily200_response.dart';
import 'package:chatpanel/src/model/retrieval_search_tavily200_response_results_inner.dart';
import 'package:chatpanel/src/model/retrieval_search_tavily_request.dart';
import 'package:chatpanel/src/model/retrieval_search_tavily_request_include_raw_content.dart';
import 'package:chatpanel/src/model/routine.dart';
import 'package:chatpanel/src/model/routine_budget.dart';
import 'package:chatpanel/src/model/routine_create.dart';
import 'package:chatpanel/src/model/routine_patch.dart';
import 'package:chatpanel/src/model/routines_list200_response.dart';
import 'package:chatpanel/src/model/routines_run200_response.dart';
import 'package:chatpanel/src/model/run_event.dart';
import 'package:chatpanel/src/model/runtime_action_result.dart';
import 'package:chatpanel/src/model/runtime_add_plugin_request.dart';
import 'package:chatpanel/src/model/runtime_document.dart';
import 'package:chatpanel/src/model/runtime_document_bridge.dart';
import 'package:chatpanel/src/model/runtime_document_processes.dart';
import 'package:chatpanel/src/model/runtime_engine_request.dart';
import 'package:chatpanel/src/model/runtime_plan.dart';
import 'package:chatpanel/src/model/runtime_plan_live.dart';
import 'package:chatpanel/src/model/runtime_plugins.dart';
import 'package:chatpanel/src/model/runtime_plugins_engines_inner.dart';
import 'package:chatpanel/src/model/runtime_plugins_refused_inner.dart';
import 'package:chatpanel/src/model/runtime_recipe.dart';
import 'package:chatpanel/src/model/runtime_recipe_draft.dart';
import 'package:chatpanel/src/model/runtime_recipe_projector.dart';
import 'package:chatpanel/src/model/runtime_recipe_quants_inner.dart';
import 'package:chatpanel/src/model/runtime_service_request.dart';
import 'package:chatpanel/src/model/schedule.dart';
import 'package:chatpanel/src/model/search_filters.dart';
import 'package:chatpanel/src/model/search_hit.dart';
import 'package:chatpanel/src/model/search_request.dart';
import 'package:chatpanel/src/model/search_response.dart';
import 'package:chatpanel/src/model/search_status.dart';
import 'package:chatpanel/src/model/search_status_browser.dart';
import 'package:chatpanel/src/model/search_status_browser_own.dart';
import 'package:chatpanel/src/model/search_status_browser_separate.dart';
import 'package:chatpanel/src/model/search_status_engines_inner.dart';
import 'package:chatpanel/src/model/search_status_engines_inner_allowance.dart';
import 'package:chatpanel/src/model/search_status_engines_inner_windows_value.dart';
import 'package:chatpanel/src/model/search_trail.dart';
import 'package:chatpanel/src/model/search_trail_ask.dart';
import 'package:chatpanel/src/model/search_trail_resting.dart';
import 'package:chatpanel/src/model/settings_export.dart';
import 'package:chatpanel/src/model/settings_import.dart';
import 'package:chatpanel/src/model/settings_import_result.dart';
import 'package:chatpanel/src/model/skill.dart';
import 'package:chatpanel/src/model/skills_file200_response.dart';
import 'package:chatpanel/src/model/skills_get200_response.dart';
import 'package:chatpanel/src/model/skills_list200_response.dart';
import 'package:chatpanel/src/model/skills_quarantined200_response.dart';
import 'package:chatpanel/src/model/smart_search_request.dart';
import 'package:chatpanel/src/model/smart_search_request_all_of_facets.dart';
import 'package:chatpanel/src/model/smart_search_response.dart';
import 'package:chatpanel/src/model/tailscale_state.dart';
import 'package:chatpanel/src/model/tailscale_state_row.dart';
import 'package:chatpanel/src/model/task.dart';
import 'package:chatpanel/src/model/task_approvals.dart';
import 'package:chatpanel/src/model/task_ask.dart';
import 'package:chatpanel/src/model/task_browser.dart';
import 'package:chatpanel/src/model/task_choice.dart';
import 'package:chatpanel/src/model/task_create.dart';
import 'package:chatpanel/src/model/task_create_budget.dart';
import 'package:chatpanel/src/model/task_event.dart';
import 'package:chatpanel/src/model/task_log_line.dart';
import 'package:chatpanel/src/model/task_need.dart';
import 'package:chatpanel/src/model/task_status.dart';
import 'package:chatpanel/src/model/task_summary.dart';
import 'package:chatpanel/src/model/task_turns_inner.dart';
import 'package:chatpanel/src/model/tasks_answer_request.dart';
import 'package:chatpanel/src/model/tasks_follow_up_request.dart';
import 'package:chatpanel/src/model/tasks_follow_up_request_budget.dart';
import 'package:chatpanel/src/model/tasks_get200_response.dart';
import 'package:chatpanel/src/model/tasks_list200_response.dart';
import 'package:chatpanel/src/model/tasks_open_browser200_response.dart';
import 'package:chatpanel/src/model/tasks_open_browser_request.dart';
import 'package:chatpanel/src/model/tasks_resume_request.dart';
import 'package:chatpanel/src/model/tasks_set_approvals_request.dart';
import 'package:chatpanel/src/model/tasks_show_request.dart';
import 'package:chatpanel/src/model/tasks_steer_request.dart';
import 'package:chatpanel/src/model/tasks_stream_event.dart';
import 'package:chatpanel/src/model/team_run.dart';
import 'package:chatpanel/src/model/team_run_create.dart';
import 'package:chatpanel/src/model/teams_answer_request.dart';
import 'package:chatpanel/src/model/teams_append_run_events_request.dart';
import 'package:chatpanel/src/model/teams_checkpoint200_response.dart';
import 'package:chatpanel/src/model/teams_claim_request.dart';
import 'package:chatpanel/src/model/teams_decide_request.dart';
import 'package:chatpanel/src/model/teams_handoff_request.dart';
import 'package:chatpanel/src/model/teams_list_runs200_response.dart';
import 'package:chatpanel/src/model/teams_post_request.dart';
import 'package:chatpanel/src/model/teams_stream_event.dart';
import 'package:chatpanel/src/model/threads_send200_response.dart';
import 'package:chatpanel/src/model/threads_send_request.dart';
import 'package:chatpanel/src/model/threads_send_request_from.dart';
import 'package:chatpanel/src/model/transcription.dart';
import 'package:chatpanel/src/model/transcription_segments_inner.dart';
import 'package:chatpanel/src/model/video_progress.dart';
import 'package:chatpanel/src/model/video_transcript.dart';
import 'package:chatpanel/src/model/video_transcript_request.dart';
import 'package:chatpanel/src/model/video_transcript_response.dart';
import 'package:chatpanel/src/model/video_transcript_running.dart';
import 'package:chatpanel/src/model/voice_embed200_response.dart';
import 'package:chatpanel/src/model/web_search_inquiry.dart';
import 'package:chatpanel/src/model/web_search_inquiry_agree_inner.dart';
import 'package:chatpanel/src/model/web_search_inquiry_differ_inner.dart';
import 'package:chatpanel/src/model/web_search_inquiry_differ_inner_values_inner.dart';
import 'package:chatpanel/src/model/web_search_inquiry_findings_inner.dart';
import 'package:chatpanel/src/model/web_search_request.dart';
import 'package:chatpanel/src/model/web_search_response.dart';
import 'package:chatpanel/src/model/web_search_response_fanout.dart';
import 'package:chatpanel/src/model/web_search_response_page.dart';
import 'package:chatpanel/src/model/web_search_result.dart';
import 'package:chatpanel/src/model/who_am_i.dart';

part 'serializers.g.dart';

@SerializersFor([
  A2AResult,
  A2ASendRequest,
  A2aAgents200Response,
  A2aCard200Response,
  A2aCardRequest,
  A2aTaskRequest,
  AgentBrowserStatus,
  AgentCard,
  AgentCardCapabilities,
  AgentCardProvider,
  AgentCardSupportedInterfacesInner,
  AgentDef,
  AgentExportPlan,
  AgentExportRequest,
  AgentFidelity,
  AgentFidelityDroppedInner,
  AgentsExportDef200Response,
  AgentsGetDef200Response,
  AgentsListDefs200Response,
  AgentsRateRequest,
  AgentsScorecards200Response,
  AudioSpeechRequest,
  Audit,
  BrowserAnnounce,
  BrowserCall,
  BrowserCallResult,
  BrowserCallResultResult,
  BrowserCallResultResultOneOf,
  BrowserInfo,
  BrowserResult,
  BrowserResultResult,
  BrowserResultResultOneOf,
  BrowserStatus,
  BrowserStreamEvent,
  CapabilitiesDeleteKeptAudio200Response,
  CapabilitiesDocument,
  CapabilitiesDocumentServer,
  CapabilitiesForgetKeptAudioRequest,
  Capability,
  CapabilityStats,
  ChatCompletion,
  ChatCompletionChoicesInner,
  ChatCompletionChunk,
  ChatCompletionChunkChoicesInner,
  ChatCompletionRequest,
  ChatContentPart,
  ChatMessage,
  ChatMessageContent,
  CloudEvent,
  CloudProfileList,
  CloudProfileListProfilesInner,
  Context,
  ContextAccess,
  ContextChunk,
  ContextChunkSource,
  ContextCounts,
  ContextEdit,
  ContextProviderEdit,
  ContextProviderList,
  ContextProviderListProvidersInner,
  ContextRef,
  ContextRequest,
  ContextResponse,
  ContextResponseProvidersValue,
  ContextTestProvider200Response,
  ContextTurn,
  ContextTurnBasesInner,
  ContextTurnClosed,
  ContextTurnClosedBasesInner,
  ContextTurnFoldersInner,
  ContextTurnTools,
  ContextUploadToBucket200Response,
  ContextUploadToBucketRequest,
  ContextsGet200Response,
  ContextsGet200ResponseItemsInner,
  ContextsItemsRequest,
  ContextsList200Response,
  ContextsRemove200Response,
  ContextsResourcesRequest,
  ContextsResourcesRequestAddInner,
  ContextsScope200Response,
  ContextsSuggest200Response,
  ContextsSuggest200ResponseSuggestionsInner,
  ContextsSuggestRequest,
  ContextsTurn200Response,
  DecideAnswer,
  DecideAnswerOption,
  DecideOption,
  DecideQuestion,
  DecideQuestionOptionsInner,
  DecideRequest,
  DecideResponse,
  Destination,
  DestinationInput,
  DestinationInputModels,
  DestinationList,
  DestinationSaved,
  DestinationsDelete200Response,
  DestinationsGet200Response,
  DetectRequest,
  DetectResponse,
  DetectedEntity,
  DictationEditDecision,
  DictationEditRequest,
  DictationEditResponse,
  DictationEditStatus,
  EmbedRequest,
  EmbedRequestInput,
  EmbedResponse,
  EmbedResponseDataInner,
  EmbedResponseUsage,
  EnginesList200Response,
  ErrorResponse,
  ErrorResponseError,
  ErrorResponseErrorOneOf,
  EventsCursor,
  EventsDeleteDryRun,
  EventsDeleteDryRunError,
  EventsDeleted,
  EventsPage,
  EventsStats,
  EventsStatsStats,
  EventsStreamEvent,
  ExtractContextRequest,
  ExtractContextRequestDocumentsInner,
  ExtractContextResponse,
  ExtractContextResponseAttachment,
  ExtractContextResponseAttachmentCitesInner,
  ExtractContextResponseAttachmentDocsInner,
  ExtractContextResponseReadInner,
  ExtractContextResponseSkippedInner,
  ExtractOutlineEntry,
  ExtractRequest,
  ExtractResponse,
  FacetConstraints,
  FacetsRead,
  FusionList,
  FusionListFusionsInner,
  FusionListFusionsInnerMembersInner,
  FusionListFusionsInnerMembersInnerOneOf,
  FusionListKindsValue,
  GatewayPairRequest,
  GatewaySettings,
  Health,
  HistoryFacets200Response,
  HistoryGet200Response,
  HistoryIndexSweep200Response,
  HistoryIndexSweepRequest,
  HistoryIngest200Response,
  HistoryItem,
  HistoryLinks200Response,
  HistoryLinks200ResponseGroupsInner,
  HistoryPage,
  HistoryRecord,
  HistoryRelated200Response,
  HistoryStatus,
  HistoryStatusLossless,
  HistoryStreamEvent,
  IngestRequest,
  IngestRequestUpsertsInner,
  InlineObject,
  InlineObject1,
  InlineObject2,
  InlineObject3,
  InlineObject4,
  KbAccess,
  KbAccessAgents,
  KbAccessRequest,
  KbAccessRequestAgents,
  KbAccessResponse,
  KbAddFile,
  KbAddRequest,
  KbAddResponse,
  KbAddResponseAddedInner,
  KbAddResponseSkippedInner,
  KbAddResponseUnchangedInner,
  KbAddRunning,
  KbCard,
  KbCardHealthInner,
  KbCardPill,
  KbCardStripInner,
  KbCardTeam,
  KbCardTeamFreshness,
  KbCardTypesInner,
  KbCatalog,
  KbCatalogChoice,
  KbCatalogField,
  KbCatalogFieldValuesInner,
  KbCatalogGroup,
  KbCatalogResponse,
  KbCatalogSummary,
  KbCellCite,
  KbChanges,
  KbChangesAnswers,
  KbChangesAnswersChangedInner,
  KbChangesDocumentsInner,
  KbChangesPlan,
  KbChangesPlanAskInner,
  KbChangesRequest,
  KbChangesRequestSince,
  KbChangesSchema,
  KbChangesSchemaChangedInner,
  KbCreateRequest,
  KbDocument,
  KbDocumentPictures,
  KbDocumentSeenPagesInner,
  KbDocumentSource,
  KbDocumentTables,
  KbDocuments,
  KbEmbedResponse,
  KbExtractCase,
  KbExtractCite,
  KbExtractField,
  KbExtractFrame,
  KbExtractFrameField,
  KbExtractRequest,
  KbExtractRequestCasesInner,
  KbExtractRequestSteps,
  KbExtractResponse,
  KbExtractResult,
  KbExtractResultCasesInner,
  KbExtractResultTrace,
  KbExtractValue,
  KbExtractValueVia,
  KbFilters,
  KbGraphRequest,
  KbGraphResponse,
  KbGraphResponseNeighboursInner,
  KbGraphResponseNextInner,
  KbGraphResponseNode,
  KbGraphResponsePassagesInner,
  KbGraphResponsePathInner,
  KbGuide,
  KbGuideMark,
  KbInstructions,
  KbInstructionsRequest,
  KbInstructionsResponse,
  KbItems,
  KbItemsItemsInner,
  KbKnownValue,
  KbList,
  KbListKbsInner,
  KbListRemoteInner,
  KbMark,
  KbMarksRequest,
  KbMarksResponse,
  KbNeed,
  KbNote,
  KbNoteRequest,
  KbNoteResponse,
  KbNoteStatusRequest,
  KbNotes,
  KbOkResponse,
  KbOutline,
  KbOutlineOutlineInner,
  KbPage,
  KbPageStrip,
  KbPageStripPagesInner,
  KbPageStripPagesInnerForms,
  KbPassage,
  KbPicturesRequest,
  KbPicturesResponse,
  KbPolicy,
  KbPolicyResponse,
  KbPreferGroup,
  KbPreferGroupOneOf,
  KbReach,
  KbReachPart,
  KbRecordCounts,
  KbResearchRequest,
  KbResearchResponse,
  KbResearchResponseAsk,
  KbResearchResponseAttachment,
  KbResearchResponseFamily,
  KbResearchResponseFamilyGroupsInner,
  KbResearchResponseFamilyGroupsInnerAlsoInner,
  KbResearchResponseFrame,
  KbResearchResponseHitsInner,
  KbResearchResponseSetOut,
  KbRevealRequest,
  KbRevealResponse,
  KbRun,
  KbScore,
  KbScoreRequest,
  KbScoreRequestKnownInner,
  KbScoreRowsInner,
  KbSearchRequest,
  KbSearchResponse,
  KbSearchResponseLanes,
  KbSight,
  KbSightResponse,
  KbStanding,
  KbStatement,
  KbStatementNumbers,
  KbStatus,
  KbStatusResponse,
  KbTable,
  KbTableCell,
  KbTableNote,
  KbUnread,
  KbVersions,
  KbVersionsWorksInner,
  KbVersionsWorksInnerVersionsInner,
  KbWholeGraph,
  KbWholeGraphCommunitiesInner,
  KbWholeGraphEdgesInner,
  KbWholeGraphItemsInner,
  KbWholeGraphNodesInner,
  KbWholeGraphTotal,
  KbWordCount,
  KbWordCountFormsInner,
  KeptAudio,
  KeptAudioRemoved,
  KeptAudioSessionsInner,
  KnowledgeRenameRequest,
  KnowledgeSync200Response,
  KnowledgeSyncRequest,
  LinkAnswerApprovalRequest,
  LinkApproval,
  LinkApprovals200Response,
  LinkDevice,
  LinkListFiles200Response,
  LinkPairRequest,
  LinkPairRequestPartner,
  LinkPairRequestScopes,
  LinkPairResult,
  LinkPairResultPartner,
  LinkPartnerFile,
  LinkPartnerPreview,
  LinkRouteRequest,
  LinkStatus,$LinkStatus,
  LinkTailscaleSetup200Response,
  LinkTailscaleSetupRequest,
  Memory,
  MemoryForget200Response,
  MemoryForgetRequest,
  MemoryList,
  MemorySource,
  MemorySyncRequest,
  MemorySyncResponse,
  Model,
  ModelList,
  OcrPage,
  OcrReaders,
  OcrReadersReadersInner,
  OcrRequest,
  OcrResponse,
  Paired,
  PairingCode,
  PrefSection,
  Prefs,
  PrefsDelete200Response,
  PrefsEvent,
  PrefsWrite,
  PrefsWriteResult,
  Project,
  ProjectsCreateRequest,
  ProjectsJobBoard200Response,
  ProjectsList200Response,
  ProjectsPatchJobRequest,
  ProjectsPostJobRequest,
  ProjectsRecruitRequest,
  PushEventsRequest,
  PushEventsResponse,
  PushEventsResponseRejectedInner,
  PutRecordsRequest,
  PutRecordsResponse,
  QuarantinedSkill,
  ReadRequest,
  ReadResponse,
  ReadRestriction,
  ReadSection,
  RecallRequest,
  RecallResponse,
  RecordGuide,
  RecordGuideFacetsInner,
  RecordGuideFacetsInnerValuesInner,
  RecordGuideScope,
  RecordType,
  RecordsPage,
  RedactionPreview,
  RedactionPreviewRequest,
  RememberRequest,
  RememberResponse,
  RerankRequest,
  RerankResponse,
  RerankResult,
  ResearchFollowUp,
  ResearchPlan,
  ResearchRequest,
  ResearchRequestFacets,
  ResearchResponse,
  ResearchResponseAttachment,
  ResearchResponseGroupsInner,
  ResearchResponseReadInner,
  ResearchResponseReadInnerSpeakersInner,
  ResearchResponseRowsInner,
  RestoreItem,
  RetrievalReadAlias200Response,
  RetrievalSearchAlias200Response,
  RetrievalSearchAlias200ResponseDataInner,
  RetrievalSearchSearxng200Response,
  RetrievalSearchSearxng200ResponseResultsInner,
  RetrievalSearchTavily200Response,
  RetrievalSearchTavily200ResponseResultsInner,
  RetrievalSearchTavilyRequest,
  RetrievalSearchTavilyRequestIncludeRawContent,
  Routine,
  RoutineBudget,
  RoutineCreate,
  RoutinePatch,
  RoutinesList200Response,
  RoutinesRun200Response,
  RunEvent,
  RuntimeActionResult,
  RuntimeAddPluginRequest,
  RuntimeDocument,
  RuntimeDocumentBridge,
  RuntimeDocumentProcesses,
  RuntimeEngineRequest,
  RuntimePlan,
  RuntimePlanLive,
  RuntimePlugins,
  RuntimePluginsEnginesInner,
  RuntimePluginsRefusedInner,
  RuntimeRecipe,
  RuntimeRecipeDraft,
  RuntimeRecipeProjector,
  RuntimeRecipeQuantsInner,
  RuntimeServiceRequest,
  Schedule,
  SearchFilters,$SearchFilters,
  SearchHit,
  SearchRequest,
  SearchResponse,$SearchResponse,
  SearchStatus,
  SearchStatusBrowser,
  SearchStatusBrowserOwn,
  SearchStatusBrowserSeparate,
  SearchStatusEnginesInner,
  SearchStatusEnginesInnerAllowance,
  SearchStatusEnginesInnerWindowsValue,
  SearchTrail,
  SearchTrailAsk,
  SearchTrailResting,
  SettingsExport,
  SettingsImport,
  SettingsImportResult,
  Skill,
  SkillsFile200Response,
  SkillsGet200Response,
  SkillsList200Response,
  SkillsQuarantined200Response,
  SmartSearchRequest,
  SmartSearchRequestAllOfFacets,
  SmartSearchResponse,
  TailscaleState,
  TailscaleStateRow,
  Task,
  TaskApprovals,
  TaskAsk,
  TaskBrowser,
  TaskChoice,
  TaskCreate,
  TaskCreateBudget,
  TaskEvent,
  TaskLogLine,
  TaskNeed,
  TaskStatus,
  TaskSummary,
  TaskTurnsInner,
  TasksAnswerRequest,
  TasksFollowUpRequest,
  TasksFollowUpRequestBudget,
  TasksGet200Response,
  TasksList200Response,
  TasksOpenBrowser200Response,
  TasksOpenBrowserRequest,
  TasksResumeRequest,
  TasksSetApprovalsRequest,
  TasksShowRequest,
  TasksSteerRequest,
  TasksStreamEvent,
  TeamRun,
  TeamRunCreate,
  TeamsAnswerRequest,
  TeamsAppendRunEventsRequest,
  TeamsCheckpoint200Response,
  TeamsClaimRequest,
  TeamsDecideRequest,
  TeamsHandoffRequest,
  TeamsListRuns200Response,
  TeamsPostRequest,
  TeamsStreamEvent,
  ThreadsSend200Response,
  ThreadsSendRequest,
  ThreadsSendRequestFrom,
  Transcription,
  TranscriptionSegmentsInner,
  VideoProgress,
  VideoTranscript,
  VideoTranscriptRequest,
  VideoTranscriptResponse,
  VideoTranscriptRunning,
  VoiceEmbed200Response,
  WebSearchInquiry,
  WebSearchInquiryAgreeInner,
  WebSearchInquiryDifferInner,
  WebSearchInquiryDifferInnerValuesInner,
  WebSearchInquiryFindingsInner,
  WebSearchRequest,
  WebSearchResponse,
  WebSearchResponseFanout,
  WebSearchResponsePage,
  WebSearchResult,
  WhoAmI,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbReachPart)]),
        () => ListBuilder<KbReachPart>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(LinkDevice)]),
        () => ListBuilder<LinkDevice>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KeptAudioSessionsInner)]),
        () => ListBuilder<KeptAudioSessionsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RuntimeRecipeQuantsInner)]),
        () => ListBuilder<RuntimeRecipeQuantsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ResearchResponseReadInnerSpeakersInner)]),
        () => ListBuilder<ResearchResponseReadInnerSpeakersInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbDocumentSeenPagesInner)]),
        () => ListBuilder<KbDocumentSeenPagesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbWordCount)]),
        () => ListBuilder<KbWordCount>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RetrievalSearchAlias200ResponseDataInner)]),
        () => ListBuilder<RetrievalSearchAlias200ResponseDataInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Skill)]),
        () => ListBuilder<Skill>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbExtractValue)]),
        () => ListBuilder<KbExtractValue>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TeamRun)]),
        () => ListBuilder<TeamRun>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbCatalogField)]),
        () => ListBuilder<KbCatalogField>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbGuideMark)]),
        () => ListBuilder<KbGuideMark>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(QuarantinedSkill)]),
        () => ListBuilder<QuarantinedSkill>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AgentDef)]),
        () => ListBuilder<AgentDef>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbListKbsInner)]),
        () => ListBuilder<KbListKbsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbCatalogFieldValuesInner)]),
        () => ListBuilder<KbCatalogFieldValuesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbStatement)]),
        () => ListBuilder<KbStatement>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType(JsonObject)])]),
        () => ListBuilder<BuiltMap<String, JsonObject>>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbGraphResponseNeighboursInner)]),
        () => ListBuilder<KbGraphResponseNeighboursInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ExtractContextResponseReadInner)]),
        () => ListBuilder<ExtractContextResponseReadInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbScoreRequestKnownInner)]),
        () => ListBuilder<KbScoreRequestKnownInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WebSearchInquiryDifferInner)]),
        () => ListBuilder<WebSearchInquiryDifferInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType.nullable(String)]),
        () => MapBuilder<String, String?>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(HistoryItem)]),
        () => ListBuilder<HistoryItem>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(EmbedResponseDataInner)]),
        () => ListBuilder<EmbedResponseDataInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbNote)]),
        () => ListBuilder<KbNote>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DecideAnswerOption)]),
        () => ListBuilder<DecideAnswerOption>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(OcrPage)]),
        () => ListBuilder<OcrPage>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RecordGuideFacetsInnerValuesInner)]),
        () => ListBuilder<RecordGuideFacetsInnerValuesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbAddResponseAddedInner)]),
        () => ListBuilder<KbAddResponseAddedInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(SearchStatusEnginesInnerWindowsValue)]),
        () => MapBuilder<String, SearchStatusEnginesInnerWindowsValue>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(LinkApproval)]),
        () => ListBuilder<LinkApproval>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType.nullable(String)]),
        () => ListBuilder<String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbAddFile)]),
        () => ListBuilder<KbAddFile>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AgentCardSupportedInterfacesInner)]),
        () => ListBuilder<AgentCardSupportedInterfacesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ReadSection)]),
        () => ListBuilder<ReadSection>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(HistoryLinks200ResponseGroupsInner)]),
        () => ListBuilder<HistoryLinks200ResponseGroupsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(SearchHit)]),
        () => ListBuilder<SearchHit>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbWholeGraphEdgesInner)]),
        () => ListBuilder<KbWholeGraphEdgesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbPreferGroup)]),
        () => ListBuilder<KbPreferGroup>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BuiltList, [FullType(JsonObject)])]),
        () => ListBuilder<BuiltList<JsonObject>>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbResearchResponseHitsInner)]),
        () => ListBuilder<KbResearchResponseHitsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RestoreItem)]),
        () => ListBuilder<RestoreItem>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ContextRef)]),
        () => ListBuilder<ContextRef>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DetectedEntity)]),
        () => ListBuilder<DetectedEntity>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(String)]),
        () => MapBuilder<String, String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbTableNote)]),
        () => ListBuilder<KbTableNote>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbVersionsWorksInner)]),
        () => ListBuilder<KbVersionsWorksInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbAddResponseSkippedInner)]),
        () => ListBuilder<KbAddResponseSkippedInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbNeed)]),
        () => ListBuilder<KbNeed>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Context)]),
        () => ListBuilder<Context>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TaskLogLine)]),
        () => ListBuilder<TaskLogLine>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbVersionsWorksInnerVersionsInner)]),
        () => ListBuilder<KbVersionsWorksInnerVersionsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Capability)]),
        () => ListBuilder<Capability>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbTableCell)]),
        () => ListBuilder<KbTableCell>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(num)]),
        () => MapBuilder<String, num>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbExtractRequestCasesInner)]),
        () => ListBuilder<KbExtractRequestCasesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(SearchTrailAsk)]),
        () => ListBuilder<SearchTrailAsk>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbWholeGraphItemsInner)]),
        () => ListBuilder<KbWholeGraphItemsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Model)]),
        () => ListBuilder<Model>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ChatMessage)]),
        () => ListBuilder<ChatMessage>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BuiltList, [FullType(String)])]),
        () => ListBuilder<BuiltList<String>>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbGraphResponsePathInner)]),
        () => ListBuilder<KbGraphResponsePathInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbGraphResponseNextInner)]),
        () => ListBuilder<KbGraphResponseNextInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(SearchTrailResting)]),
        () => ListBuilder<SearchTrailResting>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(DecideQuestion)]),
        () => MapBuilder<String, DecideQuestion>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ContextsSuggest200ResponseSuggestionsInner)]),
        () => ListBuilder<ContextsSuggest200ResponseSuggestionsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbOutlineOutlineInner)]),
        () => ListBuilder<KbOutlineOutlineInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(num)]),
        () => ListBuilder<num>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(PrefSection)]),
        () => MapBuilder<String, PrefSection>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ContextTurnFoldersInner)]),
        () => ListBuilder<ContextTurnFoldersInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbExtractField)]),
        () => ListBuilder<KbExtractField>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbPageStripPagesInner)]),
        () => ListBuilder<KbPageStripPagesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(JsonObject)]),
        () => ListBuilder<JsonObject>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(FusionListFusionsInnerMembersInner)]),
        () => ListBuilder<FusionListFusionsInnerMembersInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TaskSummary)]),
        () => ListBuilder<TaskSummary>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Routine)]),
        () => ListBuilder<Routine>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RecordGuideFacetsInner)]),
        () => ListBuilder<RecordGuideFacetsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbUnread)]),
        () => ListBuilder<KbUnread>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ContextProviderEdit)]),
        () => ListBuilder<ContextProviderEdit>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
        () => MapBuilder<String, JsonObject?>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RerankResult)]),
        () => ListBuilder<RerankResult>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbMark)]),
        () => ListBuilder<KbMark>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(String)]),
        () => ListBuilder<String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbResearchResponseFamilyGroupsInnerAlsoInner)]),
        () => ListBuilder<KbResearchResponseFamilyGroupsInnerAlsoInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbExtractResultCasesInner)]),
        () => ListBuilder<KbExtractResultCasesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RunEvent)]),
        () => ListBuilder<RunEvent>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(FusionListFusionsInner)]),
        () => ListBuilder<FusionListFusionsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WebSearchInquiryAgreeInner)]),
        () => ListBuilder<WebSearchInquiryAgreeInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbCardStripInner)]),
        () => ListBuilder<KbCardStripInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(CloudEvent)]),
        () => ListBuilder<CloudEvent>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RuntimePluginsRefusedInner)]),
        () => ListBuilder<RuntimePluginsRefusedInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WebSearchInquiryDifferInnerValuesInner)]),
        () => ListBuilder<WebSearchInquiryDifferInnerValuesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TranscriptionSegmentsInner)]),
        () => ListBuilder<TranscriptionSegmentsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ChatCompletionChoicesInner)]),
        () => ListBuilder<ChatCompletionChoicesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbGuide)]),
        () => ListBuilder<KbGuide>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DecideQuestionOptionsInner)]),
        () => ListBuilder<DecideQuestionOptionsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbWholeGraphNodesInner)]),
        () => ListBuilder<KbWholeGraphNodesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RetrievalSearchTavily200ResponseResultsInner)]),
        () => ListBuilder<RetrievalSearchTavily200ResponseResultsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TaskChoice)]),
        () => ListBuilder<TaskChoice>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbKnownValue)]),
        () => ListBuilder<KbKnownValue>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WebSearchInquiryFindingsInner)]),
        () => ListBuilder<WebSearchInquiryFindingsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbAddResponseUnchangedInner)]),
        () => ListBuilder<KbAddResponseUnchangedInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Memory)]),
        () => ListBuilder<Memory>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbDocument)]),
        () => ListBuilder<KbDocument>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(LinkPartnerFile)]),
        () => ListBuilder<LinkPartnerFile>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ContextsResourcesRequestAddInner)]),
        () => ListBuilder<ContextsResourcesRequestAddInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ExtractContextRequestDocumentsInner)]),
        () => ListBuilder<ExtractContextRequestDocumentsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbListRemoteInner)]),
        () => ListBuilder<KbListRemoteInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(IngestRequestUpsertsInner)]),
        () => ListBuilder<IngestRequestUpsertsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbResearchResponseFamilyGroupsInner)]),
        () => ListBuilder<KbResearchResponseFamilyGroupsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Destination)]),
        () => ListBuilder<Destination>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TaskTurnsInner)]),
        () => ListBuilder<TaskTurnsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType.nullable(JsonObject)]),
        () => ListBuilder<JsonObject>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ResearchResponseReadInner)]),
        () => ListBuilder<ResearchResponseReadInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AgentFidelityDroppedInner)]),
        () => ListBuilder<AgentFidelityDroppedInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(ContextResponseProvidersValue)]),
        () => MapBuilder<String, ContextResponseProvidersValue>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ContextProviderListProvidersInner)]),
        () => ListBuilder<ContextProviderListProvidersInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ContextTurnBasesInner)]),
        () => ListBuilder<ContextTurnBasesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ContextsGet200ResponseItemsInner)]),
        () => ListBuilder<ContextsGet200ResponseItemsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(OcrReadersReadersInner)]),
        () => ListBuilder<OcrReadersReadersInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbCatalogGroup)]),
        () => ListBuilder<KbCatalogGroup>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbCard)]),
        () => ListBuilder<KbCard>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ExtractContextResponseAttachmentCitesInner)]),
        () => ListBuilder<ExtractContextResponseAttachmentCitesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(JsonObject)]),
        () => MapBuilder<String, JsonObject>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ExtractContextResponseSkippedInner)]),
        () => ListBuilder<ExtractContextResponseSkippedInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbChangesPlanAskInner)]),
        () => ListBuilder<KbChangesPlanAskInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ContextTurnClosedBasesInner)]),
        () => ListBuilder<ContextTurnClosedBasesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ExtractOutlineEntry)]),
        () => ListBuilder<ExtractOutlineEntry>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbCardHealthInner)]),
        () => ListBuilder<KbCardHealthInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ExtractContextResponseAttachmentDocsInner)]),
        () => ListBuilder<ExtractContextResponseAttachmentDocsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbPassage)]),
        () => ListBuilder<KbPassage>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(DecideAnswer)]),
        () => MapBuilder<String, DecideAnswer>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(CloudProfileListProfilesInner)]),
        () => ListBuilder<CloudProfileListProfilesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbScoreRowsInner)]),
        () => ListBuilder<KbScoreRowsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Project)]),
        () => ListBuilder<Project>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(int)]),
        () => MapBuilder<String, int>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(PushEventsResponseRejectedInner)]),
        () => ListBuilder<PushEventsResponseRejectedInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(SearchStatusEnginesInner)]),
        () => ListBuilder<SearchStatusEnginesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RuntimePluginsEnginesInner)]),
        () => ListBuilder<RuntimePluginsEnginesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbGraphResponsePassagesInner)]),
        () => ListBuilder<KbGraphResponsePassagesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ResearchResponseRowsInner)]),
        () => ListBuilder<ResearchResponseRowsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbCardTypesInner)]),
        () => ListBuilder<KbCardTypesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbChangesDocumentsInner)]),
        () => ListBuilder<KbChangesDocumentsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(FusionListKindsValue)]),
        () => MapBuilder<String, FusionListKindsValue>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbExtractCite)]),
        () => ListBuilder<KbExtractCite>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WebSearchResult)]),
        () => ListBuilder<WebSearchResult>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RetrievalSearchSearxng200ResponseResultsInner)]),
        () => ListBuilder<RetrievalSearchSearxng200ResponseResultsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbWordCountFormsInner)]),
        () => ListBuilder<KbWordCountFormsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ResearchResponseGroupsInner)]),
        () => ListBuilder<ResearchResponseGroupsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbChangesAnswersChangedInner)]),
        () => ListBuilder<KbChangesAnswersChangedInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(int)]),
        () => ListBuilder<int>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbWholeGraphCommunitiesInner)]),
        () => ListBuilder<KbWholeGraphCommunitiesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbItemsItemsInner)]),
        () => ListBuilder<KbItemsItemsInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ContextChunk)]),
        () => ListBuilder<ContextChunk>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ChatCompletionChunkChoicesInner)]),
        () => ListBuilder<ChatCompletionChunkChoicesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbChangesSchemaChangedInner)]),
        () => ListBuilder<KbChangesSchemaChangedInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(KbExtractResult)]),
        () => ListBuilder<KbExtractResult>(),
      )
      ..add(LinkStatus.serializer)
      ..add(SearchFilters.serializer)
      ..add(SearchResponse.serializer)
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer())
    ).build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
