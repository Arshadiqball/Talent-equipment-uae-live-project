--
-- PostgreSQL database dump
--

-- Dumped from database version 12.15 (Ubuntu 12.15-1.pgdg20.04+1)
-- Dumped by pg_dump version 15.3 (Ubuntu 15.3-1.pgdg20.04+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE ONLY public.wallet_histories DROP CONSTRAINT wallet_histories_user_id_foreign;
ALTER TABLE ONLY public.vendor_details DROP CONSTRAINT vendor_details_user_id_foreign;
ALTER TABLE ONLY public.vendor_details DROP CONSTRAINT vendor_details_industry_type_foreign;
ALTER TABLE ONLY public.user_reports DROP CONSTRAINT user_reports_user_id_foreign;
ALTER TABLE ONLY public.user_reports DROP CONSTRAINT user_reports_reported_user_id_foreign;
ALTER TABLE ONLY public.user_locations DROP CONSTRAINT user_locations_user_id_foreign;
ALTER TABLE ONLY public.user_follows DROP CONSTRAINT user_follows_user_id_foreign;
ALTER TABLE ONLY public.user_follows DROP CONSTRAINT user_follows_follow_user_id_foreign;
ALTER TABLE ONLY public.user_favorites DROP CONSTRAINT user_favorites_user_id_foreign;
ALTER TABLE ONLY public.user_favorites DROP CONSTRAINT user_favorites_fav_user_id_foreign;
ALTER TABLE ONLY public.user_address DROP CONSTRAINT user_address_user_id_foreign;
ALTER TABLE ONLY public.temp_orders DROP CONSTRAINT temp_orders_user_id_foreign;
ALTER TABLE ONLY public.temp_order_products DROP CONSTRAINT temp_order_products_product_id_foreign;
ALTER TABLE ONLY public.story_views DROP CONSTRAINT story_views_user_id_foreign;
ALTER TABLE ONLY public.story_views DROP CONSTRAINT story_views_id_foreign;
ALTER TABLE ONLY public.story_reports DROP CONSTRAINT story_reports_user_id_foreign;
ALTER TABLE ONLY public.story_reports DROP CONSTRAINT story_reports_story_id_foreign;
ALTER TABLE ONLY public.story_mentions DROP CONSTRAINT story_mentions_user_id_foreign;
ALTER TABLE ONLY public.story_mentions DROP CONSTRAINT story_mentions_story_id_foreign;
ALTER TABLE ONLY public.story_likes DROP CONSTRAINT story_likes_user_id_foreign;
ALTER TABLE ONLY public.story_likes DROP CONSTRAINT story_likes_story_id_foreign;
ALTER TABLE ONLY public.stories DROP CONSTRAINT stories_user_id_foreign;
ALTER TABLE ONLY public.store_managers_types DROP CONSTRAINT store_managers_types_vendor_id_foreign;
ALTER TABLE ONLY public.product_variations DROP CONSTRAINT product_variations_product_id_foreign;
ALTER TABLE ONLY public.product_specifications DROP CONSTRAINT product_specifications_product_id_foreign;
ALTER TABLE ONLY public.product_selected_attributes DROP CONSTRAINT product_selected_attributes_product_id_foreign;
ALTER TABLE ONLY public.product_images DROP CONSTRAINT product_images_product_id_foreign;
ALTER TABLE ONLY public.product_docs DROP CONSTRAINT product_docs_product_id_foreign;
ALTER TABLE ONLY public.post_users DROP CONSTRAINT post_users_user_id_foreign;
ALTER TABLE ONLY public.post_users DROP CONSTRAINT post_users_post_id_foreign;
ALTER TABLE ONLY public.post_saves DROP CONSTRAINT post_saves_user_id_foreign;
ALTER TABLE ONLY public.post_saves DROP CONSTRAINT post_saves_post_id_foreign;
ALTER TABLE ONLY public.post_reports DROP CONSTRAINT post_reports_user_id_foreign;
ALTER TABLE ONLY public.post_reports DROP CONSTRAINT post_reports_post_id_foreign;
ALTER TABLE ONLY public.post_comments DROP CONSTRAINT post_comments_user_id_foreign;
ALTER TABLE ONLY public.post_comments DROP CONSTRAINT post_comments_post_id_foreign;
ALTER TABLE ONLY public.orders DROP CONSTRAINT orders_user_id_foreign;
ALTER TABLE ONLY public.order_products DROP CONSTRAINT order_products_product_id_foreign;
ALTER TABLE ONLY public.mute_stories DROP CONSTRAINT mute_stories_user_id_foreign;
ALTER TABLE ONLY public.mute_stories DROP CONSTRAINT mute_stories_mute_user_id_foreign;
ALTER TABLE ONLY public.message_privacies DROP CONSTRAINT message_privacies_user_id_foreign;
ALTER TABLE ONLY public.menu_items DROP CONSTRAINT menu_items_menu_item_type_id_foreign;
ALTER TABLE ONLY public.menu_items DROP CONSTRAINT menu_items_menu_id_foreign;
ALTER TABLE ONLY public.hide_stories DROP CONSTRAINT hide_stories_user_id_foreign;
ALTER TABLE ONLY public.hide_stories DROP CONSTRAINT hide_stories_hidden_user_id_foreign;
ALTER TABLE ONLY public.hide_posts DROP CONSTRAINT hide_posts_user_id_foreign;
ALTER TABLE ONLY public.hide_posts DROP CONSTRAINT hide_posts_post_id_foreign;
ALTER TABLE ONLY public.food_product_combos DROP CONSTRAINT food_product_combos_food_product_id_foreign;
ALTER TABLE ONLY public.food_product_combos DROP CONSTRAINT food_product_combos_food_heading_id_foreign;
ALTER TABLE ONLY public.food_product_combo_items DROP CONSTRAINT food_product_combo_items_food_product_combo_id_foreign;
ALTER TABLE ONLY public.food_product_combo_items DROP CONSTRAINT food_product_combo_items_food_item_id_foreign;
ALTER TABLE ONLY public.food_menu_products DROP CONSTRAINT food_menu_products_food_product_id_foreign;
ALTER TABLE ONLY public.food_category_products DROP CONSTRAINT food_category_products_food_product_id_foreign;
ALTER TABLE ONLY public.food_category_products DROP CONSTRAINT food_category_products_food_category_id_foreign;
ALTER TABLE ONLY public.designations DROP CONSTRAINT designations_user_id_foreign;
ALTER TABLE ONLY public.comment_taged_users DROP CONSTRAINT comment_taged_users_user_id_foreign;
ALTER TABLE ONLY public.comment_taged_users DROP CONSTRAINT comment_taged_users_comment_id_foreign;
ALTER TABLE ONLY public.comment_likes DROP CONSTRAINT comment_likes_user_id_foreign;
ALTER TABLE ONLY public.comment_likes DROP CONSTRAINT comment_likes_comment_id_foreign;
ALTER TABLE ONLY public.block_users DROP CONSTRAINT block_users_user_id_foreign;
ALTER TABLE ONLY public.block_users DROP CONSTRAINT block_users_blocked_user_id_foreign;
ALTER TABLE ONLY public.bank_details DROP CONSTRAINT bank_details_user_id_foreign;
DROP INDEX public.user_user_id;
DROP INDEX public.user_designation_id;
DROP INDEX public.personal_access_tokens_tokenable_type_tokenable_id_index;
DROP INDEX public.password_resets_email_index;
DROP INDEX public.man_vendor_id;
DROP INDEX public.designation_id;
DROP INDEX public.des_user_id;
ALTER TABLE ONLY public.wholesale_orders DROP CONSTRAINT wholesale_orders_pkey;
ALTER TABLE ONLY public.wholesale_order_items DROP CONSTRAINT wholesale_order_items_pkey;
ALTER TABLE ONLY public.websockets_statistics_entries DROP CONSTRAINT websockets_statistics_entries_pkey;
ALTER TABLE ONLY public.wallet_payment_report DROP CONSTRAINT wallet_payment_report_pkey;
ALTER TABLE ONLY public.wallet_histories DROP CONSTRAINT wallet_histories_pkey;
ALTER TABLE ONLY public.videos DROP CONSTRAINT videos_pkey;
ALTER TABLE ONLY public.vendor_service_timings DROP CONSTRAINT vendor_service_timings_pkey;
ALTER TABLE ONLY public.vendor_holiday_dates DROP CONSTRAINT vendor_holiday_dates_pkey;
ALTER TABLE ONLY public.vendor_details DROP CONSTRAINT vendor_details_pkey;
ALTER TABLE ONLY public.users_role DROP CONSTRAINT users_role_pkey;
ALTER TABLE ONLY public.users DROP CONSTRAINT users_pkey;
ALTER TABLE ONLY public.user_vehicle DROP CONSTRAINT user_vehicle_pkey;
ALTER TABLE ONLY public.user_reports DROP CONSTRAINT user_reports_pkey;
ALTER TABLE ONLY public.user_profile_view_insights DROP CONSTRAINT user_profile_view_insights_pkey;
ALTER TABLE ONLY public.user_privileges DROP CONSTRAINT user_privileges_pkey;
ALTER TABLE ONLY public.user_locations DROP CONSTRAINT user_locations_pkey;
ALTER TABLE ONLY public.user_follows DROP CONSTRAINT user_follows_pkey;
ALTER TABLE ONLY public.user_favorites DROP CONSTRAINT user_favorites_pkey;
ALTER TABLE ONLY public.user_address DROP CONSTRAINT user_address_pkey;
ALTER TABLE ONLY public.temp_users DROP CONSTRAINT temp_users_pkey;
ALTER TABLE ONLY public.temp_users DROP CONSTRAINT temp_users_phone_unique;
ALTER TABLE ONLY public.temp_orders DROP CONSTRAINT temp_orders_pkey;
ALTER TABLE ONLY public.temp_order_products DROP CONSTRAINT temp_order_products_pkey;
ALTER TABLE ONLY public.story_views DROP CONSTRAINT story_views_pkey;
ALTER TABLE ONLY public.story_reports DROP CONSTRAINT story_reports_pkey;
ALTER TABLE ONLY public.story_mentions DROP CONSTRAINT story_mentions_pkey;
ALTER TABLE ONLY public.story_likes DROP CONSTRAINT story_likes_pkey;
ALTER TABLE ONLY public.stories DROP CONSTRAINT stories_pkey;
ALTER TABLE ONLY public.stores DROP CONSTRAINT stores_pkey;
ALTER TABLE ONLY public.store_type DROP CONSTRAINT store_type_pkey;
ALTER TABLE ONLY public.store_managers_types DROP CONSTRAINT store_managers_types_pkey;
ALTER TABLE ONLY public.store_likes DROP CONSTRAINT store_likes_pkey;
ALTER TABLE ONLY public.store_images DROP CONSTRAINT store_images_pkey;
ALTER TABLE ONLY public.states DROP CONSTRAINT states_pkey;
ALTER TABLE ONLY public.species DROP CONSTRAINT species_pkey;
ALTER TABLE ONLY public.skin_colors DROP CONSTRAINT skin_colors_pkey;
ALTER TABLE ONLY public.settings DROP CONSTRAINT settings_pkey;
ALTER TABLE ONLY public.services DROP CONSTRAINT services_pkey;
ALTER TABLE ONLY public.service_requests DROP CONSTRAINT service_requests_pkey;
ALTER TABLE ONLY public.service_request_status_descriptions DROP CONSTRAINT service_request_status_descriptions_pkey;
ALTER TABLE ONLY public.service_request_images DROP CONSTRAINT service_request_images_pkey;
ALTER TABLE ONLY public.service_quotes DROP CONSTRAINT service_quotes_pkey;
ALTER TABLE ONLY public.service_pets DROP CONSTRAINT service_pets_pkey;
ALTER TABLE ONLY public.service_foods DROP CONSTRAINT service_foods_pkey;
ALTER TABLE ONLY public.room_types DROP CONSTRAINT room_types_pkey;
ALTER TABLE ONLY public.public_business_infos DROP CONSTRAINT public_business_infos_pkey;
ALTER TABLE ONLY public.profile_bios DROP CONSTRAINT profile_bios_pkey;
ALTER TABLE ONLY public.products DROP CONSTRAINT products_pkey;
ALTER TABLE ONLY public.product_variations DROP CONSTRAINT product_variations_pkey;
ALTER TABLE ONLY public.product_temp_image DROP CONSTRAINT product_temp_image_pkey;
ALTER TABLE ONLY public.product_specifications DROP CONSTRAINT product_specifications_pkey;
ALTER TABLE ONLY public.product_selected_attributes DROP CONSTRAINT product_selected_attributes_pkey;
ALTER TABLE ONLY public.product_selected_attribute_list DROP CONSTRAINT product_selected_attribute_list_pkey;
ALTER TABLE ONLY public.product DROP CONSTRAINT product_pkey;
ALTER TABLE ONLY public.product_likes DROP CONSTRAINT product_likes_pkey;
ALTER TABLE ONLY public.product_images DROP CONSTRAINT product_images_pkey;
ALTER TABLE ONLY public.product_docs DROP CONSTRAINT product_docs_pkey;
ALTER TABLE ONLY public.product_category DROP CONSTRAINT product_category_pkey;
ALTER TABLE ONLY public.product_attribute_values DROP CONSTRAINT product_attribute_values_pkey;
ALTER TABLE ONLY public.product_attribute DROP CONSTRAINT product_attribute_pkey;
ALTER TABLE ONLY public.posts DROP CONSTRAINT posts_pkey;
ALTER TABLE ONLY public.post_view_insights DROP CONSTRAINT post_view_insights_pkey;
ALTER TABLE ONLY public.post_users DROP CONSTRAINT post_users_pkey;
ALTER TABLE ONLY public.post_saves DROP CONSTRAINT post_saves_pkey;
ALTER TABLE ONLY public.post_reports DROP CONSTRAINT post_reports_pkey;
ALTER TABLE ONLY public.post_likes DROP CONSTRAINT post_likes_pkey;
ALTER TABLE ONLY public.post_files DROP CONSTRAINT post_files_pkey;
ALTER TABLE ONLY public.post_comments DROP CONSTRAINT post_comments_pkey;
ALTER TABLE ONLY public.playtime_staffs DROP CONSTRAINT playtime_staffs_pkey;
ALTER TABLE ONLY public.photos DROP CONSTRAINT photos_pkey;
ALTER TABLE ONLY public.personal_access_tokens DROP CONSTRAINT personal_access_tokens_token_unique;
ALTER TABLE ONLY public.personal_access_tokens DROP CONSTRAINT personal_access_tokens_pkey;
ALTER TABLE ONLY public.payment_report DROP CONSTRAINT payment_report_pkey;
ALTER TABLE ONLY public.orders DROP CONSTRAINT orders_pkey;
ALTER TABLE ONLY public.order_status_histroys DROP CONSTRAINT order_status_histroys_pkey;
ALTER TABLE ONLY public.order_products DROP CONSTRAINT order_products_pkey;
ALTER TABLE ONLY public.nottification_tracks DROP CONSTRAINT nottification_tracks_pkey;
ALTER TABLE ONLY public.notifications DROP CONSTRAINT notifications_pkey;
ALTER TABLE ONLY public.my_pets_sharers DROP CONSTRAINT my_pets_sharers_pkey;
ALTER TABLE ONLY public.my_pets DROP CONSTRAINT my_pets_pkey;
ALTER TABLE ONLY public.my_moda DROP CONSTRAINT my_moda_pkey;
ALTER TABLE ONLY public.my_moda_items DROP CONSTRAINT my_moda_items_pkey;
ALTER TABLE ONLY public.mute_stories DROP CONSTRAINT mute_stories_pkey;
ALTER TABLE ONLY public.moda_sub_categories DROP CONSTRAINT moda_sub_categories_pkey;
ALTER TABLE ONLY public.moda_main_categories DROP CONSTRAINT moda_main_categories_pkey;
ALTER TABLE ONLY public.migrations DROP CONSTRAINT migrations_pkey;
ALTER TABLE ONLY public.message_privacies DROP CONSTRAINT message_privacies_pkey;
ALTER TABLE ONLY public.menus DROP CONSTRAINT menus_pkey;
ALTER TABLE ONLY public.menu_items DROP CONSTRAINT menu_items_pkey;
ALTER TABLE ONLY public.menu_item_types DROP CONSTRAINT menu_item_types_pkey;
ALTER TABLE ONLY public.insurance_providers DROP CONSTRAINT insurance_providers_pkey;
ALTER TABLE ONLY public.industry_types DROP CONSTRAINT industry_types_pkey;
ALTER TABLE ONLY public.hide_stories DROP CONSTRAINT hide_stories_pkey;
ALTER TABLE ONLY public.hide_posts DROP CONSTRAINT hide_posts_pkey;
ALTER TABLE ONLY public.help DROP CONSTRAINT help_pkey;
ALTER TABLE ONLY public.hash_tags DROP CONSTRAINT hash_tags_pkey;
ALTER TABLE ONLY public.hair_colors DROP CONSTRAINT hair_colors_pkey;
ALTER TABLE ONLY public.grooming_types DROP CONSTRAINT grooming_types_pkey;
ALTER TABLE ONLY public.groomers DROP CONSTRAINT groomers_pkey;
ALTER TABLE ONLY public.groomer_calenders DROP CONSTRAINT groomer_calenders_pkey;
ALTER TABLE ONLY public.groomer_calender_temps DROP CONSTRAINT groomer_calender_temps_pkey;
ALTER TABLE ONLY public.foods DROP CONSTRAINT foods_pkey;
ALTER TABLE ONLY public.food_products DROP CONSTRAINT food_products_pkey;
ALTER TABLE ONLY public.food_product_combos DROP CONSTRAINT food_product_combos_pkey;
ALTER TABLE ONLY public.food_product_combo_items DROP CONSTRAINT food_product_combo_items_pkey;
ALTER TABLE ONLY public.food_menu_products DROP CONSTRAINT food_menu_products_pkey;
ALTER TABLE ONLY public.food_items DROP CONSTRAINT food_items_pkey;
ALTER TABLE ONLY public.food_headings DROP CONSTRAINT food_headings_pkey;
ALTER TABLE ONLY public.food_category_products DROP CONSTRAINT food_category_products_pkey;
ALTER TABLE ONLY public.food_categories DROP CONSTRAINT food_categories_pkey;
ALTER TABLE ONLY public.feeding_schedules DROP CONSTRAINT feeding_schedules_pkey;
ALTER TABLE ONLY public.favourite_modas DROP CONSTRAINT favourite_modas_pkey;
ALTER TABLE ONLY public.favourite_moda_items DROP CONSTRAINT favourite_moda_items_pkey;
ALTER TABLE ONLY public.faq DROP CONSTRAINT faq_pkey;
ALTER TABLE ONLY public.failed_jobs DROP CONSTRAINT failed_jobs_uuid_unique;
ALTER TABLE ONLY public.failed_jobs DROP CONSTRAINT failed_jobs_pkey;
ALTER TABLE ONLY public.doggy_play_time_temp_bookings DROP CONSTRAINT doggy_play_time_temp_bookings_pkey;
ALTER TABLE ONLY public.doggy_play_time_dates DROP CONSTRAINT doggy_play_time_dates_pkey;
ALTER TABLE ONLY public.doctors DROP CONSTRAINT doctors_pkey;
ALTER TABLE ONLY public.doctor_calenders DROP CONSTRAINT doctor_calenders_pkey;
ALTER TABLE ONLY public.doctor_calender_temps DROP CONSTRAINT doctor_calender_temps_pkey;
ALTER TABLE ONLY public.designations DROP CONSTRAINT designations_pkey;
ALTER TABLE ONLY public.deligates DROP CONSTRAINT deligates_pkey;
ALTER TABLE ONLY public.coupon_products DROP CONSTRAINT coupon_products_pkey;
ALTER TABLE ONLY public.coupon DROP CONSTRAINT coupon_pkey;
ALTER TABLE ONLY public.coupon_histories DROP CONSTRAINT coupon_histories_pkey;
ALTER TABLE ONLY public.coupon_category DROP CONSTRAINT coupon_category_pkey;
ALTER TABLE ONLY public.country DROP CONSTRAINT country_pkey;
ALTER TABLE ONLY public.contact_us_settings DROP CONSTRAINT contact_us_settings_pkey;
ALTER TABLE ONLY public.contact_us DROP CONSTRAINT contact_us_pkey;
ALTER TABLE ONLY public.comment_taged_users DROP CONSTRAINT comment_taged_users_pkey;
ALTER TABLE ONLY public.comment_likes DROP CONSTRAINT comment_likes_pkey;
ALTER TABLE ONLY public.cities DROP CONSTRAINT cities_pkey;
ALTER TABLE ONLY public.category DROP CONSTRAINT category_pkey;
ALTER TABLE ONLY public.cart DROP CONSTRAINT cart_pkey;
ALTER TABLE ONLY public.cart_food DROP CONSTRAINT cart_food_pkey;
ALTER TABLE ONLY public.breeds DROP CONSTRAINT breeds_pkey;
ALTER TABLE ONLY public.brand DROP CONSTRAINT brand_pkey;
ALTER TABLE ONLY public.block_users DROP CONSTRAINT block_users_pkey;
ALTER TABLE ONLY public.bank DROP CONSTRAINT bank_pkey;
ALTER TABLE ONLY public.bank_details DROP CONSTRAINT bank_details_pkey;
ALTER TABLE ONLY public.bank_code_types DROP CONSTRAINT bank_code_types_pkey;
ALTER TABLE ONLY public.bad_words DROP CONSTRAINT bad_words_pkey;
ALTER TABLE ONLY public.attributes DROP CONSTRAINT attributes_pkey;
ALTER TABLE ONLY public.attribute_values DROP CONSTRAINT attribute_values_pkey;
ALTER TABLE ONLY public.attribute_type DROP CONSTRAINT attribute_type_pkey;
ALTER TABLE ONLY public.articles DROP CONSTRAINT articles_pkey;
ALTER TABLE ONLY public.appointment_types DROP CONSTRAINT appointment_types_pkey;
ALTER TABLE ONLY public.appointment_times DROP CONSTRAINT appointment_times_pkey;
ALTER TABLE ONLY public.app_banners DROP CONSTRAINT app_banners_pkey;
ALTER TABLE ONLY public.amount_type DROP CONSTRAINT amount_type_pkey;
ALTER TABLE ONLY public.admin_designation DROP CONSTRAINT admin_designation_pkey;
ALTER TABLE ONLY public.activity_type DROP CONSTRAINT activity_type_pkey;
ALTER TABLE ONLY public.account_type DROP CONSTRAINT account_type_pkey;
ALTER TABLE public.wholesale_orders ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.wholesale_order_items ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.websockets_statistics_entries ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.wallet_payment_report ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.wallet_histories ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.videos ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.vendor_service_timings ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.vendor_holiday_dates ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.vendor_details ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.users_role ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.user_vehicle ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.user_reports ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.user_profile_view_insights ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.user_privileges ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.user_locations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.user_follows ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.user_favorites ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.user_address ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.temp_users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.temp_orders ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.temp_order_products ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.story_views ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.story_reports ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.story_mentions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.story_likes ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.stories ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.stores ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.store_type ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.store_managers_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.store_likes ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.store_images ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.states ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.species ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.skin_colors ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.settings ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.services ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.service_requests ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.service_request_status_descriptions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.service_request_images ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.service_quotes ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.service_pets ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.service_foods ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.room_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.public_business_infos ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.profile_bios ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.products ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.product_variations ALTER COLUMN product_variations_id DROP DEFAULT;
ALTER TABLE public.product_temp_image ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.product_specifications ALTER COLUMN prod_spec_id DROP DEFAULT;
ALTER TABLE public.product_selected_attributes ALTER COLUMN product_selected_attributes_id DROP DEFAULT;
ALTER TABLE public.product_selected_attribute_list ALTER COLUMN product_attribute_id DROP DEFAULT;
ALTER TABLE public.product_likes ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.product_images ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.product_docs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.product_category ALTER COLUMN product_category_id DROP DEFAULT;
ALTER TABLE public.product_attribute_values ALTER COLUMN attribute_values_id DROP DEFAULT;
ALTER TABLE public.product_attribute ALTER COLUMN attribute_id DROP DEFAULT;
ALTER TABLE public.product ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.posts ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.post_view_insights ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.post_users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.post_saves ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.post_reports ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.post_likes ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.post_files ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.post_comments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.playtime_staffs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.photos ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.personal_access_tokens ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.payment_report ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.orders ALTER COLUMN order_id DROP DEFAULT;
ALTER TABLE public.order_status_histroys ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.order_products ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.nottification_tracks ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.notifications ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.my_pets_sharers ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.my_pets ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.my_moda_items ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.my_moda ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.mute_stories ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.moda_sub_categories ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.moda_main_categories ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.migrations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.message_privacies ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.menus ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.menu_items ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.menu_item_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.insurance_providers ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.industry_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.hide_stories ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.hide_posts ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.help ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.hash_tags ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.hair_colors ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.grooming_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.groomers ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.groomer_calenders ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.groomer_calender_temps ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.foods ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.food_products ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.food_product_combos ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.food_product_combo_items ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.food_menu_products ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.food_items ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.food_headings ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.food_category_products ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.food_categories ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.feeding_schedules ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.favourite_modas ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.favourite_moda_items ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.faq ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.failed_jobs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.doggy_play_time_temp_bookings ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.doggy_play_time_dates ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.doctors ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.doctor_calenders ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.doctor_calender_temps ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.designations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.deligates ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.coupon_products ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.coupon_histories ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.coupon_category ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.coupon ALTER COLUMN coupon_id DROP DEFAULT;
ALTER TABLE public.country ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.contact_us_settings ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.contact_us ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.comment_taged_users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.comment_likes ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.cities ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.category ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.cart_food ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.cart ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.breeds ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.brand ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.block_users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.bank_details ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.bank_code_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.bank ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.bad_words ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.attributes ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.attribute_values ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.attribute_type ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.articles ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.appointment_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.appointment_times ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.app_banners ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.amount_type ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.admin_designation ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.activity_type ALTER COLUMN id DROP DEFAULT;
ALTER TABLE public.account_type ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE public.wholesale_orders_id_seq;
DROP TABLE public.wholesale_orders;
DROP SEQUENCE public.wholesale_order_items_id_seq;
DROP TABLE public.wholesale_order_items;
DROP SEQUENCE public.websockets_statistics_entries_id_seq;
DROP TABLE public.websockets_statistics_entries;
DROP SEQUENCE public.wallet_payment_report_id_seq;
DROP TABLE public.wallet_payment_report;
DROP SEQUENCE public.wallet_histories_id_seq;
DROP TABLE public.wallet_histories;
DROP SEQUENCE public.videos_id_seq;
DROP TABLE public.videos;
DROP SEQUENCE public.vendor_service_timings_id_seq;
DROP TABLE public.vendor_service_timings;
DROP SEQUENCE public.vendor_holiday_dates_id_seq;
DROP TABLE public.vendor_holiday_dates;
DROP SEQUENCE public.vendor_details_id_seq;
DROP TABLE public.vendor_details;
DROP SEQUENCE public.users_role_id_seq;
DROP TABLE public.users_role;
DROP SEQUENCE public.users_id_seq;
DROP TABLE public.users;
DROP SEQUENCE public.user_vehicle_id_seq;
DROP TABLE public.user_vehicle;
DROP SEQUENCE public.user_reports_id_seq;
DROP TABLE public.user_reports;
DROP SEQUENCE public.user_profile_view_insights_id_seq;
DROP TABLE public.user_profile_view_insights;
DROP SEQUENCE public.user_privileges_id_seq;
DROP TABLE public.user_privileges;
DROP SEQUENCE public.user_locations_id_seq;
DROP TABLE public.user_locations;
DROP SEQUENCE public.user_follows_id_seq;
DROP TABLE public.user_follows;
DROP SEQUENCE public.user_favorites_id_seq;
DROP TABLE public.user_favorites;
DROP SEQUENCE public.user_address_id_seq;
DROP TABLE public.user_address;
DROP SEQUENCE public.temp_users_id_seq;
DROP TABLE public.temp_users;
DROP SEQUENCE public.temp_orders_id_seq;
DROP TABLE public.temp_orders;
DROP SEQUENCE public.temp_order_products_id_seq;
DROP TABLE public.temp_order_products;
DROP SEQUENCE public.story_views_id_seq;
DROP TABLE public.story_views;
DROP SEQUENCE public.story_reports_id_seq;
DROP TABLE public.story_reports;
DROP SEQUENCE public.story_mentions_id_seq;
DROP TABLE public.story_mentions;
DROP SEQUENCE public.story_likes_id_seq;
DROP TABLE public.story_likes;
DROP SEQUENCE public.stories_id_seq;
DROP TABLE public.stories;
DROP SEQUENCE public.stores_id_seq;
DROP TABLE public.stores;
DROP SEQUENCE public.store_type_id_seq;
DROP TABLE public.store_type;
DROP SEQUENCE public.store_managers_types_id_seq;
DROP TABLE public.store_managers_types;
DROP SEQUENCE public.store_likes_id_seq;
DROP TABLE public.store_likes;
DROP SEQUENCE public.store_images_id_seq;
DROP TABLE public.store_images;
DROP SEQUENCE public.states_id_seq;
DROP TABLE public.states;
DROP SEQUENCE public.species_id_seq;
DROP TABLE public.species;
DROP SEQUENCE public.skin_colors_id_seq;
DROP TABLE public.skin_colors;
DROP SEQUENCE public.settings_id_seq;
DROP TABLE public.settings;
DROP SEQUENCE public.services_id_seq;
DROP TABLE public.services;
DROP SEQUENCE public.service_requests_id_seq;
DROP TABLE public.service_requests;
DROP SEQUENCE public.service_request_status_descriptions_id_seq;
DROP TABLE public.service_request_status_descriptions;
DROP SEQUENCE public.service_request_images_id_seq;
DROP TABLE public.service_request_images;
DROP SEQUENCE public.service_quotes_id_seq;
DROP TABLE public.service_quotes;
DROP SEQUENCE public.service_pets_id_seq;
DROP TABLE public.service_pets;
DROP SEQUENCE public.service_foods_id_seq;
DROP TABLE public.service_foods;
DROP SEQUENCE public.room_types_id_seq;
DROP TABLE public.room_types;
DROP SEQUENCE public.public_business_infos_id_seq;
DROP TABLE public.public_business_infos;
DROP SEQUENCE public.profile_bios_id_seq;
DROP TABLE public.profile_bios;
DROP SEQUENCE public.products_id_seq;
DROP TABLE public.products;
DROP SEQUENCE public.product_variations_product_variations_id_seq;
DROP TABLE public.product_variations;
DROP SEQUENCE public.product_temp_image_id_seq;
DROP TABLE public.product_temp_image;
DROP SEQUENCE public.product_specifications_prod_spec_id_seq;
DROP TABLE public.product_specifications;
DROP SEQUENCE public.product_selected_attributes_product_selected_attributes_id_seq;
DROP TABLE public.product_selected_attributes;
DROP SEQUENCE public.product_selected_attribute_list_product_attribute_id_seq;
DROP TABLE public.product_selected_attribute_list;
DROP SEQUENCE public.product_likes_id_seq;
DROP TABLE public.product_likes;
DROP SEQUENCE public.product_images_id_seq;
DROP TABLE public.product_images;
DROP SEQUENCE public.product_id_seq;
DROP SEQUENCE public.product_docs_id_seq;
DROP TABLE public.product_docs;
DROP SEQUENCE public.product_category_product_category_id_seq;
DROP TABLE public.product_category;
DROP SEQUENCE public.product_attribute_values_attribute_values_id_seq;
DROP TABLE public.product_attribute_values;
DROP SEQUENCE public.product_attribute_attribute_id_seq;
DROP TABLE public.product_attribute;
DROP TABLE public.product;
DROP SEQUENCE public.posts_id_seq;
DROP TABLE public.posts;
DROP SEQUENCE public.post_view_insights_id_seq;
DROP TABLE public.post_view_insights;
DROP SEQUENCE public.post_users_id_seq;
DROP TABLE public.post_users;
DROP SEQUENCE public.post_saves_id_seq;
DROP TABLE public.post_saves;
DROP SEQUENCE public.post_reports_id_seq;
DROP TABLE public.post_reports;
DROP SEQUENCE public.post_likes_id_seq;
DROP TABLE public.post_likes;
DROP SEQUENCE public.post_files_id_seq;
DROP TABLE public.post_files;
DROP SEQUENCE public.post_comments_id_seq;
DROP TABLE public.post_comments;
DROP SEQUENCE public.playtime_staffs_id_seq;
DROP TABLE public.playtime_staffs;
DROP SEQUENCE public.photos_id_seq;
DROP TABLE public.photos;
DROP SEQUENCE public.personal_access_tokens_id_seq;
DROP TABLE public.personal_access_tokens;
DROP SEQUENCE public.payment_report_id_seq;
DROP TABLE public.payment_report;
DROP TABLE public.password_resets;
DROP SEQUENCE public.orders_order_id_seq;
DROP TABLE public.orders;
DROP SEQUENCE public.order_status_histroys_id_seq;
DROP TABLE public.order_status_histroys;
DROP SEQUENCE public.order_products_id_seq;
DROP TABLE public.order_products;
DROP SEQUENCE public.nottification_tracks_id_seq;
DROP TABLE public.nottification_tracks;
DROP SEQUENCE public.notifications_id_seq;
DROP TABLE public.notifications;
DROP SEQUENCE public.my_pets_sharers_id_seq;
DROP TABLE public.my_pets_sharers;
DROP SEQUENCE public.my_pets_id_seq;
DROP TABLE public.my_pets;
DROP SEQUENCE public.my_moda_items_id_seq;
DROP TABLE public.my_moda_items;
DROP SEQUENCE public.my_moda_id_seq;
DROP TABLE public.my_moda;
DROP SEQUENCE public.mute_stories_id_seq;
DROP TABLE public.mute_stories;
DROP SEQUENCE public.moda_sub_categories_id_seq;
DROP TABLE public.moda_sub_categories;
DROP SEQUENCE public.moda_main_categories_id_seq;
DROP TABLE public.moda_main_categories;
DROP SEQUENCE public.migrations_id_seq;
DROP TABLE public.migrations;
DROP SEQUENCE public.message_privacies_id_seq;
DROP TABLE public.message_privacies;
DROP SEQUENCE public.menus_id_seq;
DROP TABLE public.menus;
DROP SEQUENCE public.menu_items_id_seq;
DROP TABLE public.menu_items;
DROP SEQUENCE public.menu_item_types_id_seq;
DROP TABLE public.menu_item_types;
DROP SEQUENCE public.insurance_providers_id_seq;
DROP TABLE public.insurance_providers;
DROP SEQUENCE public.industry_types_id_seq;
DROP TABLE public.industry_types;
DROP SEQUENCE public.hide_stories_id_seq;
DROP TABLE public.hide_stories;
DROP SEQUENCE public.hide_posts_id_seq;
DROP TABLE public.hide_posts;
DROP SEQUENCE public.help_id_seq;
DROP TABLE public.help;
DROP SEQUENCE public.hash_tags_id_seq;
DROP TABLE public.hash_tags;
DROP SEQUENCE public.hair_colors_id_seq;
DROP TABLE public.hair_colors;
DROP SEQUENCE public.grooming_types_id_seq;
DROP TABLE public.grooming_types;
DROP SEQUENCE public.groomers_id_seq;
DROP TABLE public.groomers;
DROP SEQUENCE public.groomer_calenders_id_seq;
DROP TABLE public.groomer_calenders;
DROP SEQUENCE public.groomer_calender_temps_id_seq;
DROP TABLE public.groomer_calender_temps;
DROP SEQUENCE public.foods_id_seq;
DROP TABLE public.foods;
DROP SEQUENCE public.food_products_id_seq;
DROP TABLE public.food_products;
DROP SEQUENCE public.food_product_combos_id_seq;
DROP TABLE public.food_product_combos;
DROP SEQUENCE public.food_product_combo_items_id_seq;
DROP TABLE public.food_product_combo_items;
DROP SEQUENCE public.food_menu_products_id_seq;
DROP TABLE public.food_menu_products;
DROP SEQUENCE public.food_items_id_seq;
DROP TABLE public.food_items;
DROP SEQUENCE public.food_headings_id_seq;
DROP TABLE public.food_headings;
DROP SEQUENCE public.food_category_products_id_seq;
DROP TABLE public.food_category_products;
DROP SEQUENCE public.food_categories_id_seq;
DROP TABLE public.food_categories;
DROP SEQUENCE public.feeding_schedules_id_seq;
DROP TABLE public.feeding_schedules;
DROP SEQUENCE public.favourite_modas_id_seq;
DROP TABLE public.favourite_modas;
DROP SEQUENCE public.favourite_moda_items_id_seq;
DROP TABLE public.favourite_moda_items;
DROP SEQUENCE public.faq_id_seq;
DROP TABLE public.faq;
DROP SEQUENCE public.failed_jobs_id_seq;
DROP TABLE public.failed_jobs;
DROP SEQUENCE public.doggy_play_time_temp_bookings_id_seq;
DROP TABLE public.doggy_play_time_temp_bookings;
DROP SEQUENCE public.doggy_play_time_dates_id_seq;
DROP TABLE public.doggy_play_time_dates;
DROP SEQUENCE public.doctors_id_seq;
DROP TABLE public.doctors;
DROP SEQUENCE public.doctor_calenders_id_seq;
DROP TABLE public.doctor_calenders;
DROP SEQUENCE public.doctor_calender_temps_id_seq;
DROP TABLE public.doctor_calender_temps;
DROP SEQUENCE public.designations_id_seq;
DROP TABLE public.designations;
DROP SEQUENCE public.deligates_id_seq;
DROP TABLE public.deligates;
DROP SEQUENCE public.coupon_products_id_seq;
DROP TABLE public.coupon_products;
DROP SEQUENCE public.coupon_histories_id_seq;
DROP TABLE public.coupon_histories;
DROP SEQUENCE public.coupon_coupon_id_seq;
DROP SEQUENCE public.coupon_category_id_seq;
DROP TABLE public.coupon_category;
DROP TABLE public.coupon;
DROP SEQUENCE public.country_id_seq;
DROP TABLE public.country;
DROP SEQUENCE public.contact_us_settings_id_seq;
DROP TABLE public.contact_us_settings;
DROP SEQUENCE public.contact_us_id_seq;
DROP TABLE public.contact_us;
DROP SEQUENCE public.comment_taged_users_id_seq;
DROP TABLE public.comment_taged_users;
DROP SEQUENCE public.comment_likes_id_seq;
DROP TABLE public.comment_likes;
DROP SEQUENCE public.cities_id_seq;
DROP TABLE public.cities;
DROP SEQUENCE public.category_id_seq;
DROP TABLE public.category;
DROP SEQUENCE public.cart_id_seq;
DROP SEQUENCE public.cart_food_id_seq;
DROP TABLE public.cart_food;
DROP TABLE public.cart;
DROP SEQUENCE public.breeds_id_seq;
DROP TABLE public.breeds;
DROP SEQUENCE public.brand_id_seq;
DROP TABLE public.brand;
DROP SEQUENCE public.block_users_id_seq;
DROP TABLE public.block_users;
DROP SEQUENCE public.bank_id_seq;
DROP SEQUENCE public.bank_details_id_seq;
DROP TABLE public.bank_details;
DROP SEQUENCE public.bank_code_types_id_seq;
DROP TABLE public.bank_code_types;
DROP TABLE public.bank;
DROP SEQUENCE public.bad_words_id_seq;
DROP TABLE public.bad_words;
DROP SEQUENCE public.attributes_id_seq;
DROP TABLE public.attributes;
DROP SEQUENCE public.attribute_values_id_seq;
DROP TABLE public.attribute_values;
DROP SEQUENCE public.attribute_type_id_seq;
DROP TABLE public.attribute_type;
DROP SEQUENCE public.articles_id_seq;
DROP TABLE public.articles;
DROP SEQUENCE public.appointment_types_id_seq;
DROP TABLE public.appointment_types;
DROP SEQUENCE public.appointment_times_id_seq;
DROP TABLE public.appointment_times;
DROP SEQUENCE public.app_banners_id_seq;
DROP TABLE public.app_banners;
DROP SEQUENCE public.amount_type_id_seq;
DROP TABLE public.amount_type;
DROP SEQUENCE public.admin_designation_id_seq;
DROP TABLE public.admin_designation;
DROP SEQUENCE public.activity_type_id_seq;
DROP TABLE public.activity_type;
DROP SEQUENCE public.account_type_id_seq;
DROP TABLE public.account_type;
-- *not* dropping schema, since initdb creates it
--
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: account_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.account_type (
    id bigint NOT NULL,
    name character varying(600),
    description character varying(600),
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.account_type OWNER TO postgres;

--
-- Name: account_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.account_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.account_type_id_seq OWNER TO postgres;

--
-- Name: account_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.account_type_id_seq OWNED BY public.account_type.id;


--
-- Name: activity_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.activity_type (
    id bigint NOT NULL,
    name character varying(600),
    description character varying(600),
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    account_id integer
);


ALTER TABLE public.activity_type OWNER TO postgres;

--
-- Name: activity_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.activity_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.activity_type_id_seq OWNER TO postgres;

--
-- Name: activity_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.activity_type_id_seq OWNED BY public.activity_type.id;


--
-- Name: admin_designation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admin_designation (
    id bigint NOT NULL,
    name character varying(600) NOT NULL,
    is_deletd integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.admin_designation OWNER TO postgres;

--
-- Name: admin_designation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.admin_designation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_designation_id_seq OWNER TO postgres;

--
-- Name: admin_designation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.admin_designation_id_seq OWNED BY public.admin_designation.id;


--
-- Name: amount_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.amount_type (
    id bigint NOT NULL,
    name character varying(600) NOT NULL
);


ALTER TABLE public.amount_type OWNER TO postgres;

--
-- Name: amount_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.amount_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.amount_type_id_seq OWNER TO postgres;

--
-- Name: amount_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.amount_type_id_seq OWNED BY public.amount_type.id;


--
-- Name: app_banners; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.app_banners (
    id bigint NOT NULL,
    banner_title character varying(600),
    banner_image character varying(600),
    active integer DEFAULT 1,
    created_by integer DEFAULT 0,
    updated_by integer DEFAULT 0,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    category_id integer DEFAULT 0,
    product_id integer DEFAULT 0
);


ALTER TABLE public.app_banners OWNER TO postgres;

--
-- Name: app_banners_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.app_banners_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.app_banners_id_seq OWNER TO postgres;

--
-- Name: app_banners_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.app_banners_id_seq OWNED BY public.app_banners.id;


--
-- Name: appointment_times; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.appointment_times (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    minutes_required integer NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.appointment_times OWNER TO postgres;

--
-- Name: appointment_times_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.appointment_times_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.appointment_times_id_seq OWNER TO postgres;

--
-- Name: appointment_times_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.appointment_times_id_seq OWNED BY public.appointment_times.id;


--
-- Name: appointment_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.appointment_types (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.appointment_types OWNER TO postgres;

--
-- Name: appointment_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.appointment_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.appointment_types_id_seq OWNER TO postgres;

--
-- Name: appointment_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.appointment_types_id_seq OWNED BY public.appointment_types.id;


--
-- Name: articles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.articles (
    id bigint NOT NULL,
    title_en character varying(255),
    title_ar character varying(255),
    status integer DEFAULT 1 NOT NULL,
    desc_en text,
    desc_ar text,
    meta_title text,
    meta_keyword text,
    meta_description text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.articles OWNER TO postgres;

--
-- Name: articles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.articles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.articles_id_seq OWNER TO postgres;

--
-- Name: articles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.articles_id_seq OWNED BY public.articles.id;


--
-- Name: attribute_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attribute_type (
    id bigint NOT NULL,
    attribute_type_name character varying(255) NOT NULL,
    attribute_type_uid character varying(50) NOT NULL,
    attribute_type_status integer DEFAULT 1 NOT NULL
);


ALTER TABLE public.attribute_type OWNER TO postgres;

--
-- Name: attribute_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attribute_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.attribute_type_id_seq OWNER TO postgres;

--
-- Name: attribute_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attribute_type_id_seq OWNED BY public.attribute_type.id;


--
-- Name: attribute_values; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attribute_values (
    id bigint NOT NULL,
    attribute_id integer NOT NULL,
    attribute_values character varying(255) NOT NULL,
    attribute_value_in integer DEFAULT 1 NOT NULL,
    attribute_value_color character varying(30),
    deleted integer DEFAULT 0 NOT NULL,
    created_uid integer NOT NULL,
    updated_uid integer,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.attribute_values OWNER TO postgres;

--
-- Name: attribute_values_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attribute_values_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.attribute_values_id_seq OWNER TO postgres;

--
-- Name: attribute_values_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attribute_values_id_seq OWNED BY public.attribute_values.id;


--
-- Name: attributes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attributes (
    id bigint NOT NULL,
    attribute_name character varying(255) NOT NULL,
    active integer DEFAULT 1 NOT NULL,
    attribute_type integer NOT NULL,
    industry_type integer NOT NULL,
    company_id integer DEFAULT 0 NOT NULL,
    store_id integer DEFAULT 0 NOT NULL,
    is_common integer DEFAULT 1 NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_uid integer NOT NULL,
    updated_uid integer,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.attributes OWNER TO postgres;

--
-- Name: attributes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attributes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.attributes_id_seq OWNER TO postgres;

--
-- Name: attributes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attributes_id_seq OWNED BY public.attributes.id;


--
-- Name: bad_words; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bad_words (
    id bigint NOT NULL,
    word text NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.bad_words OWNER TO postgres;

--
-- Name: bad_words_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bad_words_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.bad_words_id_seq OWNER TO postgres;

--
-- Name: bad_words_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bad_words_id_seq OWNED BY public.bad_words.id;


--
-- Name: bank; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bank (
    id bigint NOT NULL,
    name character varying(600) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.bank OWNER TO postgres;

--
-- Name: bank_code_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bank_code_types (
    id bigint NOT NULL,
    name character varying(500),
    country_id integer DEFAULT 0 NOT NULL,
    active integer DEFAULT 0 NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.bank_code_types OWNER TO postgres;

--
-- Name: bank_code_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bank_code_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.bank_code_types_id_seq OWNER TO postgres;

--
-- Name: bank_code_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bank_code_types_id_seq OWNED BY public.bank_code_types.id;


--
-- Name: bank_details; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bank_details (
    id bigint NOT NULL,
    bank_name character varying(600),
    company_account character varying(600),
    code_type integer DEFAULT 0 NOT NULL,
    account_no character varying(600),
    branch_code character varying(300),
    branch_name character varying(300),
    bank_statement_doc character varying(600),
    credit_card_sta_doc character varying(600),
    country integer DEFAULT 0 NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    iban_code integer
);


ALTER TABLE public.bank_details OWNER TO postgres;

--
-- Name: bank_details_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bank_details_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.bank_details_id_seq OWNER TO postgres;

--
-- Name: bank_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bank_details_id_seq OWNED BY public.bank_details.id;


--
-- Name: bank_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bank_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.bank_id_seq OWNER TO postgres;

--
-- Name: bank_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bank_id_seq OWNED BY public.bank.id;


--
-- Name: block_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.block_users (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    blocked_user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.block_users OWNER TO postgres;

--
-- Name: block_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.block_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.block_users_id_seq OWNER TO postgres;

--
-- Name: block_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.block_users_id_seq OWNED BY public.block_users.id;


--
-- Name: brand; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.brand (
    id bigint NOT NULL,
    name character varying(600),
    industry_type integer DEFAULT 0 NOT NULL,
    image character varying(600),
    active integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.brand OWNER TO postgres;

--
-- Name: brand_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.brand_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.brand_id_seq OWNER TO postgres;

--
-- Name: brand_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.brand_id_seq OWNED BY public.brand.id;


--
-- Name: breeds; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.breeds (
    id bigint NOT NULL,
    name character varying(600) NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    species integer DEFAULT 0 NOT NULL,
    room_type_id integer DEFAULT 0 NOT NULL,
    appoint_time_id integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.breeds OWNER TO postgres;

--
-- Name: breeds_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.breeds_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.breeds_id_seq OWNER TO postgres;

--
-- Name: breeds_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.breeds_id_seq OWNED BY public.breeds.id;


--
-- Name: cart; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cart (
    id bigint NOT NULL,
    product_id integer NOT NULL,
    product_attribute_id integer NOT NULL,
    quantity integer NOT NULL,
    user_id integer DEFAULT 0 NOT NULL,
    store_id integer NOT NULL,
    device_cart_id character varying(500),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.cart OWNER TO postgres;

--
-- Name: cart_food; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cart_food (
    id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    user_id bigint DEFAULT '0'::bigint NOT NULL,
    store_id bigint NOT NULL,
    device_cart_id character varying(500),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.cart_food OWNER TO postgres;

--
-- Name: cart_food_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cart_food_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cart_food_id_seq OWNER TO postgres;

--
-- Name: cart_food_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cart_food_id_seq OWNED BY public.cart_food.id;


--
-- Name: cart_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cart_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cart_id_seq OWNER TO postgres;

--
-- Name: cart_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cart_id_seq OWNED BY public.cart.id;


--
-- Name: category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    image character varying(1500),
    banner_image character varying(1500),
    parent_id integer DEFAULT 0 NOT NULL,
    active integer DEFAULT 1 NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    created_uid integer NOT NULL,
    updated_uid integer,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    slug character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.category OWNER TO postgres;

--
-- Name: category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.category_id_seq OWNER TO postgres;

--
-- Name: category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.category_id_seq OWNED BY public.category.id;


--
-- Name: cities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cities (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    active smallint DEFAULT '1'::smallint NOT NULL,
    country_id integer NOT NULL,
    state_id integer NOT NULL,
    created_uid bigint,
    updated_uid bigint,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.cities OWNER TO postgres;

--
-- Name: cities_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cities_id_seq OWNER TO postgres;

--
-- Name: cities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cities_id_seq OWNED BY public.cities.id;


--
-- Name: comment_likes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comment_likes (
    id bigint NOT NULL,
    comment_id integer NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.comment_likes OWNER TO postgres;

--
-- Name: comment_likes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comment_likes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comment_likes_id_seq OWNER TO postgres;

--
-- Name: comment_likes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comment_likes_id_seq OWNED BY public.comment_likes.id;


--
-- Name: comment_taged_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comment_taged_users (
    id bigint NOT NULL,
    comment_id integer NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.comment_taged_users OWNER TO postgres;

--
-- Name: comment_taged_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comment_taged_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comment_taged_users_id_seq OWNER TO postgres;

--
-- Name: comment_taged_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comment_taged_users_id_seq OWNED BY public.comment_taged_users.id;


--
-- Name: contact_us; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.contact_us (
    id bigint NOT NULL,
    name character varying(400),
    email character varying(200),
    dial_code character varying(255),
    mobile character varying(255),
    message text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.contact_us OWNER TO postgres;

--
-- Name: contact_us_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.contact_us_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.contact_us_id_seq OWNER TO postgres;

--
-- Name: contact_us_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.contact_us_id_seq OWNED BY public.contact_us.id;


--
-- Name: contact_us_settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.contact_us_settings (
    id bigint NOT NULL,
    title_en character varying(300),
    title_ar character varying(300),
    email character varying(300),
    mobile character varying(50),
    desc_en text,
    desc_ar text,
    location text,
    latitude text,
    longitude text,
    twitter character varying(600),
    instagram character varying(600),
    facebook character varying(600),
    youtube character varying(600),
    linkedin character varying(600),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.contact_us_settings OWNER TO postgres;

--
-- Name: contact_us_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.contact_us_settings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.contact_us_settings_id_seq OWNER TO postgres;

--
-- Name: contact_us_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.contact_us_settings_id_seq OWNED BY public.contact_us_settings.id;


--
-- Name: country; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.country (
    id bigint NOT NULL,
    name character varying(1500) NOT NULL,
    prefix character varying(20) NOT NULL,
    dial_code character varying(100) NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted smallint DEFAULT '0'::smallint NOT NULL
);


ALTER TABLE public.country OWNER TO postgres;

--
-- Name: country_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.country_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.country_id_seq OWNER TO postgres;

--
-- Name: country_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.country_id_seq OWNED BY public.country.id;


--
-- Name: coupon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.coupon (
    coupon_id bigint NOT NULL,
    coupon_title character varying(600),
    coupon_description text,
    coupon_end_date timestamp(0) without time zone,
    coupon_amount double precision,
    coupon_minimum_spend double precision,
    coupon_maximum_spend double precision,
    coupon_usage_percoupon double precision,
    coupon_usage_perx double precision,
    coupon_usage_peruser double precision,
    coupon_created_date timestamp(0) without time zone,
    coupon_vender_id integer DEFAULT 0 NOT NULL,
    coupon_code character varying(100),
    coupon_status integer DEFAULT 0 NOT NULL,
    individual_use integer DEFAULT 0 NOT NULL,
    amount_type integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    applied_to integer DEFAULT 0 NOT NULL,
    start_date timestamp(0) without time zone,
    minimum_amount double precision
);


ALTER TABLE public.coupon OWNER TO postgres;

--
-- Name: coupon_category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.coupon_category (
    id bigint NOT NULL,
    coupon_id integer DEFAULT 0 NOT NULL,
    category_id integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.coupon_category OWNER TO postgres;

--
-- Name: coupon_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.coupon_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.coupon_category_id_seq OWNER TO postgres;

--
-- Name: coupon_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.coupon_category_id_seq OWNED BY public.coupon_category.id;


--
-- Name: coupon_coupon_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.coupon_coupon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.coupon_coupon_id_seq OWNER TO postgres;

--
-- Name: coupon_coupon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.coupon_coupon_id_seq OWNED BY public.coupon.coupon_id;


--
-- Name: coupon_histories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.coupon_histories (
    id bigint NOT NULL,
    order_id integer NOT NULL,
    coupon_id integer NOT NULL,
    user_id integer NOT NULL,
    coupon_code character varying(255) NOT NULL,
    discount double precision DEFAULT '0'::double precision NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.coupon_histories OWNER TO postgres;

--
-- Name: coupon_histories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.coupon_histories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.coupon_histories_id_seq OWNER TO postgres;

--
-- Name: coupon_histories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.coupon_histories_id_seq OWNED BY public.coupon_histories.id;


--
-- Name: coupon_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.coupon_products (
    id bigint NOT NULL,
    product_id integer NOT NULL,
    coupon_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.coupon_products OWNER TO postgres;

--
-- Name: coupon_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.coupon_products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.coupon_products_id_seq OWNER TO postgres;

--
-- Name: coupon_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.coupon_products_id_seq OWNED BY public.coupon_products.id;


--
-- Name: deligates; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deligates (
    id bigint NOT NULL,
    deligate_name character varying(255) NOT NULL,
    deligate_icon character varying(255) NOT NULL,
    deligate_status character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    shipping_charge double precision DEFAULT '0'::double precision NOT NULL
);


ALTER TABLE public.deligates OWNER TO postgres;

--
-- Name: deligates_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.deligates_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.deligates_id_seq OWNER TO postgres;

--
-- Name: deligates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.deligates_id_seq OWNED BY public.deligates.id;


--
-- Name: designations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.designations (
    id bigint NOT NULL,
    user_id bigint,
    user_type integer DEFAULT 0 NOT NULL,
    designation character varying(255) NOT NULL,
    status smallint DEFAULT '1'::smallint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    deleted_at timestamp(0) without time zone
);


ALTER TABLE public.designations OWNER TO postgres;

--
-- Name: designations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.designations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.designations_id_seq OWNER TO postgres;

--
-- Name: designations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.designations_id_seq OWNED BY public.designations.id;


--
-- Name: doctor_calender_temps; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.doctor_calender_temps (
    id bigint NOT NULL,
    doctor_id integer DEFAULT 0 NOT NULL,
    event_date date NOT NULL,
    start_time time(0) without time zone NOT NULL,
    end_time time(0) without time zone NOT NULL,
    device_id character varying(255) NOT NULL,
    event_title character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.doctor_calender_temps OWNER TO postgres;

--
-- Name: doctor_calender_temps_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.doctor_calender_temps_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.doctor_calender_temps_id_seq OWNER TO postgres;

--
-- Name: doctor_calender_temps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.doctor_calender_temps_id_seq OWNED BY public.doctor_calender_temps.id;


--
-- Name: doctor_calenders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.doctor_calenders (
    id bigint NOT NULL,
    doctor_id integer NOT NULL,
    event_date date NOT NULL,
    start_time time(0) without time zone NOT NULL,
    end_time time(0) without time zone NOT NULL,
    event_title character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.doctor_calenders OWNER TO postgres;

--
-- Name: doctor_calenders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.doctor_calenders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.doctor_calenders_id_seq OWNER TO postgres;

--
-- Name: doctor_calenders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.doctor_calenders_id_seq OWNED BY public.doctor_calenders.id;


--
-- Name: doctors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.doctors (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    sunday integer DEFAULT 0 NOT NULL,
    sun_from character varying(255),
    sun_to character varying(255),
    monday integer DEFAULT 0 NOT NULL,
    mon_from character varying(255),
    mon_to character varying(255),
    tuesday integer DEFAULT 0 NOT NULL,
    tues_from character varying(255),
    tues_to character varying(255),
    wednesday integer DEFAULT 0 NOT NULL,
    wed_from character varying(255),
    wed_to character varying(255),
    thursday integer DEFAULT 0 NOT NULL,
    thurs_from character varying(255),
    thurs_to character varying(255),
    friday integer DEFAULT 0 NOT NULL,
    fri_from character varying(255),
    fri_to character varying(255),
    saturday integer DEFAULT 0 NOT NULL,
    sat_from character varying(255),
    sat_to character varying(255),
    vendor integer DEFAULT 0 NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    type integer DEFAULT 0 NOT NULL,
    qualification character varying(1000),
    image text,
    document text
);


ALTER TABLE public.doctors OWNER TO postgres;

--
-- Name: doctors_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.doctors_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.doctors_id_seq OWNER TO postgres;

--
-- Name: doctors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.doctors_id_seq OWNED BY public.doctors.id;


--
-- Name: doggy_play_time_dates; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.doggy_play_time_dates (
    id bigint NOT NULL,
    vendor_id integer NOT NULL,
    service_id integer NOT NULL,
    date timestamp(0) without time zone NOT NULL,
    price character varying(255) DEFAULT '0'::character varying NOT NULL,
    total_seats integer DEFAULT 0 NOT NULL,
    seats integer DEFAULT 0 NOT NULL,
    guests_booking integer DEFAULT 0 NOT NULL,
    time_start time(0) without time zone,
    time_end time(0) without time zone,
    deleted_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.doggy_play_time_dates OWNER TO postgres;

--
-- Name: doggy_play_time_dates_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.doggy_play_time_dates_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.doggy_play_time_dates_id_seq OWNER TO postgres;

--
-- Name: doggy_play_time_dates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.doggy_play_time_dates_id_seq OWNED BY public.doggy_play_time_dates.id;


--
-- Name: doggy_play_time_temp_bookings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.doggy_play_time_temp_bookings (
    id bigint NOT NULL,
    user_id text,
    vendor_id text,
    service_id text,
    total text,
    request_data text,
    payment_id text,
    payment_status text,
    receipt_url text,
    payment_response text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.doggy_play_time_temp_bookings OWNER TO postgres;

--
-- Name: doggy_play_time_temp_bookings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.doggy_play_time_temp_bookings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.doggy_play_time_temp_bookings_id_seq OWNER TO postgres;

--
-- Name: doggy_play_time_temp_bookings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.doggy_play_time_temp_bookings_id_seq OWNED BY public.doggy_play_time_temp_bookings.id;


--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO postgres;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.failed_jobs_id_seq OWNER TO postgres;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: faq; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.faq (
    id bigint NOT NULL,
    title character varying(600),
    description text,
    created_by integer DEFAULT 0 NOT NULL,
    updated_by integer DEFAULT 0 NOT NULL,
    active integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.faq OWNER TO postgres;

--
-- Name: faq_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.faq_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.faq_id_seq OWNER TO postgres;

--
-- Name: faq_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.faq_id_seq OWNED BY public.faq.id;


--
-- Name: favourite_moda_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.favourite_moda_items (
    id bigint NOT NULL,
    fav_id integer NOT NULL,
    product_id integer NOT NULL,
    product_attribute_id integer NOT NULL,
    moda_sub_category integer NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    moda_category integer NOT NULL
);


ALTER TABLE public.favourite_moda_items OWNER TO postgres;

--
-- Name: favourite_moda_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.favourite_moda_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.favourite_moda_items_id_seq OWNER TO postgres;

--
-- Name: favourite_moda_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.favourite_moda_items_id_seq OWNED BY public.favourite_moda_items.id;


--
-- Name: favourite_modas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.favourite_modas (
    id bigint NOT NULL,
    moda_id integer NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.favourite_modas OWNER TO postgres;

--
-- Name: favourite_modas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.favourite_modas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.favourite_modas_id_seq OWNER TO postgres;

--
-- Name: favourite_modas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.favourite_modas_id_seq OWNED BY public.favourite_modas.id;


--
-- Name: feeding_schedules; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.feeding_schedules (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.feeding_schedules OWNER TO postgres;

--
-- Name: feeding_schedules_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.feeding_schedules_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.feeding_schedules_id_seq OWNER TO postgres;

--
-- Name: feeding_schedules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.feeding_schedules_id_seq OWNED BY public.feeding_schedules.id;


--
-- Name: food_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.food_categories (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    image text,
    banner_image text,
    parent_id integer DEFAULT 0 NOT NULL,
    active integer DEFAULT 1 NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    created_uid integer NOT NULL,
    updated_uid integer,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.food_categories OWNER TO postgres;

--
-- Name: food_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.food_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.food_categories_id_seq OWNER TO postgres;

--
-- Name: food_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.food_categories_id_seq OWNED BY public.food_categories.id;


--
-- Name: food_category_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.food_category_products (
    id bigint NOT NULL,
    food_category_id bigint NOT NULL,
    food_product_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.food_category_products OWNER TO postgres;

--
-- Name: food_category_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.food_category_products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.food_category_products_id_seq OWNER TO postgres;

--
-- Name: food_category_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.food_category_products_id_seq OWNED BY public.food_category_products.id;


--
-- Name: food_headings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.food_headings (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    active smallint DEFAULT '1'::smallint NOT NULL,
    deleted smallint DEFAULT '0'::smallint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.food_headings OWNER TO postgres;

--
-- Name: food_headings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.food_headings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.food_headings_id_seq OWNER TO postgres;

--
-- Name: food_headings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.food_headings_id_seq OWNED BY public.food_headings.id;


--
-- Name: food_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.food_items (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    active smallint DEFAULT '1'::smallint NOT NULL,
    deleted smallint DEFAULT '0'::smallint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.food_items OWNER TO postgres;

--
-- Name: food_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.food_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.food_items_id_seq OWNER TO postgres;

--
-- Name: food_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.food_items_id_seq OWNED BY public.food_items.id;


--
-- Name: food_menu_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.food_menu_products (
    id bigint NOT NULL,
    food_menu_id bigint,
    food_product_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.food_menu_products OWNER TO postgres;

--
-- Name: food_menu_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.food_menu_products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.food_menu_products_id_seq OWNER TO postgres;

--
-- Name: food_menu_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.food_menu_products_id_seq OWNED BY public.food_menu_products.id;


--
-- Name: food_product_combo_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.food_product_combo_items (
    id bigint NOT NULL,
    food_product_combo_id bigint NOT NULL,
    food_item_id bigint NOT NULL,
    is_default boolean DEFAULT false NOT NULL,
    extra_price double precision DEFAULT '0'::double precision NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.food_product_combo_items OWNER TO postgres;

--
-- Name: food_product_combo_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.food_product_combo_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.food_product_combo_items_id_seq OWNER TO postgres;

--
-- Name: food_product_combo_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.food_product_combo_items_id_seq OWNED BY public.food_product_combo_items.id;


--
-- Name: food_product_combos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.food_product_combos (
    id bigint NOT NULL,
    food_product_id bigint NOT NULL,
    food_heading_id bigint NOT NULL,
    is_required boolean DEFAULT false NOT NULL,
    min_select integer,
    max_select integer,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.food_product_combos OWNER TO postgres;

--
-- Name: food_product_combos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.food_product_combos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.food_product_combos_id_seq OWNER TO postgres;

--
-- Name: food_product_combos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.food_product_combos_id_seq OWNED BY public.food_product_combos.id;


--
-- Name: food_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.food_products (
    id bigint NOT NULL,
    vendor_id bigint,
    shared_product boolean DEFAULT false NOT NULL,
    store_id bigint,
    is_editable_by_outlets boolean DEFAULT false NOT NULL,
    product_name character varying(255),
    regular_price double precision,
    sale_price double precision,
    is_veg smallint DEFAULT '0'::smallint NOT NULL,
    promotion smallint DEFAULT '0'::smallint NOT NULL,
    product_images text,
    description text,
    deleted integer DEFAULT 0 NOT NULL,
    product_status integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    pieces integer DEFAULT 0
);


ALTER TABLE public.food_products OWNER TO postgres;

--
-- Name: COLUMN food_products.is_veg; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.food_products.is_veg IS '0: Non-Veg, 1: Veg, 2: Egg';


--
-- Name: COLUMN food_products.promotion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.food_products.promotion IS '0: No, 1: Buy 1 Get 1, 2: Buy 2 Get 1';


--
-- Name: food_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.food_products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.food_products_id_seq OWNER TO postgres;

--
-- Name: food_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.food_products_id_seq OWNED BY public.food_products.id;


--
-- Name: foods; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.foods (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    image text,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.foods OWNER TO postgres;

--
-- Name: foods_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.foods_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.foods_id_seq OWNER TO postgres;

--
-- Name: foods_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.foods_id_seq OWNED BY public.foods.id;


--
-- Name: groomer_calender_temps; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.groomer_calender_temps (
    id bigint NOT NULL,
    groomer_id integer DEFAULT 0 NOT NULL,
    event_date date NOT NULL,
    start_time time(0) without time zone NOT NULL,
    end_time time(0) without time zone NOT NULL,
    device_id character varying(255) NOT NULL,
    event_title character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.groomer_calender_temps OWNER TO postgres;

--
-- Name: groomer_calender_temps_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.groomer_calender_temps_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.groomer_calender_temps_id_seq OWNER TO postgres;

--
-- Name: groomer_calender_temps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.groomer_calender_temps_id_seq OWNED BY public.groomer_calender_temps.id;


--
-- Name: groomer_calenders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.groomer_calenders (
    id bigint NOT NULL,
    groomer_id integer NOT NULL,
    event_date date NOT NULL,
    start_time time(0) without time zone NOT NULL,
    end_time time(0) without time zone NOT NULL,
    event_title character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.groomer_calenders OWNER TO postgres;

--
-- Name: groomer_calenders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.groomer_calenders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.groomer_calenders_id_seq OWNER TO postgres;

--
-- Name: groomer_calenders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.groomer_calenders_id_seq OWNED BY public.groomer_calenders.id;


--
-- Name: groomers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.groomers (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    sunday integer DEFAULT 0 NOT NULL,
    sun_from character varying(255),
    sun_to character varying(255),
    monday integer DEFAULT 0 NOT NULL,
    mon_from character varying(255),
    mon_to character varying(255),
    tuesday integer DEFAULT 0 NOT NULL,
    tues_from character varying(255),
    tues_to character varying(255),
    wednesday integer DEFAULT 0 NOT NULL,
    wed_from character varying(255),
    wed_to character varying(255),
    thursday integer DEFAULT 0 NOT NULL,
    thurs_from character varying(255),
    thurs_to character varying(255),
    friday integer DEFAULT 0 NOT NULL,
    fri_from character varying(255),
    fri_to character varying(255),
    saturday integer DEFAULT 0 NOT NULL,
    sat_from character varying(255),
    sat_to character varying(255),
    vendor integer DEFAULT 0 NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    image text
);


ALTER TABLE public.groomers OWNER TO postgres;

--
-- Name: groomers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.groomers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.groomers_id_seq OWNER TO postgres;

--
-- Name: groomers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.groomers_id_seq OWNED BY public.groomers.id;


--
-- Name: grooming_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.grooming_types (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.grooming_types OWNER TO postgres;

--
-- Name: grooming_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.grooming_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.grooming_types_id_seq OWNER TO postgres;

--
-- Name: grooming_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.grooming_types_id_seq OWNED BY public.grooming_types.id;


--
-- Name: hair_colors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hair_colors (
    id bigint NOT NULL,
    name character varying(255),
    color character varying(30) NOT NULL,
    active smallint DEFAULT '1'::smallint NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.hair_colors OWNER TO postgres;

--
-- Name: hair_colors_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.hair_colors_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.hair_colors_id_seq OWNER TO postgres;

--
-- Name: hair_colors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.hair_colors_id_seq OWNED BY public.hair_colors.id;


--
-- Name: hash_tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hash_tags (
    id bigint NOT NULL,
    tag character varying(500),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.hash_tags OWNER TO postgres;

--
-- Name: hash_tags_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.hash_tags_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.hash_tags_id_seq OWNER TO postgres;

--
-- Name: hash_tags_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.hash_tags_id_seq OWNED BY public.hash_tags.id;


--
-- Name: help; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.help (
    id bigint NOT NULL,
    title character varying(600),
    description text,
    created_by integer DEFAULT 0 NOT NULL,
    updated_by integer DEFAULT 0 NOT NULL,
    active integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.help OWNER TO postgres;

--
-- Name: help_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.help_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.help_id_seq OWNER TO postgres;

--
-- Name: help_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.help_id_seq OWNED BY public.help.id;


--
-- Name: hide_posts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hide_posts (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    post_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.hide_posts OWNER TO postgres;

--
-- Name: hide_posts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.hide_posts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.hide_posts_id_seq OWNER TO postgres;

--
-- Name: hide_posts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.hide_posts_id_seq OWNED BY public.hide_posts.id;


--
-- Name: hide_stories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hide_stories (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    hidden_user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.hide_stories OWNER TO postgres;

--
-- Name: hide_stories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.hide_stories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.hide_stories_id_seq OWNER TO postgres;

--
-- Name: hide_stories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.hide_stories_id_seq OWNED BY public.hide_stories.id;


--
-- Name: industry_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.industry_types (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    active integer DEFAULT 1 NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    created_uid integer NOT NULL,
    updated_uid integer,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.industry_types OWNER TO postgres;

--
-- Name: industry_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.industry_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.industry_types_id_seq OWNER TO postgres;

--
-- Name: industry_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.industry_types_id_seq OWNED BY public.industry_types.id;


--
-- Name: insurance_providers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.insurance_providers (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.insurance_providers OWNER TO postgres;

--
-- Name: insurance_providers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.insurance_providers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.insurance_providers_id_seq OWNER TO postgres;

--
-- Name: insurance_providers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.insurance_providers_id_seq OWNED BY public.insurance_providers.id;


--
-- Name: menu_item_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.menu_item_types (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.menu_item_types OWNER TO postgres;

--
-- Name: menu_item_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.menu_item_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.menu_item_types_id_seq OWNER TO postgres;

--
-- Name: menu_item_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.menu_item_types_id_seq OWNED BY public.menu_item_types.id;


--
-- Name: menu_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.menu_items (
    id bigint NOT NULL,
    menu_id integer NOT NULL,
    menu_item_type_id integer NOT NULL,
    title character varying(255) NOT NULL,
    image character varying(255),
    description text,
    price character varying(255),
    quantity character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.menu_items OWNER TO postgres;

--
-- Name: menu_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.menu_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.menu_items_id_seq OWNER TO postgres;

--
-- Name: menu_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.menu_items_id_seq OWNED BY public.menu_items.id;


--
-- Name: menus; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.menus (
    id bigint NOT NULL,
    vendor_id integer NOT NULL,
    about character varying(255),
    subtitle character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.menus OWNER TO postgres;

--
-- Name: menus_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.menus_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.menus_id_seq OWNER TO postgres;

--
-- Name: menus_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.menus_id_seq OWNED BY public.menus.id;


--
-- Name: message_privacies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.message_privacies (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    privacy_id integer DEFAULT 999999 NOT NULL,
    show_nottifcation integer DEFAULT 1 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.message_privacies OWNER TO postgres;

--
-- Name: message_privacies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.message_privacies_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.message_privacies_id_seq OWNER TO postgres;

--
-- Name: message_privacies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.message_privacies_id_seq OWNED BY public.message_privacies.id;


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.migrations_id_seq OWNER TO postgres;

--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: moda_main_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.moda_main_categories (
    id bigint NOT NULL,
    name character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.moda_main_categories OWNER TO postgres;

--
-- Name: moda_main_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.moda_main_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moda_main_categories_id_seq OWNER TO postgres;

--
-- Name: moda_main_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.moda_main_categories_id_seq OWNED BY public.moda_main_categories.id;


--
-- Name: moda_sub_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.moda_sub_categories (
    id bigint NOT NULL,
    main_category integer NOT NULL,
    name character varying(255),
    gender integer NOT NULL,
    image character varying(900),
    active smallint DEFAULT '1'::smallint NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.moda_sub_categories OWNER TO postgres;

--
-- Name: COLUMN moda_sub_categories.gender; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.moda_sub_categories.gender IS '1.Male,2.female';


--
-- Name: moda_sub_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.moda_sub_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moda_sub_categories_id_seq OWNER TO postgres;

--
-- Name: moda_sub_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.moda_sub_categories_id_seq OWNED BY public.moda_sub_categories.id;


--
-- Name: mute_stories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mute_stories (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    mute_user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.mute_stories OWNER TO postgres;

--
-- Name: mute_stories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.mute_stories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mute_stories_id_seq OWNER TO postgres;

--
-- Name: mute_stories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.mute_stories_id_seq OWNED BY public.mute_stories.id;


--
-- Name: my_moda; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.my_moda (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    date date NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    hair_color character varying(20),
    skin_color character varying(20)
);


ALTER TABLE public.my_moda OWNER TO postgres;

--
-- Name: my_moda_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.my_moda_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.my_moda_id_seq OWNER TO postgres;

--
-- Name: my_moda_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.my_moda_id_seq OWNED BY public.my_moda.id;


--
-- Name: my_moda_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.my_moda_items (
    id bigint NOT NULL,
    my_moda_id integer NOT NULL,
    product_id integer NOT NULL,
    product_attribute_id integer NOT NULL,
    moda_sub_category integer NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.my_moda_items OWNER TO postgres;

--
-- Name: my_moda_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.my_moda_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.my_moda_items_id_seq OWNER TO postgres;

--
-- Name: my_moda_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.my_moda_items_id_seq OWNED BY public.my_moda_items.id;


--
-- Name: my_pets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.my_pets (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    name character varying(600) NOT NULL,
    breed_id integer NOT NULL,
    sex integer NOT NULL,
    dob date NOT NULL,
    weight double precision NOT NULL,
    food character varying(1200) NOT NULL,
    additional_notes text NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    species integer NOT NULL,
    image text,
    medicine_instructions text
);


ALTER TABLE public.my_pets OWNER TO postgres;

--
-- Name: my_pets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.my_pets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.my_pets_id_seq OWNER TO postgres;

--
-- Name: my_pets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.my_pets_id_seq OWNED BY public.my_pets.id;


--
-- Name: my_pets_sharers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.my_pets_sharers (
    id bigint NOT NULL,
    user_id integer DEFAULT 0,
    pet_id integer DEFAULT 0,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.my_pets_sharers OWNER TO postgres;

--
-- Name: my_pets_sharers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.my_pets_sharers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.my_pets_sharers_id_seq OWNER TO postgres;

--
-- Name: my_pets_sharers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.my_pets_sharers_id_seq OWNED BY public.my_pets_sharers.id;


--
-- Name: notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notifications (
    id bigint NOT NULL,
    description text,
    title character varying(600),
    image character varying(600),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.notifications OWNER TO postgres;

--
-- Name: notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.notifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.notifications_id_seq OWNER TO postgres;

--
-- Name: notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.notifications_id_seq OWNED BY public.notifications.id;


--
-- Name: nottification_tracks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.nottification_tracks (
    id bigint NOT NULL,
    type character varying(255) NOT NULL,
    from_user_id integer DEFAULT 0 NOT NULL,
    to_user_id integer DEFAULT 0 NOT NULL,
    firebase_node_id character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    key_id integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.nottification_tracks OWNER TO postgres;

--
-- Name: nottification_tracks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.nottification_tracks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nottification_tracks_id_seq OWNER TO postgres;

--
-- Name: nottification_tracks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.nottification_tracks_id_seq OWNED BY public.nottification_tracks.id;


--
-- Name: order_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_products (
    id bigint NOT NULL,
    order_id integer DEFAULT 0 NOT NULL,
    product_id integer DEFAULT 0 NOT NULL,
    product_attribute_id integer DEFAULT 0 NOT NULL,
    product_type integer DEFAULT 0 NOT NULL,
    quantity integer DEFAULT 0 NOT NULL,
    price double precision,
    discount double precision,
    total double precision,
    vendor_id integer DEFAULT 0 NOT NULL,
    order_status integer DEFAULT 0 NOT NULL,
    admin_commission double precision,
    vendor_commission double precision,
    shipping_charge double precision,
    delivered_on date,
    is_returned integer DEFAULT 0 NOT NULL,
    ret_status integer DEFAULT 0 NOT NULL,
    returned_on date,
    ret_reason text,
    ret_status_changed_on timestamp(0) without time zone,
    ret_status_changed_by integer DEFAULT 0 NOT NULL,
    grand_total double precision,
    admin_commission_percentage double precision
);


ALTER TABLE public.order_products OWNER TO postgres;

--
-- Name: order_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.order_products_id_seq OWNER TO postgres;

--
-- Name: order_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_products_id_seq OWNED BY public.order_products.id;


--
-- Name: order_status_histroys; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_status_histroys (
    id bigint NOT NULL,
    order_id integer NOT NULL,
    order_status integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.order_status_histroys OWNER TO postgres;

--
-- Name: order_status_histroys_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_status_histroys_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.order_status_histroys_id_seq OWNER TO postgres;

--
-- Name: order_status_histroys_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_status_histroys_id_seq OWNED BY public.order_status_histroys.id;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    order_id bigint NOT NULL,
    invoice_id character varying(100),
    user_id integer DEFAULT 0 NOT NULL,
    address_id integer DEFAULT 0 NOT NULL,
    total double precision DEFAULT '0'::double precision,
    vat double precision DEFAULT '0'::double precision,
    discount double precision DEFAULT '0'::double precision,
    grand_total double precision DEFAULT '0'::double precision,
    payment_mode integer DEFAULT 0 NOT NULL,
    status integer DEFAULT 0 NOT NULL,
    booking_date timestamp(0) without time zone,
    total_qty integer DEFAULT 0 NOT NULL,
    total_items_qty integer DEFAULT 0 NOT NULL,
    oder_type integer DEFAULT 0 NOT NULL,
    admin_commission double precision DEFAULT '0'::double precision,
    vendor_commission double precision DEFAULT '0'::double precision,
    shipping_charge double precision DEFAULT '0'::double precision,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    coupon_code character varying(255),
    coupon_id integer DEFAULT 0,
    store_id integer DEFAULT 0 NOT NULL,
    request_deligate integer DEFAULT 0 NOT NULL,
    order_otp character varying(255),
    driver_id integer DEFAULT 0 NOT NULL,
    driver_rating double precision DEFAULT '0'::double precision NOT NULL,
    driver_review text,
    store_rating double precision DEFAULT '0'::double precision NOT NULL,
    store_review text,
    store_viewed integer DEFAULT 0 NOT NULL,
    driver_viewed integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: orders_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.orders_order_id_seq OWNER TO postgres;

--
-- Name: orders_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_order_id_seq OWNED BY public.orders.order_id;


--
-- Name: password_resets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.password_resets (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_resets OWNER TO postgres;

--
-- Name: payment_report; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment_report (
    id bigint NOT NULL,
    transaction_id character varying(255),
    payment_status character varying(255),
    user_id integer DEFAULT 0 NOT NULL,
    ref_id character varying(255),
    amount numeric(8,2) NOT NULL,
    method_type integer DEFAULT 1 NOT NULL,
    vat numeric(8,2) DEFAULT '0'::numeric NOT NULL,
    wallet_amount_used numeric(8,2) DEFAULT '0'::numeric NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    payment_response text
);


ALTER TABLE public.payment_report OWNER TO postgres;

--
-- Name: payment_report_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_report_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.payment_report_id_seq OWNER TO postgres;

--
-- Name: payment_report_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_report_id_seq OWNED BY public.payment_report.id;


--
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personal_access_tokens (
    id bigint NOT NULL,
    tokenable_type character varying(255) NOT NULL,
    tokenable_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    token character varying(64) NOT NULL,
    abilities text,
    last_used_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.personal_access_tokens OWNER TO postgres;

--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.personal_access_tokens_id_seq OWNER TO postgres;

--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- Name: photos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.photos (
    id bigint NOT NULL,
    vendor_id integer NOT NULL,
    image text,
    active smallint DEFAULT '1'::smallint NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.photos OWNER TO postgres;

--
-- Name: photos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.photos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.photos_id_seq OWNER TO postgres;

--
-- Name: photos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.photos_id_seq OWNED BY public.photos.id;


--
-- Name: playtime_staffs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.playtime_staffs (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    sunday integer DEFAULT 0 NOT NULL,
    sun_from character varying(255),
    sun_to character varying(255),
    monday integer DEFAULT 0 NOT NULL,
    mon_from character varying(255),
    mon_to character varying(255),
    tuesday integer DEFAULT 0 NOT NULL,
    tues_from character varying(255),
    tues_to character varying(255),
    wednesday integer DEFAULT 0 NOT NULL,
    wed_from character varying(255),
    wed_to character varying(255),
    thursday integer DEFAULT 0 NOT NULL,
    thurs_from character varying(255),
    thurs_to character varying(255),
    friday integer DEFAULT 0 NOT NULL,
    fri_from character varying(255),
    fri_to character varying(255),
    saturday integer DEFAULT 0 NOT NULL,
    sat_from character varying(255),
    sat_to character varying(255),
    image text,
    vendor integer DEFAULT 0 NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.playtime_staffs OWNER TO postgres;

--
-- Name: playtime_staffs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.playtime_staffs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.playtime_staffs_id_seq OWNER TO postgres;

--
-- Name: playtime_staffs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.playtime_staffs_id_seq OWNED BY public.playtime_staffs.id;


--
-- Name: post_comments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.post_comments (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    post_id integer NOT NULL,
    parent_id integer DEFAULT 0 NOT NULL,
    comment text NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    comment_node_id text,
    bad_words text,
    is_bad_word_exist integer DEFAULT 0 NOT NULL,
    active integer DEFAULT 1 NOT NULL
);


ALTER TABLE public.post_comments OWNER TO postgres;

--
-- Name: post_comments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.post_comments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.post_comments_id_seq OWNER TO postgres;

--
-- Name: post_comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.post_comments_id_seq OWNED BY public.post_comments.id;


--
-- Name: post_files; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.post_files (
    id bigint NOT NULL,
    post_id integer NOT NULL,
    height character varying(255) NOT NULL,
    width character varying(255) NOT NULL,
    extension character varying(255) NOT NULL,
    is_default integer DEFAULT 0 NOT NULL,
    url text NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    duration character varying(255) DEFAULT ''::character varying NOT NULL,
    thumb_image text,
    have_hls_url integer DEFAULT 0 NOT NULL,
    hls_url text,
    hls_cdn_url text
);


ALTER TABLE public.post_files OWNER TO postgres;

--
-- Name: post_files_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.post_files_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.post_files_id_seq OWNER TO postgres;

--
-- Name: post_files_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.post_files_id_seq OWNED BY public.post_files.id;


--
-- Name: post_likes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.post_likes (
    id bigint NOT NULL,
    post_id integer NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.post_likes OWNER TO postgres;

--
-- Name: post_likes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.post_likes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.post_likes_id_seq OWNER TO postgres;

--
-- Name: post_likes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.post_likes_id_seq OWNED BY public.post_likes.id;


--
-- Name: post_reports; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.post_reports (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    post_id integer NOT NULL,
    reason text NOT NULL,
    problem_id integer DEFAULT 1 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.post_reports OWNER TO postgres;

--
-- Name: post_reports_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.post_reports_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.post_reports_id_seq OWNER TO postgres;

--
-- Name: post_reports_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.post_reports_id_seq OWNED BY public.post_reports.id;


--
-- Name: post_saves; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.post_saves (
    id bigint NOT NULL,
    post_id integer NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.post_saves OWNER TO postgres;

--
-- Name: post_saves_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.post_saves_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.post_saves_id_seq OWNER TO postgres;

--
-- Name: post_saves_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.post_saves_id_seq OWNED BY public.post_saves.id;


--
-- Name: post_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.post_users (
    id bigint NOT NULL,
    post_id integer NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.post_users OWNER TO postgres;

--
-- Name: post_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.post_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.post_users_id_seq OWNER TO postgres;

--
-- Name: post_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.post_users_id_seq OWNED BY public.post_users.id;


--
-- Name: post_view_insights; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.post_view_insights (
    id bigint NOT NULL,
    post_id integer NOT NULL,
    viewed_user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.post_view_insights OWNER TO postgres;

--
-- Name: post_view_insights_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.post_view_insights_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.post_view_insights_id_seq OWNER TO postgres;

--
-- Name: post_view_insights_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.post_view_insights_id_seq OWNED BY public.post_view_insights.id;


--
-- Name: posts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posts (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    caption character varying(2500),
    file_type integer DEFAULT 1 NOT NULL,
    file text,
    location_name text,
    lattitude character varying(250),
    longitude character varying(250),
    post_firebase_node_id character varying(250),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    active integer DEFAULT 1 NOT NULL,
    visibility character varying(20) DEFAULT 'public'::character varying NOT NULL,
    extra_file_names text,
    is_bad_word_exist integer DEFAULT 0 NOT NULL,
    bad_words text,
    dissable_comment integer DEFAULT 0 NOT NULL,
    thumb_image text
);


ALTER TABLE public.posts OWNER TO postgres;

--
-- Name: posts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.posts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.posts_id_seq OWNER TO postgres;

--
-- Name: posts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.posts_id_seq OWNED BY public.posts.id;


--
-- Name: product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product (
    id bigint NOT NULL,
    product_type integer DEFAULT 0 NOT NULL,
    product_desc_full text,
    product_desc_short text,
    product_sale_from character varying(200),
    product_sale_to character varying(200),
    product_featured_image character varying(600),
    product_tag character varying(600),
    product_created_by integer DEFAULT 0 NOT NULL,
    product_updated_by integer DEFAULT 0 NOT NULL,
    product_status integer DEFAULT 0 NOT NULL,
    product_deleted integer DEFAULT 0 NOT NULL,
    product_name character varying(900),
    product_variation_type integer DEFAULT 0 NOT NULL,
    product_taxable integer DEFAULT 1 NOT NULL,
    product_vender_id integer DEFAULT 0 NOT NULL,
    product_image character varying(200),
    product_unique_iden character varying(200),
    product_brand_id integer DEFAULT 0 NOT NULL,
    product_name_arabic character varying(900),
    product_desc_full_arabic text,
    product_desc_short_arabic text,
    cash_points integer DEFAULT 0 NOT NULL,
    offer_enabled integer DEFAULT 0 NOT NULL,
    deal_enabled integer DEFAULT 0 NOT NULL,
    is_today_offer integer DEFAULT 0 NOT NULL,
    today_offer_date character varying(200),
    thanku_perc double precision,
    custom_status integer,
    meta_title text,
    meta_keyword text,
    meta_description text,
    product_vendor_status integer DEFAULT 0 NOT NULL,
    product_gender character varying(100),
    is_kandora integer DEFAULT 0 NOT NULL,
    collection_id integer DEFAULT 0 NOT NULL,
    hot_offer_enabled integer DEFAULT 0 NOT NULL,
    trending_enabled integer DEFAULT 0 NOT NULL,
    offers_list integer DEFAULT 0 NOT NULL,
    zero_quantity_orders integer DEFAULT 0 NOT NULL,
    product_code character varying(300),
    product_tags character varying(1000),
    sort_order integer DEFAULT 0 NOT NULL,
    offer_for_short integer DEFAULT 0 NOT NULL,
    hot_offer_sort_order integer DEFAULT 0 NOT NULL,
    new_trending_sort_order integer DEFAULT 0 NOT NULL,
    author_id integer DEFAULT 0 NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    default_category_id integer DEFAULT 0 NOT NULL,
    default_attribute_id integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    store_id integer DEFAULT 0 NOT NULL,
    moda_main_category integer DEFAULT 0 NOT NULL,
    moda_sub_category integer DEFAULT 0 NOT NULL,
    brand integer DEFAULT 0 NOT NULL,
    ret_applicable integer DEFAULT 0 NOT NULL,
    ret_policy_days integer DEFAULT 0 NOT NULL,
    ret_policy text,
    account_id integer,
    activity_id integer,
    is_featured integer DEFAULT 0
);


ALTER TABLE public.product OWNER TO postgres;

--
-- Name: product_attribute; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_attribute (
    attribute_id bigint NOT NULL,
    attribute_name character varying(400),
    attribute_status integer DEFAULT 0 NOT NULL,
    attribute_created_date timestamp(0) without time zone,
    attribute_name_arabic character varying(600),
    attribute_type integer,
    is_deleted integer DEFAULT 0
);


ALTER TABLE public.product_attribute OWNER TO postgres;

--
-- Name: product_attribute_attribute_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_attribute_attribute_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_attribute_attribute_id_seq OWNER TO postgres;

--
-- Name: product_attribute_attribute_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_attribute_attribute_id_seq OWNED BY public.product_attribute.attribute_id;


--
-- Name: product_attribute_values; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_attribute_values (
    attribute_values_id bigint NOT NULL,
    attribute_id integer DEFAULT 0 NOT NULL,
    attribute_values character varying(600),
    attribute_values_arabic character varying(600) NOT NULL,
    attribute_value_in integer DEFAULT 1 NOT NULL,
    attribute_value_color character varying(600),
    attribute_value_label character varying(600),
    attribute_value_label_arabic character varying(600),
    attribute_value_image character varying(600),
    is_deleted integer DEFAULT 0 NOT NULL,
    attribute_value_sort_order integer DEFAULT 0 NOT NULL,
    attribute_color character varying(600)
);


ALTER TABLE public.product_attribute_values OWNER TO postgres;

--
-- Name: product_attribute_values_attribute_values_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_attribute_values_attribute_values_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_attribute_values_attribute_values_id_seq OWNER TO postgres;

--
-- Name: product_attribute_values_attribute_values_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_attribute_values_attribute_values_id_seq OWNED BY public.product_attribute_values.attribute_values_id;


--
-- Name: product_category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_category (
    product_category_id bigint NOT NULL,
    product_id integer DEFAULT 0 NOT NULL,
    category_id integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.product_category OWNER TO postgres;

--
-- Name: product_category_product_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_category_product_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_category_product_category_id_seq OWNER TO postgres;

--
-- Name: product_category_product_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_category_product_category_id_seq OWNED BY public.product_category.product_category_id;


--
-- Name: product_docs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_docs (
    id bigint NOT NULL,
    product_id integer DEFAULT 0 NOT NULL,
    title character varying(600),
    doc_path character varying(600)
);


ALTER TABLE public.product_docs OWNER TO postgres;

--
-- Name: product_docs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_docs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_docs_id_seq OWNER TO postgres;

--
-- Name: product_docs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_docs_id_seq OWNED BY public.product_docs.id;


--
-- Name: product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_id_seq OWNER TO postgres;

--
-- Name: product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_id_seq OWNED BY public.product.id;


--
-- Name: product_images; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_images (
    id bigint NOT NULL,
    product_id integer NOT NULL,
    image_name text NOT NULL,
    product_attribute_id integer NOT NULL
);


ALTER TABLE public.product_images OWNER TO postgres;

--
-- Name: product_images_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_images_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_images_id_seq OWNER TO postgres;

--
-- Name: product_images_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_images_id_seq OWNED BY public.product_images.id;


--
-- Name: product_likes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_likes (
    id bigint NOT NULL,
    product_id integer NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    product_attribute_id integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.product_likes OWNER TO postgres;

--
-- Name: product_likes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_likes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_likes_id_seq OWNER TO postgres;

--
-- Name: product_likes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_likes_id_seq OWNED BY public.product_likes.id;


--
-- Name: product_selected_attribute_list; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_selected_attribute_list (
    product_attribute_id bigint NOT NULL,
    product_id integer DEFAULT 0 NOT NULL,
    manage_stock integer DEFAULT 0 NOT NULL,
    stock_quantity double precision,
    allow_back_order integer DEFAULT 0 NOT NULL,
    stock_status integer DEFAULT 0 NOT NULL,
    sold_individually integer DEFAULT 0 NOT NULL,
    weight double precision,
    length double precision,
    height double precision,
    width double precision,
    shipping_class integer DEFAULT 0 NOT NULL,
    sale_price double precision,
    regular_price double precision,
    taxable integer DEFAULT 0 NOT NULL,
    image character varying(600),
    shipping_note character varying(600),
    title character varying(600),
    rating double precision,
    rated_users integer DEFAULT 0 NOT NULL,
    image_temp character varying(600),
    barcode character varying(600),
    image_action character varying(600),
    pr_code character varying(600),
    product_desc text,
    product_full_descr text,
    size_chart character varying(600)
);


ALTER TABLE public.product_selected_attribute_list OWNER TO postgres;

--
-- Name: product_selected_attribute_list_product_attribute_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_selected_attribute_list_product_attribute_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_selected_attribute_list_product_attribute_id_seq OWNER TO postgres;

--
-- Name: product_selected_attribute_list_product_attribute_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_selected_attribute_list_product_attribute_id_seq OWNED BY public.product_selected_attribute_list.product_attribute_id;


--
-- Name: product_selected_attributes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_selected_attributes (
    product_selected_attributes_id bigint NOT NULL,
    attribute_id integer DEFAULT 0 NOT NULL,
    attribute_values_id integer DEFAULT 0 NOT NULL,
    product_id integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.product_selected_attributes OWNER TO postgres;

--
-- Name: product_selected_attributes_product_selected_attributes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_selected_attributes_product_selected_attributes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_selected_attributes_product_selected_attributes_id_seq OWNER TO postgres;

--
-- Name: product_selected_attributes_product_selected_attributes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_selected_attributes_product_selected_attributes_id_seq OWNED BY public.product_selected_attributes.product_selected_attributes_id;


--
-- Name: product_specifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_specifications (
    prod_spec_id bigint NOT NULL,
    product_id integer DEFAULT 0 NOT NULL,
    spec_title text,
    spec_descp text,
    lang integer DEFAULT 1,
    spec_title_arabic text,
    spec_descp_arabic text
);


ALTER TABLE public.product_specifications OWNER TO postgres;

--
-- Name: product_specifications_prod_spec_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_specifications_prod_spec_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_specifications_prod_spec_id_seq OWNER TO postgres;

--
-- Name: product_specifications_prod_spec_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_specifications_prod_spec_id_seq OWNED BY public.product_specifications.prod_spec_id;


--
-- Name: product_temp_image; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_temp_image (
    id bigint NOT NULL,
    product_id integer DEFAULT 0 NOT NULL,
    product_attribute_id integer DEFAULT 0 NOT NULL,
    image character varying(600),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.product_temp_image OWNER TO postgres;

--
-- Name: product_temp_image_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_temp_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_temp_image_id_seq OWNER TO postgres;

--
-- Name: product_temp_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_temp_image_id_seq OWNED BY public.product_temp_image.id;


--
-- Name: product_variations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_variations (
    product_variations_id bigint NOT NULL,
    attribute_id integer DEFAULT 0 NOT NULL,
    attribute_values_id integer DEFAULT 0 NOT NULL,
    product_attribute_id integer DEFAULT 0 NOT NULL,
    product_id integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.product_variations OWNER TO postgres;

--
-- Name: product_variations_product_variations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_variations_product_variations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.product_variations_product_variations_id_seq OWNER TO postgres;

--
-- Name: product_variations_product_variations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_variations_product_variations_id_seq OWNED BY public.product_variations.product_variations_id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id bigint NOT NULL,
    product_type integer DEFAULT 1 NOT NULL,
    name character varying(2500) NOT NULL,
    active integer DEFAULT 1 NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_by integer DEFAULT 0 NOT NULL,
    updated_by integer DEFAULT 0 NOT NULL,
    company_id integer DEFAULT 0 NOT NULL,
    store_id integer DEFAULT 0 NOT NULL,
    description text NOT NULL,
    featured integer DEFAULT 0 NOT NULL,
    meta_title text,
    meta_description text,
    meta_keywords text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.products_id_seq OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: profile_bios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.profile_bios (
    id bigint NOT NULL,
    value character varying(900),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.profile_bios OWNER TO postgres;

--
-- Name: profile_bios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.profile_bios_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.profile_bios_id_seq OWNER TO postgres;

--
-- Name: profile_bios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.profile_bios_id_seq OWNED BY public.profile_bios.id;


--
-- Name: public_business_infos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.public_business_infos (
    id bigint NOT NULL,
    title character varying(300),
    active smallint DEFAULT '1'::smallint NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.public_business_infos OWNER TO postgres;

--
-- Name: public_business_infos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.public_business_infos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.public_business_infos_id_seq OWNER TO postgres;

--
-- Name: public_business_infos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.public_business_infos_id_seq OWNED BY public.public_business_infos.id;


--
-- Name: room_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.room_types (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.room_types OWNER TO postgres;

--
-- Name: room_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.room_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.room_types_id_seq OWNER TO postgres;

--
-- Name: room_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.room_types_id_seq OWNED BY public.room_types.id;


--
-- Name: service_foods; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.service_foods (
    id bigint NOT NULL,
    service_id integer NOT NULL,
    food_id integer NOT NULL
);


ALTER TABLE public.service_foods OWNER TO postgres;

--
-- Name: service_foods_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.service_foods_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.service_foods_id_seq OWNER TO postgres;

--
-- Name: service_foods_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.service_foods_id_seq OWNED BY public.service_foods.id;


--
-- Name: service_pets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.service_pets (
    id bigint NOT NULL,
    service_id integer NOT NULL,
    pet_id integer NOT NULL
);


ALTER TABLE public.service_pets OWNER TO postgres;

--
-- Name: service_pets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.service_pets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.service_pets_id_seq OWNER TO postgres;

--
-- Name: service_pets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.service_pets_id_seq OWNED BY public.service_pets.id;


--
-- Name: service_quotes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.service_quotes (
    id bigint NOT NULL,
    service_id integer NOT NULL,
    user_id integer NOT NULL,
    pet_id integer NOT NULL,
    doctor_id integer DEFAULT 0,
    groomer_id integer DEFAULT 0,
    appointment_type integer DEFAULT 0,
    "time" character varying(100),
    date character varying(100),
    drop_off_time character varying(100),
    drop_off_date character varying(100),
    pick_up_time character varying(100),
    pick_up_date character varying(100),
    feeding_schedule integer DEFAULT 0,
    food text,
    specific_medication integer DEFAULT 0,
    notes text,
    status character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    quote_price double precision,
    reject_reason text,
    playtime_staff_id integer DEFAULT 0,
    medicine_instructions text,
    food_id integer DEFAULT 0,
    grooming_service integer DEFAULT 0,
    quote_document character varying(900),
    payment_ref_id character varying(255),
    payment_mode integer DEFAULT 0 NOT NULL,
    time_slot character varying(255) DEFAULT ''::character varying,
    room_id integer DEFAULT 0,
    seats integer DEFAULT 0,
    paid_price character varying(255) DEFAULT '0'::character varying,
    total double precision DEFAULT '0'::double precision,
    vat double precision DEFAULT '0'::double precision,
    discount double precision DEFAULT '0'::double precision,
    grand_total double precision DEFAULT '0'::double precision
);


ALTER TABLE public.service_quotes OWNER TO postgres;

--
-- Name: service_quotes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.service_quotes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.service_quotes_id_seq OWNER TO postgres;

--
-- Name: service_quotes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.service_quotes_id_seq OWNED BY public.service_quotes.id;


--
-- Name: service_request_images; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.service_request_images (
    id bigint NOT NULL,
    service_request_id integer NOT NULL,
    image text NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.service_request_images OWNER TO postgres;

--
-- Name: service_request_images_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.service_request_images_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.service_request_images_id_seq OWNER TO postgres;

--
-- Name: service_request_images_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.service_request_images_id_seq OWNED BY public.service_request_images.id;


--
-- Name: service_request_status_descriptions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.service_request_status_descriptions (
    id bigint NOT NULL,
    service_request_id integer NOT NULL,
    status character varying(255) NOT NULL,
    description text NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.service_request_status_descriptions OWNER TO postgres;

--
-- Name: service_request_status_descriptions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.service_request_status_descriptions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.service_request_status_descriptions_id_seq OWNER TO postgres;

--
-- Name: service_request_status_descriptions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.service_request_status_descriptions_id_seq OWNED BY public.service_request_status_descriptions.id;


--
-- Name: service_requests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.service_requests (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    store_id integer NOT NULL,
    description text NOT NULL,
    status character varying(255) DEFAULT '0'::character varying NOT NULL,
    is_completed integer DEFAULT 0 NOT NULL,
    accept_note text,
    amount double precision,
    service_charges double precision,
    tax double precision,
    total_amount double precision,
    address text,
    latitude text,
    longitude text,
    payment_method character varying(255),
    payment_status character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    service_date date,
    service_time time(0) without time zone,
    location_name text,
    service_invoice_id text
);


ALTER TABLE public.service_requests OWNER TO postgres;

--
-- Name: service_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.service_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.service_requests_id_seq OWNER TO postgres;

--
-- Name: service_requests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.service_requests_id_seq OWNED BY public.service_requests.id;


--
-- Name: services; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.services (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    image character varying(900),
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    background_image character varying(900),
    slug character varying(255) DEFAULT ''::character varying,
    sort_order integer DEFAULT 0
);


ALTER TABLE public.services OWNER TO postgres;

--
-- Name: services_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.services_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.services_id_seq OWNER TO postgres;

--
-- Name: services_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.services_id_seq OWNED BY public.services.id;


--
-- Name: settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.settings (
    id bigint NOT NULL,
    admin_commission double precision NOT NULL,
    shipping_charge double precision NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    tax_percentage double precision DEFAULT '0'::double precision NOT NULL,
    moda_commission double precision DEFAULT '0'::double precision NOT NULL
);


ALTER TABLE public.settings OWNER TO postgres;

--
-- Name: settings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.settings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.settings_id_seq OWNER TO postgres;

--
-- Name: settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.settings_id_seq OWNED BY public.settings.id;


--
-- Name: skin_colors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.skin_colors (
    id bigint NOT NULL,
    name character varying(255),
    color character varying(30) NOT NULL,
    active smallint DEFAULT '1'::smallint NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.skin_colors OWNER TO postgres;

--
-- Name: skin_colors_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.skin_colors_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.skin_colors_id_seq OWNER TO postgres;

--
-- Name: skin_colors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.skin_colors_id_seq OWNED BY public.skin_colors.id;


--
-- Name: species; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.species (
    id bigint NOT NULL,
    name character varying(900) NOT NULL,
    active character varying(255) DEFAULT '1'::character varying NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.species OWNER TO postgres;

--
-- Name: species_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.species_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.species_id_seq OWNER TO postgres;

--
-- Name: species_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.species_id_seq OWNED BY public.species.id;


--
-- Name: states; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.states (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    active smallint DEFAULT '1'::smallint NOT NULL,
    country_id integer,
    created_uid integer,
    updated_uid integer,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.states OWNER TO postgres;

--
-- Name: states_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.states_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.states_id_seq OWNER TO postgres;

--
-- Name: states_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.states_id_seq OWNED BY public.states.id;


--
-- Name: store_images; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store_images (
    id bigint NOT NULL,
    image character varying(900),
    store_id bigint NOT NULL
);


ALTER TABLE public.store_images OWNER TO postgres;

--
-- Name: store_images_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.store_images_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.store_images_id_seq OWNER TO postgres;

--
-- Name: store_images_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.store_images_id_seq OWNED BY public.store_images.id;


--
-- Name: store_likes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store_likes (
    id bigint NOT NULL,
    store_id integer NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.store_likes OWNER TO postgres;

--
-- Name: store_likes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.store_likes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.store_likes_id_seq OWNER TO postgres;

--
-- Name: store_likes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.store_likes_id_seq OWNED BY public.store_likes.id;


--
-- Name: store_managers_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store_managers_types (
    id bigint NOT NULL,
    name character varying(600) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    vendor_id bigint
);


ALTER TABLE public.store_managers_types OWNER TO postgres;

--
-- Name: store_managers_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.store_managers_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.store_managers_types_id_seq OWNER TO postgres;

--
-- Name: store_managers_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.store_managers_types_id_seq OWNED BY public.store_managers_types.id;


--
-- Name: store_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store_type (
    id bigint NOT NULL,
    name character varying(600) NOT NULL,
    banner_image character varying(600) NOT NULL,
    active integer DEFAULT 0 NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.store_type OWNER TO postgres;

--
-- Name: store_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.store_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.store_type_id_seq OWNER TO postgres;

--
-- Name: store_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.store_type_id_seq OWNED BY public.store_type.id;


--
-- Name: stores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stores (
    id bigint NOT NULL,
    vendor_id bigint NOT NULL,
    industry_type integer DEFAULT 0,
    store_name character varying(1000),
    business_email character varying(250),
    dial_code character varying(5),
    mobile character varying(20),
    description text,
    location character varying(1500) NOT NULL,
    latitude character varying(50) NOT NULL,
    longitude character varying(50) NOT NULL,
    address_line1 character varying(900),
    address_line2 character varying(255),
    country_id bigint NOT NULL,
    state_id bigint NOT NULL,
    city_id bigint NOT NULL,
    zip character varying(10),
    logo character varying(900),
    cover_image character varying(900),
    license_number character varying(100),
    license_doc character varying(900),
    vat_cert_number character varying(100),
    vat_cert_doc character varying(900),
    active smallint DEFAULT '1'::smallint NOT NULL,
    verified smallint DEFAULT '0'::smallint NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_uid bigint,
    updated_uid bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    commission double precision,
    ret_policy_title character varying(200),
    ret_policy_description text,
    ret_policy_doc character varying(900),
    sort_order integer DEFAULT 999999 NOT NULL
);


ALTER TABLE public.stores OWNER TO postgres;

--
-- Name: stores_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.stores_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.stores_id_seq OWNER TO postgres;

--
-- Name: stores_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.stores_id_seq OWNED BY public.stores.id;


--
-- Name: stories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stories (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    caption character varying(2500),
    path text NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    is_blocked integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    is_live integer DEFAULT 0 NOT NULL,
    live_url text,
    channel_id character varying(255),
    zoom character varying(255),
    width character varying(255),
    height character varying(255),
    channel_key character varying(255)
);


ALTER TABLE public.stories OWNER TO postgres;

--
-- Name: stories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.stories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.stories_id_seq OWNER TO postgres;

--
-- Name: stories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.stories_id_seq OWNED BY public.stories.id;


--
-- Name: story_likes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.story_likes (
    id bigint NOT NULL,
    story_id integer NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.story_likes OWNER TO postgres;

--
-- Name: story_likes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.story_likes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.story_likes_id_seq OWNER TO postgres;

--
-- Name: story_likes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.story_likes_id_seq OWNED BY public.story_likes.id;


--
-- Name: story_mentions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.story_mentions (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    story_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.story_mentions OWNER TO postgres;

--
-- Name: story_mentions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.story_mentions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.story_mentions_id_seq OWNER TO postgres;

--
-- Name: story_mentions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.story_mentions_id_seq OWNED BY public.story_mentions.id;


--
-- Name: story_reports; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.story_reports (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    story_id integer NOT NULL,
    reason text NOT NULL,
    problem_id integer DEFAULT 1 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.story_reports OWNER TO postgres;

--
-- Name: story_reports_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.story_reports_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.story_reports_id_seq OWNER TO postgres;

--
-- Name: story_reports_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.story_reports_id_seq OWNED BY public.story_reports.id;


--
-- Name: story_views; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.story_views (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    story_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.story_views OWNER TO postgres;

--
-- Name: story_views_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.story_views_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.story_views_id_seq OWNER TO postgres;

--
-- Name: story_views_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.story_views_id_seq OWNED BY public.story_views.id;


--
-- Name: temp_order_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.temp_order_products (
    id bigint NOT NULL,
    order_id integer DEFAULT 0 NOT NULL,
    product_id integer DEFAULT 0 NOT NULL,
    product_attribute_id integer DEFAULT 0 NOT NULL,
    product_type integer DEFAULT 0 NOT NULL,
    quantity integer DEFAULT 0 NOT NULL,
    price double precision,
    discount double precision,
    total double precision,
    vendor_id integer DEFAULT 0 NOT NULL,
    admin_commission double precision,
    vendor_commission double precision,
    shipping_charge double precision,
    grand_total double precision,
    admin_commission_percentage double precision
);


ALTER TABLE public.temp_order_products OWNER TO postgres;

--
-- Name: temp_order_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.temp_order_products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.temp_order_products_id_seq OWNER TO postgres;

--
-- Name: temp_order_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.temp_order_products_id_seq OWNED BY public.temp_order_products.id;


--
-- Name: temp_orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.temp_orders (
    id bigint NOT NULL,
    invoice_id character varying(100),
    user_id integer DEFAULT 0 NOT NULL,
    address_id integer DEFAULT 0 NOT NULL,
    total double precision DEFAULT '0'::double precision,
    vat double precision DEFAULT '0'::double precision,
    discount double precision DEFAULT '0'::double precision,
    grand_total double precision DEFAULT '0'::double precision,
    payment_mode integer DEFAULT 0 NOT NULL,
    admin_commission double precision DEFAULT '0'::double precision,
    vendor_commission double precision DEFAULT '0'::double precision,
    shipping_charge double precision DEFAULT '0'::double precision,
    temp_id character varying(255) NOT NULL,
    coupon_code character varying(255),
    coupon_id integer DEFAULT 0,
    store_id integer DEFAULT 0 NOT NULL,
    request_deligate integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.temp_orders OWNER TO postgres;

--
-- Name: temp_orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.temp_orders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.temp_orders_id_seq OWNER TO postgres;

--
-- Name: temp_orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.temp_orders_id_seq OWNED BY public.temp_orders.id;


--
-- Name: temp_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.temp_users (
    id bigint NOT NULL,
    name character varying(255),
    email character varying(255),
    dial_code character varying(255),
    phone character varying(255) NOT NULL,
    phone_verified integer DEFAULT 0 NOT NULL,
    active integer DEFAULT 0 NOT NULL,
    email_verified integer DEFAULT 0 NOT NULL,
    password character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    role character varying(255),
    first_name character varying(255),
    last_name character varying(255),
    user_image character varying(255),
    user_phone_otp character varying(255),
    user_email_otp character varying(255),
    user_device_token character varying(255),
    user_device_type character varying(255),
    user_access_token character varying(255),
    firebase_user_key character varying(255),
    device_cart_id character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.temp_users OWNER TO postgres;

--
-- Name: temp_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.temp_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.temp_users_id_seq OWNER TO postgres;

--
-- Name: temp_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.temp_users_id_seq OWNED BY public.temp_users.id;


--
-- Name: user_address; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_address (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    street character varying(255) NOT NULL,
    location text NOT NULL,
    country_id integer DEFAULT 0 NOT NULL,
    state_id integer DEFAULT 0 NOT NULL,
    city_id integer DEFAULT 0 NOT NULL,
    address_type character varying(255) DEFAULT 'Home'::character varying NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    is_default integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    land_mark character varying(600),
    building character varying(600),
    latitude character varying(600),
    longitude character varying(600),
    apartment character varying(255)
);


ALTER TABLE public.user_address OWNER TO postgres;

--
-- Name: user_address_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_address_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_address_id_seq OWNER TO postgres;

--
-- Name: user_address_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_address_id_seq OWNED BY public.user_address.id;


--
-- Name: user_favorites; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_favorites (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    fav_user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.user_favorites OWNER TO postgres;

--
-- Name: user_favorites_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_favorites_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_favorites_id_seq OWNER TO postgres;

--
-- Name: user_favorites_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_favorites_id_seq OWNED BY public.user_favorites.id;


--
-- Name: user_follows; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_follows (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    follow_user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    request_accept_status integer DEFAULT 1 NOT NULL
);


ALTER TABLE public.user_follows OWNER TO postgres;

--
-- Name: user_follows_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_follows_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_follows_id_seq OWNER TO postgres;

--
-- Name: user_follows_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_follows_id_seq OWNED BY public.user_follows.id;


--
-- Name: user_locations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_locations (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    lattitude character varying(255) NOT NULL,
    longitude character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    location_name text
);


ALTER TABLE public.user_locations OWNER TO postgres;

--
-- Name: user_locations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_locations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_locations_id_seq OWNER TO postgres;

--
-- Name: user_locations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_locations_id_seq OWNED BY public.user_locations.id;


--
-- Name: user_privileges; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_privileges (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    designation_id bigint NOT NULL,
    privileges character varying(1600),
    status smallint DEFAULT '1'::smallint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.user_privileges OWNER TO postgres;

--
-- Name: user_privileges_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_privileges_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_privileges_id_seq OWNER TO postgres;

--
-- Name: user_privileges_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_privileges_id_seq OWNED BY public.user_privileges.id;


--
-- Name: user_profile_view_insights; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_profile_view_insights (
    id bigint NOT NULL,
    viewed_user_id integer NOT NULL,
    viewed_profile_user_id integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.user_profile_view_insights OWNER TO postgres;

--
-- Name: user_profile_view_insights_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_profile_view_insights_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_profile_view_insights_id_seq OWNER TO postgres;

--
-- Name: user_profile_view_insights_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_profile_view_insights_id_seq OWNED BY public.user_profile_view_insights.id;


--
-- Name: user_reports; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_reports (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    reported_user_id integer NOT NULL,
    reason text NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    problem_id integer DEFAULT 1 NOT NULL
);


ALTER TABLE public.user_reports OWNER TO postgres;

--
-- Name: user_reports_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_reports_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_reports_id_seq OWNER TO postgres;

--
-- Name: user_reports_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_reports_id_seq OWNED BY public.user_reports.id;


--
-- Name: user_vehicle; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_vehicle (
    id bigint NOT NULL,
    vehicle_type integer,
    user_id integer,
    vehicle_front character varying(600),
    vehicle_back character varying(600),
    vehicle_registration character varying(600),
    driving_license character varying(600),
    deleted integer DEFAULT 0,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.user_vehicle OWNER TO postgres;

--
-- Name: user_vehicle_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_vehicle_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_vehicle_id_seq OWNER TO postgres;

--
-- Name: user_vehicle_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_vehicle_id_seq OWNED BY public.user_vehicle.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255),
    email character varying(255),
    dial_code character varying(255),
    phone character varying(255) NOT NULL,
    phone_verified integer DEFAULT 0 NOT NULL,
    password character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    role character varying(255),
    first_name character varying(255),
    last_name character varying(255),
    user_image character varying(255),
    user_phone_otp character varying(255),
    user_device_token character varying(255),
    user_device_type character varying(255),
    user_access_token character varying(255),
    firebase_user_key character varying(255),
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    country_id integer DEFAULT 0 NOT NULL,
    state_id integer DEFAULT 0 NOT NULL,
    city_id integer DEFAULT 0 NOT NULL,
    area integer DEFAULT 0 NOT NULL,
    active integer DEFAULT 0 NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    display_name character varying(600),
    business_name character varying(600),
    email_verified integer DEFAULT 0 NOT NULL,
    user_email_otp character varying(255),
    dob date,
    vendor integer DEFAULT 0 NOT NULL,
    store integer DEFAULT 0 NOT NULL,
    previllege integer DEFAULT 0 NOT NULL,
    about_me text,
    verified integer DEFAULT 0 NOT NULL,
    designation_id bigint,
    is_private_profile integer DEFAULT 0 NOT NULL,
    user_name character varying(150),
    gender integer DEFAULT 1 NOT NULL,
    website character varying(2500),
    wallet_amount double precision DEFAULT '0'::double precision NOT NULL,
    password_reset_code character varying(600),
    password_reset_time character varying(600),
    password_reset_otp integer,
    privacy_id integer DEFAULT 999999 NOT NULL,
    send_notification integer DEFAULT 1 NOT NULL,
    mute_message integer DEFAULT 0 NOT NULL,
    commission double precision,
    public_business_info integer DEFAULT 0 NOT NULL,
    facebook_url character varying(600),
    instagram_url character varying(600),
    linkedin_url character varying(600),
    is_social integer DEFAULT 0 NOT NULL,
    twitter_url character varying(600),
    tiktok_url character varying(600),
    user_type_id integer,
    activity_type_id integer,
    commercial_license text,
    commercial_reg_no character varying(600),
    associated_license text,
    res_dial_code integer,
    res_phone character varying(30),
    address character varying(600),
    business_type_id bigint,
    admin_commission_perc double precision DEFAULT '0'::double precision NOT NULL,
    residence_no character varying(600),
    nationality character varying(600),
    rating double precision DEFAULT '0'::double precision NOT NULL,
    rated_users integer DEFAULT 0 NOT NULL,
    banner_image text,
    hide_profile integer DEFAULT 0 NOT NULL,
    temp_dial_code character varying(255) DEFAULT ''::character varying,
    temp_mobile character varying(255) DEFAULT ''::character varying
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: users_role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users_role (
    id bigint NOT NULL,
    role_name character varying(200) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.users_role OWNER TO postgres;

--
-- Name: users_role_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_role_id_seq OWNER TO postgres;

--
-- Name: users_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_role_id_seq OWNED BY public.users_role.id;


--
-- Name: vendor_details; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vendor_details (
    id bigint NOT NULL,
    homedelivery integer DEFAULT 1 NOT NULL,
    logo character varying(600),
    key_control integer DEFAULT 0 NOT NULL,
    branches integer DEFAULT 0 NOT NULL,
    company_name character varying(600),
    company_brand character varying(600),
    legal_staus character varying(600),
    reg_date timestamp(0) without time zone,
    trade_license character varying(600),
    trade_license_expiry timestamp(0) without time zone,
    vat_reg_number character varying(600),
    vat_reg_expiry timestamp(0) without time zone,
    address1 character varying(600),
    address2 character varying(600),
    street character varying(600),
    state integer DEFAULT 0 NOT NULL,
    city integer DEFAULT 0 NOT NULL,
    area integer DEFAULT 0 NOT NULL,
    zip character varying(300),
    trade_license_doc character varying(600),
    chamber_of_commerce_doc character varying(600),
    share_certificate_doc character varying(600),
    power_attorny_doc character varying(600),
    vat_reg_doc character varying(600),
    signed_agreement_doc character varying(600),
    identy1_type integer DEFAULT 0 NOT NULL,
    identy1_doc character varying(600),
    identy2_type integer DEFAULT 0 NOT NULL,
    identy2_doc character varying(600),
    company_identy1_type integer DEFAULT 0 NOT NULL,
    company_identy1_doc character varying(600),
    company_identy2_type integer DEFAULT 0 NOT NULL,
    company_identy2_doc character varying(600),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    industry_type integer DEFAULT 0 NOT NULL,
    user_id integer DEFAULT 0 NOT NULL,
    store_type integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.vendor_details OWNER TO postgres;

--
-- Name: vendor_details_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vendor_details_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.vendor_details_id_seq OWNER TO postgres;

--
-- Name: vendor_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vendor_details_id_seq OWNED BY public.vendor_details.id;


--
-- Name: vendor_holiday_dates; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vendor_holiday_dates (
    id bigint NOT NULL,
    vendor_id integer NOT NULL,
    date date NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.vendor_holiday_dates OWNER TO postgres;

--
-- Name: vendor_holiday_dates_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vendor_holiday_dates_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.vendor_holiday_dates_id_seq OWNER TO postgres;

--
-- Name: vendor_holiday_dates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vendor_holiday_dates_id_seq OWNED BY public.vendor_holiday_dates.id;


--
-- Name: vendor_service_timings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vendor_service_timings (
    id bigint NOT NULL,
    service_id integer DEFAULT 0 NOT NULL,
    vendor integer DEFAULT 0 NOT NULL,
    sunday integer DEFAULT 0 NOT NULL,
    sun_from character varying(255),
    sun_to character varying(255),
    monday integer DEFAULT 0 NOT NULL,
    mon_from character varying(255),
    mon_to character varying(255),
    tuesday integer DEFAULT 0 NOT NULL,
    tues_from character varying(255),
    tues_to character varying(255),
    wednesday integer DEFAULT 0 NOT NULL,
    wed_from character varying(255),
    wed_to character varying(255),
    thursday integer DEFAULT 0 NOT NULL,
    thurs_from character varying(255),
    thurs_to character varying(255),
    friday integer DEFAULT 0 NOT NULL,
    fri_from character varying(255),
    fri_to character varying(255),
    saturday integer DEFAULT 0 NOT NULL,
    sat_from character varying(255),
    sat_to character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.vendor_service_timings OWNER TO postgres;

--
-- Name: vendor_service_timings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vendor_service_timings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.vendor_service_timings_id_seq OWNER TO postgres;

--
-- Name: vendor_service_timings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vendor_service_timings_id_seq OWNED BY public.vendor_service_timings.id;


--
-- Name: videos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.videos (
    id bigint NOT NULL,
    vendor_id integer NOT NULL,
    video text,
    active smallint DEFAULT '1'::smallint NOT NULL,
    deleted integer DEFAULT 0 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.videos OWNER TO postgres;

--
-- Name: videos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.videos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.videos_id_seq OWNER TO postgres;

--
-- Name: videos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.videos_id_seq OWNED BY public.videos.id;


--
-- Name: wallet_histories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wallet_histories (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    wallet_amount double precision DEFAULT '0'::double precision NOT NULL,
    pay_type character varying(255) NOT NULL,
    description character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    pay_method integer DEFAULT 0
);


ALTER TABLE public.wallet_histories OWNER TO postgres;

--
-- Name: wallet_histories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wallet_histories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.wallet_histories_id_seq OWNER TO postgres;

--
-- Name: wallet_histories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wallet_histories_id_seq OWNED BY public.wallet_histories.id;


--
-- Name: wallet_payment_report; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wallet_payment_report (
    id bigint NOT NULL,
    transaction_id character varying(255),
    payment_status character varying(255),
    user_id integer DEFAULT 0 NOT NULL,
    ref_id character varying(255),
    amount numeric(8,2) NOT NULL,
    method_type integer DEFAULT 1 NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.wallet_payment_report OWNER TO postgres;

--
-- Name: wallet_payment_report_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wallet_payment_report_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.wallet_payment_report_id_seq OWNER TO postgres;

--
-- Name: wallet_payment_report_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wallet_payment_report_id_seq OWNED BY public.wallet_payment_report.id;


--
-- Name: websockets_statistics_entries; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.websockets_statistics_entries (
    id integer NOT NULL,
    app_id character varying(255) NOT NULL,
    peak_connection_count integer NOT NULL,
    websocket_message_count integer NOT NULL,
    api_message_count integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.websockets_statistics_entries OWNER TO postgres;

--
-- Name: websockets_statistics_entries_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.websockets_statistics_entries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.websockets_statistics_entries_id_seq OWNER TO postgres;

--
-- Name: websockets_statistics_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.websockets_statistics_entries_id_seq OWNED BY public.websockets_statistics_entries.id;


--
-- Name: wholesale_order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wholesale_order_items (
    id bigint NOT NULL,
    wholesale_order_id integer NOT NULL,
    menu_item_id integer NOT NULL,
    quantity character varying(255) NOT NULL,
    price character varying(255) NOT NULL,
    total_amount character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.wholesale_order_items OWNER TO postgres;

--
-- Name: wholesale_order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wholesale_order_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.wholesale_order_items_id_seq OWNER TO postgres;

--
-- Name: wholesale_order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wholesale_order_items_id_seq OWNED BY public.wholesale_order_items.id;


--
-- Name: wholesale_orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wholesale_orders (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    vendor_id integer NOT NULL,
    status_id integer NOT NULL,
    approved integer DEFAULT '-1'::integer NOT NULL,
    order_number character varying(255),
    total_quantity character varying(255) NOT NULL,
    total_amount character varying(255) NOT NULL,
    shipping_address character varying(255),
    delivery_option integer,
    payment_method character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    admin_commission double precision DEFAULT '0'::double precision NOT NULL
);


ALTER TABLE public.wholesale_orders OWNER TO postgres;

--
-- Name: wholesale_orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wholesale_orders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.wholesale_orders_id_seq OWNER TO postgres;

--
-- Name: wholesale_orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wholesale_orders_id_seq OWNED BY public.wholesale_orders.id;


--
-- Name: account_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_type ALTER COLUMN id SET DEFAULT nextval('public.account_type_id_seq'::regclass);


--
-- Name: activity_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activity_type ALTER COLUMN id SET DEFAULT nextval('public.activity_type_id_seq'::regclass);


--
-- Name: admin_designation id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_designation ALTER COLUMN id SET DEFAULT nextval('public.admin_designation_id_seq'::regclass);


--
-- Name: amount_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.amount_type ALTER COLUMN id SET DEFAULT nextval('public.amount_type_id_seq'::regclass);


--
-- Name: app_banners id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.app_banners ALTER COLUMN id SET DEFAULT nextval('public.app_banners_id_seq'::regclass);


--
-- Name: appointment_times id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointment_times ALTER COLUMN id SET DEFAULT nextval('public.appointment_times_id_seq'::regclass);


--
-- Name: appointment_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointment_types ALTER COLUMN id SET DEFAULT nextval('public.appointment_types_id_seq'::regclass);


--
-- Name: articles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articles ALTER COLUMN id SET DEFAULT nextval('public.articles_id_seq'::regclass);


--
-- Name: attribute_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attribute_type ALTER COLUMN id SET DEFAULT nextval('public.attribute_type_id_seq'::regclass);


--
-- Name: attribute_values id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attribute_values ALTER COLUMN id SET DEFAULT nextval('public.attribute_values_id_seq'::regclass);


--
-- Name: attributes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attributes ALTER COLUMN id SET DEFAULT nextval('public.attributes_id_seq'::regclass);


--
-- Name: bad_words id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bad_words ALTER COLUMN id SET DEFAULT nextval('public.bad_words_id_seq'::regclass);


--
-- Name: bank id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank ALTER COLUMN id SET DEFAULT nextval('public.bank_id_seq'::regclass);


--
-- Name: bank_code_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_code_types ALTER COLUMN id SET DEFAULT nextval('public.bank_code_types_id_seq'::regclass);


--
-- Name: bank_details id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_details ALTER COLUMN id SET DEFAULT nextval('public.bank_details_id_seq'::regclass);


--
-- Name: block_users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.block_users ALTER COLUMN id SET DEFAULT nextval('public.block_users_id_seq'::regclass);


--
-- Name: brand id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.brand ALTER COLUMN id SET DEFAULT nextval('public.brand_id_seq'::regclass);


--
-- Name: breeds id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.breeds ALTER COLUMN id SET DEFAULT nextval('public.breeds_id_seq'::regclass);


--
-- Name: cart id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart ALTER COLUMN id SET DEFAULT nextval('public.cart_id_seq'::regclass);


--
-- Name: cart_food id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_food ALTER COLUMN id SET DEFAULT nextval('public.cart_food_id_seq'::regclass);


--
-- Name: category id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category ALTER COLUMN id SET DEFAULT nextval('public.category_id_seq'::regclass);


--
-- Name: cities id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cities ALTER COLUMN id SET DEFAULT nextval('public.cities_id_seq'::regclass);


--
-- Name: comment_likes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_likes ALTER COLUMN id SET DEFAULT nextval('public.comment_likes_id_seq'::regclass);


--
-- Name: comment_taged_users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_taged_users ALTER COLUMN id SET DEFAULT nextval('public.comment_taged_users_id_seq'::regclass);


--
-- Name: contact_us id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contact_us ALTER COLUMN id SET DEFAULT nextval('public.contact_us_id_seq'::regclass);


--
-- Name: contact_us_settings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contact_us_settings ALTER COLUMN id SET DEFAULT nextval('public.contact_us_settings_id_seq'::regclass);


--
-- Name: country id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.country ALTER COLUMN id SET DEFAULT nextval('public.country_id_seq'::regclass);


--
-- Name: coupon coupon_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coupon ALTER COLUMN coupon_id SET DEFAULT nextval('public.coupon_coupon_id_seq'::regclass);


--
-- Name: coupon_category id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coupon_category ALTER COLUMN id SET DEFAULT nextval('public.coupon_category_id_seq'::regclass);


--
-- Name: coupon_histories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coupon_histories ALTER COLUMN id SET DEFAULT nextval('public.coupon_histories_id_seq'::regclass);


--
-- Name: coupon_products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coupon_products ALTER COLUMN id SET DEFAULT nextval('public.coupon_products_id_seq'::regclass);


--
-- Name: deligates id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deligates ALTER COLUMN id SET DEFAULT nextval('public.deligates_id_seq'::regclass);


--
-- Name: designations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.designations ALTER COLUMN id SET DEFAULT nextval('public.designations_id_seq'::regclass);


--
-- Name: doctor_calender_temps id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doctor_calender_temps ALTER COLUMN id SET DEFAULT nextval('public.doctor_calender_temps_id_seq'::regclass);


--
-- Name: doctor_calenders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doctor_calenders ALTER COLUMN id SET DEFAULT nextval('public.doctor_calenders_id_seq'::regclass);


--
-- Name: doctors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doctors ALTER COLUMN id SET DEFAULT nextval('public.doctors_id_seq'::regclass);


--
-- Name: doggy_play_time_dates id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doggy_play_time_dates ALTER COLUMN id SET DEFAULT nextval('public.doggy_play_time_dates_id_seq'::regclass);


--
-- Name: doggy_play_time_temp_bookings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doggy_play_time_temp_bookings ALTER COLUMN id SET DEFAULT nextval('public.doggy_play_time_temp_bookings_id_seq'::regclass);


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: faq id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faq ALTER COLUMN id SET DEFAULT nextval('public.faq_id_seq'::regclass);


--
-- Name: favourite_moda_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.favourite_moda_items ALTER COLUMN id SET DEFAULT nextval('public.favourite_moda_items_id_seq'::regclass);


--
-- Name: favourite_modas id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.favourite_modas ALTER COLUMN id SET DEFAULT nextval('public.favourite_modas_id_seq'::regclass);


--
-- Name: feeding_schedules id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feeding_schedules ALTER COLUMN id SET DEFAULT nextval('public.feeding_schedules_id_seq'::regclass);


--
-- Name: food_categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_categories ALTER COLUMN id SET DEFAULT nextval('public.food_categories_id_seq'::regclass);


--
-- Name: food_category_products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_category_products ALTER COLUMN id SET DEFAULT nextval('public.food_category_products_id_seq'::regclass);


--
-- Name: food_headings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_headings ALTER COLUMN id SET DEFAULT nextval('public.food_headings_id_seq'::regclass);


--
-- Name: food_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_items ALTER COLUMN id SET DEFAULT nextval('public.food_items_id_seq'::regclass);


--
-- Name: food_menu_products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_menu_products ALTER COLUMN id SET DEFAULT nextval('public.food_menu_products_id_seq'::regclass);


--
-- Name: food_product_combo_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_product_combo_items ALTER COLUMN id SET DEFAULT nextval('public.food_product_combo_items_id_seq'::regclass);


--
-- Name: food_product_combos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_product_combos ALTER COLUMN id SET DEFAULT nextval('public.food_product_combos_id_seq'::regclass);


--
-- Name: food_products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_products ALTER COLUMN id SET DEFAULT nextval('public.food_products_id_seq'::regclass);


--
-- Name: foods id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.foods ALTER COLUMN id SET DEFAULT nextval('public.foods_id_seq'::regclass);


--
-- Name: groomer_calender_temps id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.groomer_calender_temps ALTER COLUMN id SET DEFAULT nextval('public.groomer_calender_temps_id_seq'::regclass);


--
-- Name: groomer_calenders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.groomer_calenders ALTER COLUMN id SET DEFAULT nextval('public.groomer_calenders_id_seq'::regclass);


--
-- Name: groomers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.groomers ALTER COLUMN id SET DEFAULT nextval('public.groomers_id_seq'::regclass);


--
-- Name: grooming_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.grooming_types ALTER COLUMN id SET DEFAULT nextval('public.grooming_types_id_seq'::regclass);


--
-- Name: hair_colors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hair_colors ALTER COLUMN id SET DEFAULT nextval('public.hair_colors_id_seq'::regclass);


--
-- Name: hash_tags id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hash_tags ALTER COLUMN id SET DEFAULT nextval('public.hash_tags_id_seq'::regclass);


--
-- Name: help id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.help ALTER COLUMN id SET DEFAULT nextval('public.help_id_seq'::regclass);


--
-- Name: hide_posts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hide_posts ALTER COLUMN id SET DEFAULT nextval('public.hide_posts_id_seq'::regclass);


--
-- Name: hide_stories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hide_stories ALTER COLUMN id SET DEFAULT nextval('public.hide_stories_id_seq'::regclass);


--
-- Name: industry_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.industry_types ALTER COLUMN id SET DEFAULT nextval('public.industry_types_id_seq'::regclass);


--
-- Name: insurance_providers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insurance_providers ALTER COLUMN id SET DEFAULT nextval('public.insurance_providers_id_seq'::regclass);


--
-- Name: menu_item_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_item_types ALTER COLUMN id SET DEFAULT nextval('public.menu_item_types_id_seq'::regclass);


--
-- Name: menu_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items ALTER COLUMN id SET DEFAULT nextval('public.menu_items_id_seq'::regclass);


--
-- Name: menus id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menus ALTER COLUMN id SET DEFAULT nextval('public.menus_id_seq'::regclass);


--
-- Name: message_privacies id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.message_privacies ALTER COLUMN id SET DEFAULT nextval('public.message_privacies_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: moda_main_categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moda_main_categories ALTER COLUMN id SET DEFAULT nextval('public.moda_main_categories_id_seq'::regclass);


--
-- Name: moda_sub_categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moda_sub_categories ALTER COLUMN id SET DEFAULT nextval('public.moda_sub_categories_id_seq'::regclass);


--
-- Name: mute_stories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mute_stories ALTER COLUMN id SET DEFAULT nextval('public.mute_stories_id_seq'::regclass);


--
-- Name: my_moda id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.my_moda ALTER COLUMN id SET DEFAULT nextval('public.my_moda_id_seq'::regclass);


--
-- Name: my_moda_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.my_moda_items ALTER COLUMN id SET DEFAULT nextval('public.my_moda_items_id_seq'::regclass);


--
-- Name: my_pets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.my_pets ALTER COLUMN id SET DEFAULT nextval('public.my_pets_id_seq'::regclass);


--
-- Name: my_pets_sharers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.my_pets_sharers ALTER COLUMN id SET DEFAULT nextval('public.my_pets_sharers_id_seq'::regclass);


--
-- Name: notifications id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications ALTER COLUMN id SET DEFAULT nextval('public.notifications_id_seq'::regclass);


--
-- Name: nottification_tracks id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nottification_tracks ALTER COLUMN id SET DEFAULT nextval('public.nottification_tracks_id_seq'::regclass);


--
-- Name: order_products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_products ALTER COLUMN id SET DEFAULT nextval('public.order_products_id_seq'::regclass);


--
-- Name: order_status_histroys id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_status_histroys ALTER COLUMN id SET DEFAULT nextval('public.order_status_histroys_id_seq'::regclass);


--
-- Name: orders order_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN order_id SET DEFAULT nextval('public.orders_order_id_seq'::regclass);


--
-- Name: payment_report id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_report ALTER COLUMN id SET DEFAULT nextval('public.payment_report_id_seq'::regclass);


--
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- Name: photos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.photos ALTER COLUMN id SET DEFAULT nextval('public.photos_id_seq'::regclass);


--
-- Name: playtime_staffs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.playtime_staffs ALTER COLUMN id SET DEFAULT nextval('public.playtime_staffs_id_seq'::regclass);


--
-- Name: post_comments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_comments ALTER COLUMN id SET DEFAULT nextval('public.post_comments_id_seq'::regclass);


--
-- Name: post_files id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_files ALTER COLUMN id SET DEFAULT nextval('public.post_files_id_seq'::regclass);


--
-- Name: post_likes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_likes ALTER COLUMN id SET DEFAULT nextval('public.post_likes_id_seq'::regclass);


--
-- Name: post_reports id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_reports ALTER COLUMN id SET DEFAULT nextval('public.post_reports_id_seq'::regclass);


--
-- Name: post_saves id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_saves ALTER COLUMN id SET DEFAULT nextval('public.post_saves_id_seq'::regclass);


--
-- Name: post_users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_users ALTER COLUMN id SET DEFAULT nextval('public.post_users_id_seq'::regclass);


--
-- Name: post_view_insights id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_view_insights ALTER COLUMN id SET DEFAULT nextval('public.post_view_insights_id_seq'::regclass);


--
-- Name: posts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts ALTER COLUMN id SET DEFAULT nextval('public.posts_id_seq'::regclass);


--
-- Name: product id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product ALTER COLUMN id SET DEFAULT nextval('public.product_id_seq'::regclass);


--
-- Name: product_attribute attribute_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_attribute ALTER COLUMN attribute_id SET DEFAULT nextval('public.product_attribute_attribute_id_seq'::regclass);


--
-- Name: product_attribute_values attribute_values_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_attribute_values ALTER COLUMN attribute_values_id SET DEFAULT nextval('public.product_attribute_values_attribute_values_id_seq'::regclass);


--
-- Name: product_category product_category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_category ALTER COLUMN product_category_id SET DEFAULT nextval('public.product_category_product_category_id_seq'::regclass);


--
-- Name: product_docs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_docs ALTER COLUMN id SET DEFAULT nextval('public.product_docs_id_seq'::regclass);


--
-- Name: product_images id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_images ALTER COLUMN id SET DEFAULT nextval('public.product_images_id_seq'::regclass);


--
-- Name: product_likes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_likes ALTER COLUMN id SET DEFAULT nextval('public.product_likes_id_seq'::regclass);


--
-- Name: product_selected_attribute_list product_attribute_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_selected_attribute_list ALTER COLUMN product_attribute_id SET DEFAULT nextval('public.product_selected_attribute_list_product_attribute_id_seq'::regclass);


--
-- Name: product_selected_attributes product_selected_attributes_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_selected_attributes ALTER COLUMN product_selected_attributes_id SET DEFAULT nextval('public.product_selected_attributes_product_selected_attributes_id_seq'::regclass);


--
-- Name: product_specifications prod_spec_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_specifications ALTER COLUMN prod_spec_id SET DEFAULT nextval('public.product_specifications_prod_spec_id_seq'::regclass);


--
-- Name: product_temp_image id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_temp_image ALTER COLUMN id SET DEFAULT nextval('public.product_temp_image_id_seq'::regclass);


--
-- Name: product_variations product_variations_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_variations ALTER COLUMN product_variations_id SET DEFAULT nextval('public.product_variations_product_variations_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: profile_bios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profile_bios ALTER COLUMN id SET DEFAULT nextval('public.profile_bios_id_seq'::regclass);


--
-- Name: public_business_infos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.public_business_infos ALTER COLUMN id SET DEFAULT nextval('public.public_business_infos_id_seq'::regclass);


--
-- Name: room_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.room_types ALTER COLUMN id SET DEFAULT nextval('public.room_types_id_seq'::regclass);


--
-- Name: service_foods id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_foods ALTER COLUMN id SET DEFAULT nextval('public.service_foods_id_seq'::regclass);


--
-- Name: service_pets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_pets ALTER COLUMN id SET DEFAULT nextval('public.service_pets_id_seq'::regclass);


--
-- Name: service_quotes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_quotes ALTER COLUMN id SET DEFAULT nextval('public.service_quotes_id_seq'::regclass);


--
-- Name: service_request_images id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_request_images ALTER COLUMN id SET DEFAULT nextval('public.service_request_images_id_seq'::regclass);


--
-- Name: service_request_status_descriptions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_request_status_descriptions ALTER COLUMN id SET DEFAULT nextval('public.service_request_status_descriptions_id_seq'::regclass);


--
-- Name: service_requests id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_requests ALTER COLUMN id SET DEFAULT nextval('public.service_requests_id_seq'::regclass);


--
-- Name: services id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.services ALTER COLUMN id SET DEFAULT nextval('public.services_id_seq'::regclass);


--
-- Name: settings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.settings ALTER COLUMN id SET DEFAULT nextval('public.settings_id_seq'::regclass);


--
-- Name: skin_colors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skin_colors ALTER COLUMN id SET DEFAULT nextval('public.skin_colors_id_seq'::regclass);


--
-- Name: species id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.species ALTER COLUMN id SET DEFAULT nextval('public.species_id_seq'::regclass);


--
-- Name: states id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.states ALTER COLUMN id SET DEFAULT nextval('public.states_id_seq'::regclass);


--
-- Name: store_images id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_images ALTER COLUMN id SET DEFAULT nextval('public.store_images_id_seq'::regclass);


--
-- Name: store_likes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_likes ALTER COLUMN id SET DEFAULT nextval('public.store_likes_id_seq'::regclass);


--
-- Name: store_managers_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_managers_types ALTER COLUMN id SET DEFAULT nextval('public.store_managers_types_id_seq'::regclass);


--
-- Name: store_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_type ALTER COLUMN id SET DEFAULT nextval('public.store_type_id_seq'::regclass);


--
-- Name: stores id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stores ALTER COLUMN id SET DEFAULT nextval('public.stores_id_seq'::regclass);


--
-- Name: stories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stories ALTER COLUMN id SET DEFAULT nextval('public.stories_id_seq'::regclass);


--
-- Name: story_likes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_likes ALTER COLUMN id SET DEFAULT nextval('public.story_likes_id_seq'::regclass);


--
-- Name: story_mentions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_mentions ALTER COLUMN id SET DEFAULT nextval('public.story_mentions_id_seq'::regclass);


--
-- Name: story_reports id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_reports ALTER COLUMN id SET DEFAULT nextval('public.story_reports_id_seq'::regclass);


--
-- Name: story_views id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_views ALTER COLUMN id SET DEFAULT nextval('public.story_views_id_seq'::regclass);


--
-- Name: temp_order_products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temp_order_products ALTER COLUMN id SET DEFAULT nextval('public.temp_order_products_id_seq'::regclass);


--
-- Name: temp_orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temp_orders ALTER COLUMN id SET DEFAULT nextval('public.temp_orders_id_seq'::regclass);


--
-- Name: temp_users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temp_users ALTER COLUMN id SET DEFAULT nextval('public.temp_users_id_seq'::regclass);


--
-- Name: user_address id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_address ALTER COLUMN id SET DEFAULT nextval('public.user_address_id_seq'::regclass);


--
-- Name: user_favorites id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_favorites ALTER COLUMN id SET DEFAULT nextval('public.user_favorites_id_seq'::regclass);


--
-- Name: user_follows id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_follows ALTER COLUMN id SET DEFAULT nextval('public.user_follows_id_seq'::regclass);


--
-- Name: user_locations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_locations ALTER COLUMN id SET DEFAULT nextval('public.user_locations_id_seq'::regclass);


--
-- Name: user_privileges id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_privileges ALTER COLUMN id SET DEFAULT nextval('public.user_privileges_id_seq'::regclass);


--
-- Name: user_profile_view_insights id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile_view_insights ALTER COLUMN id SET DEFAULT nextval('public.user_profile_view_insights_id_seq'::regclass);


--
-- Name: user_reports id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_reports ALTER COLUMN id SET DEFAULT nextval('public.user_reports_id_seq'::regclass);


--
-- Name: user_vehicle id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_vehicle ALTER COLUMN id SET DEFAULT nextval('public.user_vehicle_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: users_role id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_role ALTER COLUMN id SET DEFAULT nextval('public.users_role_id_seq'::regclass);


--
-- Name: vendor_details id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor_details ALTER COLUMN id SET DEFAULT nextval('public.vendor_details_id_seq'::regclass);


--
-- Name: vendor_holiday_dates id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor_holiday_dates ALTER COLUMN id SET DEFAULT nextval('public.vendor_holiday_dates_id_seq'::regclass);


--
-- Name: vendor_service_timings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor_service_timings ALTER COLUMN id SET DEFAULT nextval('public.vendor_service_timings_id_seq'::regclass);


--
-- Name: videos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.videos ALTER COLUMN id SET DEFAULT nextval('public.videos_id_seq'::regclass);


--
-- Name: wallet_histories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wallet_histories ALTER COLUMN id SET DEFAULT nextval('public.wallet_histories_id_seq'::regclass);


--
-- Name: wallet_payment_report id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wallet_payment_report ALTER COLUMN id SET DEFAULT nextval('public.wallet_payment_report_id_seq'::regclass);


--
-- Name: websockets_statistics_entries id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.websockets_statistics_entries ALTER COLUMN id SET DEFAULT nextval('public.websockets_statistics_entries_id_seq'::regclass);


--
-- Name: wholesale_order_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wholesale_order_items ALTER COLUMN id SET DEFAULT nextval('public.wholesale_order_items_id_seq'::regclass);


--
-- Name: wholesale_orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wholesale_orders ALTER COLUMN id SET DEFAULT nextval('public.wholesale_orders_id_seq'::regclass);


--
-- Data for Name: account_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.account_type (id, name, description, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: activity_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.activity_type (id, name, description, deleted, created_at, updated_at, account_id) FROM stdin;
\.


--
-- Data for Name: admin_designation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.admin_designation (id, name, is_deletd) FROM stdin;
1	Power Admin	0
2	Senior doctor	0
3	Senior phramacist	0
4	Senior care taker	0
5	user testq1	1
6	demo	1
\.


--
-- Data for Name: amount_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.amount_type (id, name) FROM stdin;
1	%
2	Amount
\.


--
-- Data for Name: app_banners; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.app_banners (id, banner_title, banner_image, active, created_by, updated_by, created_at, updated_at, category_id, product_id) FROM stdin;
3		16857131606479f10824055_banner.png	1	1	0	2023-06-02 13:39:20	\N	4	4
4		1685793949647b2c9d7a65e_banner.png	1	1	0	2023-06-03 12:05:49	\N	0	0
5	\N	1685793962647b2caa6f0fe_banner.png	1	1	1	2023-06-03 12:06:02	2023-08-04 07:59:40	4	3
\.


--
-- Data for Name: appointment_times; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.appointment_times (id, name, minutes_required, active, deleted, created_at, updated_at) FROM stdin;
1	One Hour	60	1	0	2023-06-09 02:43:11	2023-06-09 02:43:11
2	Half Hour	30	1	0	2023-06-09 02:43:24	2023-06-09 02:43:24
\.


--
-- Data for Name: appointment_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.appointment_types (id, name, active, deleted, created_at, updated_at) FROM stdin;
1	Urgent Care	1	0	2023-05-11 01:12:02	2023-05-11 01:12:02
3	Grooming	1	0	2023-05-11 01:12:22	2023-05-11 10:47:31
2	Nail Clipping	1	0	2023-05-11 01:12:12	2023-05-11 10:47:58
4	Dewarming	1	0	2023-05-16 14:07:27	2023-05-16 14:07:31
\.


--
-- Data for Name: articles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.articles (id, title_en, title_ar, status, desc_en, desc_ar, meta_title, meta_keyword, meta_description, created_at, updated_at) FROM stdin;
1	About Us	\N	1	<p><span style="color: #212529; font-family: Quicksand, sans-serif; letter-spacing: 0.4992px;">About Us</span></p>	\N	\N	\N	\N	2023-05-31 01:57:13	2023-05-31 01:57:13
2	Terms and conditions	\N	1	<p><span style="color: #212529; font-family: Quicksand, sans-serif; letter-spacing: 0.4992px;">Terms and conditions</span></p>	\N	\N	\N	\N	2023-05-31 01:57:26	2023-05-31 01:57:26
3	Privacy	\N	1	<p><span style="color: #212529; font-family: Quicksand, sans-serif; letter-spacing: 0.4992px;">Privacy</span></p>	\N	\N	\N	\N	2023-05-31 01:57:35	2023-05-31 01:57:35
\.


--
-- Data for Name: attribute_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attribute_type (id, attribute_type_name, attribute_type_uid, attribute_type_status) FROM stdin;
1	Dropdown	dropdown	1
2	Button	radio	1
3	Image Selection	radio_image	1
4	Color Box	radio_button_group	1
\.


--
-- Data for Name: attribute_values; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attribute_values (id, attribute_id, attribute_values, attribute_value_in, attribute_value_color, deleted, created_uid, updated_uid, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: attributes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attributes (id, attribute_name, active, attribute_type, industry_type, company_id, store_id, is_common, deleted, created_uid, updated_uid, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: bad_words; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bad_words (id, word, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: bank; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bank (id, name, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: bank_code_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bank_code_types (id, name, country_id, active, deleted, created_at, updated_at) FROM stdin;
1	IFSC (India)	0	0	0	\N	\N
2	SORT CODE (UK)	0	0	0	\N	\N
3	SWIFT CODE	0	0	0	\N	\N
\.


--
-- Data for Name: bank_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bank_details (id, bank_name, company_account, code_type, account_no, branch_code, branch_name, bank_statement_doc, credit_card_sta_doc, country, user_id, created_at, updated_at, iban_code) FROM stdin;
1	0		0				\N	\N	0	3	2023-05-10 12:57:06	2023-05-10 12:57:06	\N
\.


--
-- Data for Name: block_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.block_users (id, user_id, blocked_user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: brand; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.brand (id, name, industry_type, image, active, created_at, updated_at, deleted) FROM stdin;
5	Vivaldis	1	/uploads/brand/64631cdcd67e9_1684217052.png	1	2023-05-16 06:04:12	2023-05-16 06:04:12	0
6	Drools	1	/uploads/brand/64631d2ea7837_1684217134.png	1	2023-05-16 06:05:34	2023-05-16 06:05:34	0
7	Me-O	1	/uploads/brand/64631d916c071_1684217233.png	1	2023-05-16 06:07:13	2023-05-16 06:07:13	0
8	Whiskas	1	/uploads/brand/64631dc3b14ae_1684217283.png	1	2023-05-16 06:08:03	2023-05-16 06:08:03	0
1	Pedigree	1	/uploads/brand/64631e20c9fcb_1684217376.png	1	2023-05-14 17:57:29	2023-05-16 06:09:36	0
9	Royal Canin	3	\N	1	2023-05-16 14:03:31	2023-05-16 14:05:08	0
2	IAMS	1	/uploads/brand/6464588aa2b46_1684297866.png	1	2023-05-14 17:57:57	2023-05-17 04:31:06	0
4	ACANA	1	/uploads/brand/64645a1f2ce8e_1684298271.png	1	2023-05-14 17:59:23	2023-05-17 04:37:51	0
3	Lactol	1	/uploads/brand/64645aeecde66_1684298478.png	1	2023-05-14 17:58:41	2023-05-17 04:41:18	0
10	Percuro	3	/uploads/brand/64645cea7d33e_1684298986.png	1	2023-05-17 04:49:46	2023-05-17 04:49:46	0
11	Purina	3	/uploads/brand/64645d40ae3ed_1684299072.png	1	2023-05-17 04:51:12	2023-05-17 04:51:12	0
12	Ziwipeak	3	/uploads/brand/64645d719b7b4_1684299121.png	1	2023-05-17 04:52:01	2023-05-17 04:52:01	0
13	Hill's	3	/uploads/brand/64645dcf7df81_1684299215.png	1	2023-05-17 04:53:35	2023-05-17 04:53:35	0
\.


--
-- Data for Name: breeds; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.breeds (id, name, active, deleted, created_at, updated_at, species, room_type_id, appoint_time_id) FROM stdin;
2	Persian	1	0	2023-05-16 11:37:52	2023-06-09 02:43:38	2	2	2
1	Huskey	1	0	2023-05-10 12:49:43	2023-06-09 02:43:48	1	1	1
3	AFFENPINSCHER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
4	AKITA	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
5	ALASKAN M ALAM UTE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
6	AMERICAN WIREHAIRD	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
7	ARGENTINE DOGO	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
8	AUSTRALIAN CATTLE DOG	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
9	BASENJI	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
10	BEAGLE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
11	BELGIAN TERVERUEN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
12	BERNESE MOUNTIAN DOG	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
13	BICHON FISE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
14	BOLOGNESE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
15	BORZOI	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
16	BOUVIER DES FLANDERS	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
17	BOXER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
18	BRIARD	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
19	BULLDOG, AMERICAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
20	BULLDOG, ENGLISH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
21	BULLDOG, FRENCH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
22	CANAAN DOG	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
23	CHIHUAHUA, SHORTHAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
24	CHIHUAHUA, LONGHAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
25	CHIHUAHUA, MEXICAN HAIRLESS	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
26	CHINESE CRESTED	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
27	CHOW CHOW	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
28	COLLIE, BEARDED	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
29	COLLIE, BORDER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
30	COLLIE, ROUGH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
31	COLLIE, SMOOTH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
32	COTON DE TULEIRE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
33	CORGI, CARDIGAN WELSH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
34	CORGI, PEMBROKE WELSH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
35	DACHSHUND, LONGHAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
36	DACHSHUND, MINIATURE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
37	DACHSHUND, SMOOTH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
38	DACHSHUND, WIREHAIRED	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
39	DALMATIAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
40	DOBERMAN PINSCHER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
41	DOGUE DE BORDEAUX	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
42	ESKIMO, AMERICAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
43	FILA BRASILEIRO	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
44	FOXHOUND, AMERICAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
45	FOXHOUND, ENGLISH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
46	GREAT DANE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
47	GREAT PYRANESE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
48	GRIFFON, BRUSSELS	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
49	GRIFFON VENDEEN, PETITE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
50	BASSETT	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
51	GRIFFON, WIREHAIRED	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
52	POINTING	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
53	HARRIER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
54	HAVANESE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
55	HOUND, AFGHAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
56	HOUND, BASSET	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
57	HOUND, BLOOD	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
58	HOUND, CATAHOULA	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
59	HOUND, COON	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
60	HOUND, GREY	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
61	HOUND, IBIZAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
62	HOUND, IRISH WOLF	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
63	HOUND, ITALIAN GREY	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
64	HOUND, NORWEGIAN ELK	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
65	HOUND, OTTER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
66	HOUND, PHAROAH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
67	HOUND, PLOTT	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
68	HOUND, SCOTTISH DEER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
69	JAPANESE CHIN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
70	JINDO	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
71	KEESHOUND	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
72	KELPIE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
73	KOMONDOR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
74	KUVASZ	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
75	KYUSHU	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
76	LANDSEER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
77	LEONBERGER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
78	LHASA APSO	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
79	LOWCHEN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
80	MALTESE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
81	MASTIFF, BULL	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
82	MASTIFF, FRENCH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
83	MASTIFF, NEAPOLITAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
84	MASTIFF, OLD ENGLISH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
85	MASTIFF, S. AFRICAN BOERBOEL	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
86	MINIATURE PINSCHER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
87	MIXED BREED	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
88	NEWFOUNDLAND	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
89	NEW GUINEA SINGING	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
90	PAPILLION	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
91	PEKINGESE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
92	PERRO DE PRESA CANARIO	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
93	POINTER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
94	POINTER, GERMAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
95	SHORTHAIRED	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
96	POINTER, GERMAN WIREHAIRED	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
97	POMERANIAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
98	POODLE, MINIATURE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
99	POODLE, STANDARD	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
100	POODLE, TOY	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
101	PORTUGESE WATER DOG	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
102	PUG	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
103	PULI	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
104	RETRIEVER, CHESAPEAKE BAY	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
105	RETRIEVER, CURLY COAT	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
106	RETRIEVER, FLATCOATED	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
107	RETRIEVER, GOLDEN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
108	RETRIEVER,LABRADAR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
109	RHODESIAN RIDGEBACK	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
110	ROTTWEILER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
111	SALUKI	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
112	SAMOYED	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
113	SCHIPPERKE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
114	SCHNAUZER, GIANT	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
115	SCHNAUZER, MINIATURE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
116	SCHNAUZER, STANDARD	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
117	SETTER, ENGLISH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
118	SETTER, GORDON	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
119	SETTER, IRISH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
120	SHEPHERD, ANATOLIAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
121	SHEPHERD, AUSTRALIAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
122	SHEPHERD, BELGIAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
123	SHEPHERD, GERMAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
124	SHAR-PEI	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
125	SHEEPDOG, BELGIAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
126	SHEEPDOG, OLD ENGLISH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
127	SHEEPDOG, SHETLAND	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
128	SHIBA-INU	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
129	SHIH-TZU	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
130	SIBERIAN HUSKY	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
131	SPANIEL, AMERICAN WATER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
132	SPANIEL, BRITTANY	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
133	SPANIEL, CLUMBER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
134	SPANIEL, COCKER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
135	SPANIEL, ENGLISH COCKER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
136	SPANIEL, ENGLISH SPRINGER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
137	SPANIEL, ENGLISH TOY	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
138	SPANIEL, FIELD	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
139	SPANIEL, IRISH WATER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
140	SPANIEL, KING CHARLES	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
141	SPANIEL, SUSSEX	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
142	SPANIEL, TIBETAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
143	SPANIEL, WATER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
144	SPANIEL, WELSH SPRINGER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
145	SPITZ	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
146	ST. BERNARD	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
147	TERRIER, AIRDALE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
148	TERRIER, AUSTRALIAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
149	TERRIER, BEDLINGTON	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
150	TERRIER, BORDER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
151	TERRIER, BOSTON BULL	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
152	TERRIER, BULL	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
153	TERRIER, CAIRN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
154	TERRIER, DANDIE DINMONT	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
155	TERRIER, GERMAN JAGD	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
156	TERRIER, IRISH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
157	TERRIER, JACK RUSSELL	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
158	TERRIER, KERRY BLUE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
159	TERRIER, LAKELAND	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
160	TERRIER, MANCHESTER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
161	TERRIER, NORFOLK	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
162	TERRIER, NORWICH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
163	TERRIER, PIT BULL	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
164	TERRIER, RAT	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
165	TERRIER, SCOTTISH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
166	TERRIER, SELYHAM	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
167	TERRIER, SILKY	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
168	TERRIER, SKYE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
169	TERRIER, SMOOTH FOX	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
170	TERRIER, SOFT COATED WHEATEN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
171	TERRIER, TIBETAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
172	TERRIER, TOY FOX	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
173	TERRIER, TOY MANCHESTER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
174	TERRIER, WELSH	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
175	TERRIER, WEST HIGHLAND WHITE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
176	TERRIER, WIREHAIRED FOX	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
177	TERRIER, YORKSHIRE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
178	TERRIER,AMERICAN STAFFORD SHIRE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
179	TOSA	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
180	VIZSLA	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
181	WEIMARANER	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
182	WHIPPET	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	1	2	2
183	ABBYSSINIAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
184	AMERICAN BOBTAIL	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
185	AMERICAN CURL	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
186	AMERICAN SHORTHAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
187	BALINESE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
188	BIRMAN BOMBAY	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
189	BRITISH SHORTHAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
190	BURMESE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
191	CHARTRAUX	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
192	COLOR-POINT SHORTHAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
193	CORNISH REX	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
194	CYMRIC	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
195	DEVON REX	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
196	DOMESTIC LONGHAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
197	DOMESTIC MEDIUM HAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
198	DOMESTIC SHORTHAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
199	EGYPTIAN MAU	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
200	EXOTIC SHORTHAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
201	HAVANA BROWN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
202	HIMALAYAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
203	JAPANESE BOBTAIL	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
204	JAVANESE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
205	KO RAT	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
206	LONGHAIRED SCOTTISH FOLD	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
207	MAINE COON	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
208	MANX	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
209	NORWEGIAN FOREST CAT	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
210	OCICAT	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
211	ORIENTAL LONGHAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
212	ORIENTAL SHORTHAIR	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
214	RAGDOLL	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
215	RUSSIAN BLUE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
216	SHORTHAIRED SCOTTISH FOLD	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
217	SIAMESE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
218	SINGAPURA	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
219	SNOSHOE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
220	SOMALI	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
221	SPHYNX	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
222	TIFFANY	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
223	TONKINESE	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
224	TURKISH ANGORA	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
225	TUXEDO	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
226	TURKISH VAN	1	0	2023-08-03 11:08:01	2023-08-03 11:08:01	2	2	2
213	PERSIAN	0	1	2023-08-03 11:08:01	2023-08-03 11:08:52	2	2	2
\.


--
-- Data for Name: cart; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cart (id, product_id, product_attribute_id, quantity, user_id, store_id, device_cart_id, created_at, updated_at) FROM stdin;
2	10	10	1	45	0	\N	2023-06-01 05:48:37	2023-06-01 05:48:37
3	8	8	1	45	0	\N	2023-06-01 06:23:37	2023-06-01 06:23:37
158	13	13	1	54	0	739c084880b3c18e	2023-08-04 18:38:23	2023-08-07 21:37:31
165	10	10	1	54	0	0B00A27A-F857-41E5-B3BC-76756DD34C99	2023-08-05 19:06:22	2023-08-07 22:56:07
166	6	6	1	54	0	0B00A27A-F857-41E5-B3BC-76756DD34C99	2023-08-05 19:06:25	2023-08-07 22:56:07
164	12	12	1	54	0	0B00A27A-F857-41E5-B3BC-76756DD34C99	2023-08-05 19:06:19	2023-08-07 22:56:07
30	10	10	5	48	0	\N	2023-06-03 14:29:10	2023-06-03 14:29:10
167	13	13	1	54	0	0B00A27A-F857-41E5-B3BC-76756DD34C99	2023-08-05 19:12:09	2023-08-07 22:56:07
88	4	4	2	0	0	A644CC54-7447-49AA-A1A7-CAFB0C56CEF3	2023-06-16 09:12:52	2023-06-16 09:12:53
11	10	10	1	47	0	\N	2023-06-01 15:04:52	2023-06-01 15:04:52
173	12	14	1	54	0	80b1c57550d10af2	2023-08-07 06:59:24	2023-08-07 06:59:24
98	12	14	1	59	0	515a59a1252537d0	2023-06-21 13:08:28	2023-06-21 13:08:33
20	5	5	1	40	0	\N	2023-06-02 12:43:32	2023-06-02 12:43:32
21	3	3	1	40	0	\N	2023-06-02 12:43:40	2023-06-02 12:43:40
174	13	13	1	0	0	80b1c57550d10af2	2023-08-07 12:12:38	2023-08-07 12:12:38
101	13	13	2	0	0	1ABA0851-77F7-4373-A156-39403626EC04	2023-07-20 05:05:30	2023-07-20 05:05:31
50	5	5	1	58	0	CB24DA52-79ED-4375-848D-BAA633567171	2023-06-06 12:00:35	2023-06-06 12:00:40
\.


--
-- Data for Name: cart_food; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cart_food (id, product_id, quantity, user_id, store_id, device_cart_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.category (id, name, image, banner_image, parent_id, active, deleted, sort_order, created_uid, updated_uid, created_at, updated_at, slug) FROM stdin;
2	Pedigree	\N	\N	1	0	1	0	1	1	2023-05-15 02:29:34	2023-05-16 11:36:56	
4	Dogs	/uploads/category/646313ea734d7_1684214762.jpg	/uploads/category/646313ea7360f_1684214762.jpg	0	1	0	1	1	1	2023-05-16 05:26:02	2023-07-21 05:02:37	dogs
3	Dry Food	/uploads/category/6463131f6fcad_1684214559.jpg	/uploads/category/6463131f7002a_1684214559.jpg	0	0	0	3	1	1	2023-05-16 05:22:39	2023-07-21 05:03:05	dry-food
5	Wet Cat Food	\N	/uploads/category/64636ac54cf0a_1684236997.jpg	0	0	0	4	1	1	2023-05-16 11:36:37	2023-07-21 05:03:13	wet-cat-food
1	Cats	/uploads/category/64ce512191d58_1691242785.jpg	\N	0	1	0	2	1	1	2023-05-14 18:04:22	2023-08-05 13:39:45	cats
\.


--
-- Data for Name: cities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cities (id, name, active, country_id, state_id, created_uid, updated_uid, deleted, created_at, updated_at) FROM stdin;
1	JLT	1	229	1	1	\N	0	2023-05-10 12:45:41	2023-05-10 12:45:41
2	Nagpur	1	98	2	1	\N	0	2023-05-16 14:14:38	2023-05-16 14:14:38
3	Dubai	1	229	1	1	\N	0	2023-05-31 11:01:36	2023-05-31 11:01:36
\.


--
-- Data for Name: comment_likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.comment_likes (id, comment_id, user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: comment_taged_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.comment_taged_users (id, comment_id, user_id) FROM stdin;
\.


--
-- Data for Name: contact_us; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.contact_us (id, name, email, dial_code, mobile, message, created_at, updated_at) FROM stdin;
1	Irfan	test@test.com	91	1122334455	Test message	2023-06-20 12:42:22	2023-06-20 12:42:22
2	Sunil Sharma	sunil123@gmail.com	213	94646464	hey	2023-06-20 12:51:54	2023-06-20 12:51:54
3	Srijaul haque Gazi	srijaul1@gmail.com	971	6296323804	shshs	2023-06-21 10:59:14	2023-06-21 10:59:14
\.


--
-- Data for Name: contact_us_settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.contact_us_settings (id, title_en, title_ar, email, mobile, desc_en, desc_ar, location, latitude, longitude, twitter, instagram, facebook, youtube, linkedin, created_at, updated_at) FROM stdin;
1	HOP	\N	info@hop.com	\N	\N	\N	673C+W8X - Dubai - United Arab Emirates	\N	\N	\N	\N	\N	\N	\N	\N	2023-05-11 01:16:47
\.


--
-- Data for Name: country; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.country (id, name, prefix, dial_code, active, created_at, updated_at, deleted) FROM stdin;
1	Afghanistan	AF	93	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
2	Aland Islands	AX	358	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
3	Albania	AL	355	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
4	Algeria	DZ	213	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
5	AmericanSamoa	AS	1684	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
6	Andorra	AD	376	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
7	Angola	AO	244	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
8	Anguilla	AI	1264	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
9	Antarctica	AQ	672	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
10	Antigua and Barbuda	AG	1268	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
11	Argentina	AR	54	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
12	Armenia	AM	374	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
13	Aruba	AW	297	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
14	Australia	AU	61	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
15	Austria	AT	43	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
16	Azerbaijan	AZ	994	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
17	Bahamas	BS	1242	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
18	Bahrain	BH	973	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
19	Bangladesh	BD	880	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
20	Barbados	BB	1246	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
21	Belarus	BY	375	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
22	Belgium	BE	32	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
23	Belize	BZ	501	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
24	Benin	BJ	229	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
25	Bermuda	BM	1441	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
26	Bhutan	BT	975	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
27	Bolivia, Plurinational State of	BO	591	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
28	Bosnia and Herzegovina	BA	387	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
29	Botswana	BW	267	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
30	Brazil	BR	55	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
31	British Indian Ocean Territory	IO	246	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
32	Brunei Darussalam	BN	673	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
33	Bulgaria	BG	359	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
34	Burkina Faso	BF	226	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
35	Burundi	BI	257	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
36	Cambodia	KH	855	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
37	Cameroon	CM	237	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
38	Canada	CA	1	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
39	Cape Verde	CV	238	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
40	Cayman Islands	KY	 345	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
41	Central African Republic	CF	236	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
42	Chad	TD	235	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
43	Chile	CL	56	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
44	China	CN	86	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
45	Christmas Island	CX	61	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
46	Cocos (Keeling) Islands	CC	61	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
47	Colombia	CO	57	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
48	Comoros	KM	269	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
49	Congo	CG	242	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
50	Congo, The Democratic Republic of the Congo	CD	243	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
51	Cook Islands	CK	682	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
52	Costa Rica	CR	506	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
53	Cote d'Ivoire	CI	225	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
54	Croatia	HR	385	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
55	Cuba	CU	53	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
56	Cyprus	CY	357	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
57	Czech Republic	CZ	420	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
58	Denmark	DK	45	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
59	Djibouti	DJ	253	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
60	Dominica	DM	1767	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
61	Dominican Republic	DO	1849	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
62	Ecuador	EC	593	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
63	Egypt	EG	20	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
64	El Salvador	SV	503	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
65	Equatorial Guinea	GQ	240	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
66	Eritrea	ER	291	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
67	Estonia	EE	372	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
68	Ethiopia	ET	251	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
69	Falkland Islands (Malvinas)	FK	500	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
70	Faroe Islands	FO	298	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
71	Fiji	FJ	679	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
72	Finland	FI	358	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
73	France	FR	33	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
74	French Guiana	GF	594	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
75	French Polynesia	PF	689	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
76	Gabon	GA	241	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
77	Gambia	GM	220	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
78	Georgia	GE	995	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
79	Germany	DE	49	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
80	Ghana	GH	233	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
81	Gibraltar	GI	350	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
82	Greece	GR	30	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
83	Greenland	GL	299	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
84	Grenada	GD	1473	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
85	Guadeloupe	GP	590	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
86	Guam	GU	1671	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
87	Guatemala	GT	502	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
88	Guernsey	GG	44	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
89	Guinea	GN	224	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
90	Guinea-Bissau	GW	245	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
91	Guyana	GY	595	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
92	Haiti	HT	509	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
93	Holy See (Vatican City State)	VA	379	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
94	Honduras	HN	504	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
95	Hong Kong	HK	852	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
96	Hungary	HU	36	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
97	Iceland	IS	354	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
98	India	IN	91	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
99	Indonesia	ID	62	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
100	Iran, Islamic Republic of Persian Gulf	IR	98	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
101	Iraq	IQ	964	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
102	Ireland	IE	353	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
103	Isle of Man	IM	44	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
104	Israel	IL	972	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
105	Italy	IT	39	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
106	Jamaica	JM	1876	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
107	Japan	JP	81	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
108	Jersey	JE	44	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
109	Jordan	JO	962	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
110	Kazakhstan	KZ	77	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
111	Kenya	KE	254	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
112	Kiribati	KI	686	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
113	Korea, Democratic People's Republic of Korea	KP	850	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
114	Korea, Republic of South Korea	KR	82	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
115	Kuwait	KW	965	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
116	Kyrgyzstan	KG	996	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
117	Laos	LA	856	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
118	Latvia	LV	371	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
119	Lebanon	LB	961	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
120	Lesotho	LS	266	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
121	Liberia	LR	231	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
122	Libyan Arab Jamahiriya	LY	218	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
123	Liechtenstein	LI	423	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
124	Lithuania	LT	370	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
125	Luxembourg	LU	352	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
126	Macao	MO	853	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
127	Macedonia	MK	389	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
128	Madagascar	MG	261	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
129	Malawi	MW	265	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
130	Malaysia	MY	60	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
131	Maldives	MV	960	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
132	Mali	ML	223	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
133	Malta	MT	356	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
134	Marshall Islands	MH	692	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
135	Martinique	MQ	596	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
136	Mauritania	MR	222	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
137	Mauritius	MU	230	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
138	Mayotte	YT	262	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
139	Mexico	MX	52	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
140	Micronesia, Federated States of Micronesia	FM	691	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
141	Moldova	MD	373	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
142	Monaco	MC	377	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
143	Mongolia	MN	976	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
144	Montenegro	ME	382	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
145	Montserrat	MS	1664	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
146	Morocco	MA	212	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
147	Mozambique	MZ	258	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
148	Myanmar	MM	95	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
149	Namibia	NA	264	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
150	Nauru	NR	674	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
151	Nepal	NP	977	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
152	Netherlands	NL	31	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
153	Netherlands Antilles	AN	599	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
154	New Caledonia	NC	687	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
155	New Zealand	NZ	64	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
156	Nicaragua	NI	505	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
157	Niger	NE	227	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
158	Nigeria	NG	234	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
159	Niue	NU	683	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
160	Norfolk Island	NF	672	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
161	Northern Mariana Islands	MP	1670	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
162	Norway	NO	47	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
163	Oman	OM	968	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
164	Pakistan	PK	92	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
165	Palau	PW	680	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
166	Palestinian Territory, Occupied	PS	970	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
167	Panama	PA	507	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
168	Papua New Guinea	PG	675	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
169	Paraguay	PY	595	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
170	Peru	PE	51	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
171	Philippines	PH	63	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
172	Pitcairn	PN	872	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
173	Poland	PL	48	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
174	Portugal	PT	351	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
175	Puerto Rico	PR	1939	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
176	Qatar	QA	974	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
177	Romania	RO	40	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
178	Russia	RU	7	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
179	Rwanda	RW	250	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
180	Reunion	RE	262	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
181	Saint Barthelemy	BL	590	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
182	Saint Helena, Ascension and Tristan Da Cunha	SH	290	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
183	Saint Kitts and Nevis	KN	1869	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
184	Saint Lucia	LC	1758	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
185	Saint Martin	MF	590	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
186	Saint Pierre and Miquelon	PM	508	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
187	Saint Vincent and the Grenadines	VC	1784	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
188	Samoa	WS	685	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
189	San Marino	SM	378	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
190	Sao Tome and Principe	ST	239	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
191	Saudi Arabia	SA	966	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
192	Senegal	SN	221	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
193	Serbia	RS	381	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
194	Seychelles	SC	248	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
195	Sierra Leone	SL	232	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
196	Singapore	SG	65	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
197	Slovakia	SK	421	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
198	Slovenia	SI	386	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
199	Solomon Islands	SB	677	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
200	Somalia	SO	252	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
201	South Africa	ZA	27	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
202	South Sudan	SS	211	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
203	South Georgia and the South Sandwich Islands	GS	500	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
204	Spain	ES	34	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
205	Sri Lanka	LK	94	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
206	Sudan	SD	249	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
207	Suriname	SR	597	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
208	Svalbard and Jan Mayen	SJ	47	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
209	Swaziland	SZ	268	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
210	Sweden	SE	46	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
211	Switzerland	CH	41	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
212	Syrian Arab Republic	SY	963	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
213	Taiwan	TW	886	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
214	Tajikistan	TJ	992	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
215	Tanzania, United Republic of Tanzania	TZ	255	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
216	Thailand	TH	66	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
217	Timor-Leste	TL	670	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
218	Togo	TG	228	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
219	Tokelau	TK	690	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
220	Tonga	TO	676	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
221	Trinidad and Tobago	TT	1868	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
222	Tunisia	TN	216	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
223	Turkey	TR	90	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
224	Turkmenistan	TM	993	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
225	Turks and Caicos Islands	TC	1649	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
226	Tuvalu	TV	688	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
227	Uganda	UG	256	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
228	Ukraine	UA	380	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
229	United Arab Emirates	AE	971	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
230	United Kingdom	GB	44	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
231	United States	US	1	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
232	Uruguay	UY	598	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
233	Uzbekistan	UZ	998	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
234	Vanuatu	VU	678	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
235	Venezuela, Bolivarian Republic of Venezuela	VE	58	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
236	Vietnam	VN	84	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
237	Virgin Islands, British	VG	1284	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
238	Virgin Islands, U.S.	VI	1340	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
239	Wallis and Futuna	WF	681	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
240	Yemen	YE	967	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
241	Zambia	ZM	260	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
242	Zimbabwe	ZW	263	1	2023-05-09 00:50:35	2023-05-09 00:50:35	0
243	Britain	BRI	1234	0	2023-05-16 14:11:51	2023-05-16 14:12:44	0
\.


--
-- Data for Name: coupon; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.coupon (coupon_id, coupon_title, coupon_description, coupon_end_date, coupon_amount, coupon_minimum_spend, coupon_maximum_spend, coupon_usage_percoupon, coupon_usage_perx, coupon_usage_peruser, coupon_created_date, coupon_vender_id, coupon_code, coupon_status, individual_use, amount_type, created_at, updated_at, applied_to, start_date, minimum_amount) FROM stdin;
1	Bumper June	this offer is applicable only for the cat food	2023-06-30 00:00:00	15	\N	\N	\N	\N	\N	\N	0	X236243HF56	1	0	1	2023-05-16 11:25:58	2023-06-01 10:17:31	2	2023-05-31 00:00:00	10
2	test	Description	2023-08-04 00:00:00	30	\N	\N	\N	\N	\N	\N	0	test	1	0	2	2023-08-03 13:18:08	2023-08-04 07:17:55	2	2023-08-03 00:00:00	50
\.


--
-- Data for Name: coupon_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.coupon_category (id, coupon_id, category_id) FROM stdin;
\.


--
-- Data for Name: coupon_histories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.coupon_histories (id, order_id, coupon_id, user_id, coupon_code, discount, created_at, updated_at) FROM stdin;
1	7	1	11	X236243HF56	552.75	2023-06-03 11:33:24	2023-06-03 11:33:24
2	22	1	59	X236243HF56	26.25	2023-06-13 11:56:14	2023-06-13 11:56:14
\.


--
-- Data for Name: coupon_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.coupon_products (id, product_id, coupon_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: deligates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deligates (id, deligate_name, deligate_icon, deligate_status, created_at, updated_at, shipping_charge) FROM stdin;
\.


--
-- Data for Name: designations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.designations (id, user_id, user_type, designation, status, created_at, updated_at, deleted_at) FROM stdin;
\.


--
-- Data for Name: doctor_calender_temps; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.doctor_calender_temps (id, doctor_id, event_date, start_time, end_time, device_id, event_title, created_at, updated_at) FROM stdin;
2	1	2023-05-29	01:00:00	01:00:00	647ac1c10383a1685766593	morning	2023-06-03 04:31:34	2023-06-03 04:31:34
3	1	2023-05-29	02:30:00	08:00:00	647ac1c10383a1685766593	break	2023-06-03 04:32:30	2023-06-03 04:32:30
4	1	2023-06-05	00:30:00	02:00:00	647aee3e5261c1685777982	jujj	2023-06-03 07:40:00	2023-06-03 07:40:00
6	1	2023-05-28	01:00:00	02:00:00	648995db9fcae1686738395	\N	2023-06-14 10:27:15	2023-06-14 10:27:15
7	1	2023-06-14	01:00:00	13:00:00	648996589b4f21686738520	\N	2023-06-14 10:29:53	2023-06-14 10:29:53
14	1	2023-06-26	01:00:00	01:30:00	6493a786bb1c51687398278	\N	2023-06-22 01:45:07	2023-06-22 01:45:35
15	1	2023-06-26	00:00:00	01:00:00	64b629157dfba1689659669	\N	2023-07-18 05:54:40	2023-07-18 05:54:40
16	1	2023-07-04	00:00:00	00:30:00	64b8df886185a1689837448	\N	2023-07-20 07:18:01	2023-07-20 07:18:01
17	1	2023-07-04	01:00:00	01:30:00	64b8df886185a1689837448	\N	2023-07-20 07:18:08	2023-07-20 07:18:08
30	2	2023-08-01	14:30:00	19:00:00	64c272d1c52441690464977	\N	2023-07-27 13:36:40	2023-07-27 13:36:40
\.


--
-- Data for Name: doctor_calenders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.doctor_calenders (id, doctor_id, event_date, start_time, end_time, event_title, created_at, updated_at) FROM stdin;
5	1	2023-06-25	10:00:00	12:30:00	\N	2023-06-21 10:54:57	2023-06-21 10:54:57
6	1	2023-06-25	14:30:00	16:30:00	\N	2023-06-21 10:54:57	2023-06-21 10:54:57
4	1	2023-06-25	07:00:00	09:00:00	\N	2023-06-21 10:54:57	2023-06-22 01:44:48
7	1	2023-07-22	01:00:00	01:30:00	\N	2023-07-20 11:59:43	2023-07-20 11:59:43
8	1	2023-07-23	02:00:00	03:00:00	\N	2023-07-20 11:59:43	2023-07-20 11:59:43
9	1	2023-07-23	03:30:00	04:00:00	\N	2023-07-20 12:09:23	2023-07-20 12:09:23
10	1	2023-07-26	08:00:00	13:00:00	\N	2023-07-21 13:20:41	2023-07-21 13:20:41
11	1	2023-07-26	14:00:00	17:00:00	\N	2023-07-21 13:20:41	2023-07-21 13:20:41
12	1	2023-07-25	09:00:00	12:30:00	\N	2023-07-21 13:20:41	2023-07-21 13:20:41
13	2	2023-07-27	12:00:00	19:00:00	\N	2023-07-21 13:21:20	2023-07-21 13:21:20
14	2	2023-07-30	01:30:00	02:30:00	\N	2023-07-27 08:23:55	2023-07-27 08:23:55
15	2	2023-07-31	02:00:00	05:30:00	\N	2023-07-27 08:23:55	2023-07-27 08:23:55
16	1	2023-07-30	02:00:00	05:00:00	\N	2023-07-27 08:25:00	2023-07-27 08:25:00
17	1	2023-07-29	01:30:00	02:00:00	\N	2023-07-27 08:27:30	2023-07-27 08:27:30
18	2	2023-07-29	01:00:00	02:00:00	\N	2023-07-27 09:19:31	2023-07-27 09:19:31
19	1	2023-07-31	06:00:00	18:00:00	\N	2023-07-29 08:22:58	2023-07-29 08:22:58
20	1	2023-08-02	09:00:00	18:00:00	\N	2023-08-02 09:43:27	2023-08-02 09:43:27
21	1	2023-08-03	09:00:00	21:30:00	\N	2023-08-03 05:52:48	2023-08-03 05:52:48
22	3	2023-08-07	10:00:00	23:00:00	\N	2023-08-03 13:59:18	2023-08-03 13:59:18
23	3	2023-08-08	10:00:00	23:00:00	\N	2023-08-03 13:59:18	2023-08-03 13:59:18
24	1	2023-08-07	06:00:00	23:30:00	\N	2023-08-04 10:48:21	2023-08-04 10:48:21
\.


--
-- Data for Name: doctors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.doctors (id, name, sunday, sun_from, sun_to, monday, mon_from, mon_to, tuesday, tues_from, tues_to, wednesday, wed_from, wed_to, thursday, thurs_from, thurs_to, friday, fri_from, fri_to, saturday, sat_from, sat_to, vendor, active, deleted, created_at, updated_at, type, qualification, image, document) FROM stdin;
2	ABC	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	3	1	0	2023-07-21 13:21:20	2023-08-03 13:56:41	1	MBBS	\N	\N
3	Dr.Fathima	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	3	1	0	2023-08-03 13:59:18	2023-08-03 13:59:18	1	MBBS	169107115864cbb2b6e51cd_img.jpg	169107115864cbb2b6e5d52_doc.jpg
1	Philip	1	07:00 am	10:00 am	1	04:00 pm	08:00 pm	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	3	1	0	2023-05-11 01:15:10	2023-08-04 10:48:21	1	MBBS	\N	\N
\.


--
-- Data for Name: doggy_play_time_dates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.doggy_play_time_dates (id, vendor_id, service_id, date, price, total_seats, seats, guests_booking, time_start, time_end, deleted_at, created_at, updated_at) FROM stdin;
1	3	5	2023-08-01 12:17:00	200	15	0	0	12:17:00	12:17:00	\N	2023-08-01 12:17:00	2023-08-01 12:17:00
2	3	5	2023-08-02 12:17:00	200	15	0	0	12:17:00	12:17:00	\N	2023-08-01 12:17:00	2023-08-01 12:17:00
5	3	5	2023-08-05 10:31:43	200	5	0	0	10:31:43	10:31:43	\N	2023-08-01 12:17:00	2023-08-03 10:31:43
25	3	5	2023-08-04 12:53:50	200	5	0	0	12:53:50	12:53:50	\N	2023-08-04 12:53:50	2023-08-04 12:53:50
26	3	5	2023-08-09 12:34:03	120	10	0	0	12:34:03	12:34:03	\N	2023-08-05 12:34:03	2023-08-05 12:34:03
\.


--
-- Data for Name: doggy_play_time_temp_bookings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.doggy_play_time_temp_bookings (id, user_id, vendor_id, service_id, total, request_data, payment_id, payment_status, receipt_url, payment_response, created_at, updated_at) FROM stdin;
1	69	\N	5	200	{"user_id":69,"service_id":5,"pet_id":0,"pet_ids":["16"],"seats":"2","total":"200","vat":0,"discount":0,"paid_price":"200","grand_total":"200","date":"2023-08-02","status":0,"created_at":"2023-08-01 12:43:15"}	\N	\N	\N	\N	2023-08-01 12:43:15	2023-08-01 12:43:15
2	69	\N	5	200	{"user_id":69,"service_id":5,"pet_id":0,"pet_ids":["16"],"seats":"2","total":"200","vat":0,"discount":0,"paid_price":"200","grand_total":"200","date":"2023-08-02","status":0,"created_at":"2023-08-01 12:46:03"}	pi_3NaHxfBjsMxFtgBe1IUk1hyv_secret_wSvYlDntTVKV4MjkSznMvVyAg	\N	\N	\N	2023-08-01 12:46:03	2023-08-01 12:46:04
3	69	\N	5	400	{"user_id":69,"service_id":5,"pet_id":0,"pet_ids":["16"],"seats":"2","total":400,"vat":0,"discount":0,"paid_price":400,"grand_total":400,"date":"2023-08-03","status":0,"created_at":"2023-08-01 12:48:53"}	pi_3NaI0PBjsMxFtgBe1A3geqAa_secret_UdbnuHZQW3kQQ6F1uSJRx3xls	\N	\N	\N	2023-08-01 12:48:53	2023-08-01 12:48:54
4	77	\N	5	400	{"user_id":77,"service_id":5,"pet_id":0,"pet_ids":["11"],"seats":"2","total":400,"vat":0,"discount":0,"paid_price":400,"grand_total":400,"date":"2023-08-02","status":0,"created_at":"2023-08-02 06:20:49"}	pi_3NaYQPBjsMxFtgBe0d2cxzEQ_secret_fxOPTSQsAjH5151BBPLyMzuaO	\N	\N	\N	2023-08-02 06:20:49	2023-08-02 06:20:50
5	77	\N	5	400	{"user_id":77,"service_id":5,"pet_id":0,"pet_ids":["11"],"seats":"2","total":400,"vat":0,"discount":0,"paid_price":400,"grand_total":400,"date":"2023-08-02","status":0,"created_at":"2023-08-02 07:57:07"}	pi_3NaZvbBjsMxFtgBe1yb6hEZ5_secret_SAKBIlMHtG5PauYEYFWd9dOKH	\N	\N	\N	2023-08-02 07:57:07	2023-08-02 07:57:07
6	54	\N	5	400	{"user_id":54,"service_id":5,"pet_id":0,"pet_ids":["13"],"seats":"2","total":400,"vat":0,"discount":0,"paid_price":400,"grand_total":400,"date":"2023-08-02","status":0,"created_at":"2023-08-02 08:16:52"}	pi_3NaaEiBjsMxFtgBe1eLkNAYj_secret_mmjRtdaSxt3E70A8BgE2Cx5lA	\N	\N	\N	2023-08-02 08:16:52	2023-08-02 08:16:52
7	54	\N	5	400	{"user_id":54,"service_id":5,"pet_id":0,"pet_ids":["13"],"seats":"2","total":400,"vat":0,"discount":0,"paid_price":400,"grand_total":400,"date":"2023-08-03","status":0,"created_at":"2023-08-02 08:17:45"}	pi_3NaaFZBjsMxFtgBe0dNDcbyS_secret_mTHTaLit7Xi8Kxz8QZTjsiPwr	\N	\N	\N	2023-08-02 08:17:45	2023-08-02 08:17:45
8	54	\N	5	400	{"user_id":54,"service_id":5,"pet_id":0,"pet_ids":["13"],"seats":"2","total":400,"vat":0,"discount":0,"paid_price":400,"grand_total":400,"date":"2023-08-03","status":0,"created_at":"2023-08-02 09:07:50"}	pi_3Nab22BjsMxFtgBe0WZ0rDPw_secret_SKGOOlATuYQWx7M3cgisf2y37	\N	\N	\N	2023-08-02 09:07:50	2023-08-02 09:07:50
9	76	\N	5	200	{"user_id":76,"service_id":5,"pet_id":0,"pet_ids":["17"],"seats":"1","total":200,"vat":0,"discount":0,"paid_price":200,"grand_total":200,"date":"2023-08-05","status":0,"created_at":"2023-08-03 10:32:32"}	pi_3NaypYBjsMxFtgBe0le87AQb_secret_QyT7StjQHlmp46NhISPVVoC2I	\N	\N	\N	2023-08-03 10:32:32	2023-08-03 10:32:32
10	76	\N	5	200	{"user_id":76,"service_id":5,"pet_id":0,"pet_ids":["17"],"seats":"1","total":200,"vat":0,"discount":0,"paid_price":200,"grand_total":200,"date":"2023-08-05","status":0,"created_at":"2023-08-03 10:34:19"}	pi_3NayrHBjsMxFtgBe0nM39jh1_secret_qb2ze9emwW8r8J4XsY7tmBnLi	\N	\N	\N	2023-08-03 10:34:19	2023-08-03 10:34:19
11	76	\N	5	400	{"user_id":76,"service_id":5,"pet_id":0,"pet_ids":["17"],"seats":"2","total":400,"vat":0,"discount":0,"paid_price":400,"grand_total":400,"date":"2023-08-05","status":0,"created_at":"2023-08-03 10:34:26"}	pi_3NayrOBjsMxFtgBe0fogwKYT_secret_C4GnjpkLw2NN8zwO4eBxsQXcE	\N	\N	\N	2023-08-03 10:34:26	2023-08-03 10:34:26
12	76	\N	5	200	{"user_id":76,"service_id":5,"pet_id":0,"pet_ids":["17"],"seats":"1","total":200,"vat":0,"discount":0,"paid_price":200,"grand_total":200,"date":"2023-08-05","status":0,"created_at":"2023-08-03 10:34:31"}	pi_3NayrTBjsMxFtgBe02FRmecJ_secret_GUwMmyN5xwSqjD32rw0ttilbP	\N	\N	\N	2023-08-03 10:34:31	2023-08-03 10:34:32
13	76	\N	5	1000	{"user_id":76,"service_id":5,"pet_id":0,"pet_ids":["17"],"seats":"5","total":1000,"vat":0,"discount":0,"paid_price":1000,"grand_total":1000,"date":"2023-08-05","status":0,"created_at":"2023-08-03 10:34:39"}	pi_3NayrbBjsMxFtgBe06S8Vtb3_secret_TbmMs66mCAqow2aXsY8jezxen	\N	\N	\N	2023-08-03 10:34:39	2023-08-03 10:34:39
14	54	\N	5	240	{"user_id":54,"service_id":5,"pet_id":0,"pet_ids":["13"],"seats":"2","total":240,"vat":0,"discount":0,"paid_price":240,"grand_total":240,"date":"2023-08-09","status":5,"created_at":"2023-08-05 12:34:32"}	pi_3NbjgiBjsMxFtgBe1XIr8u1g_secret_Sd7ggZx1als3OwtPsp2h9nqvS	\N	\N	\N	2023-08-05 12:34:32	2023-08-05 12:34:32
15	54	\N	5	240	{"user_id":54,"service_id":5,"pet_id":0,"pet_ids":["13"],"seats":"2","total":240,"vat":0,"discount":0,"paid_price":240,"grand_total":240,"date":"2023-08-09","status":5,"created_at":"2023-08-07 06:26:00"}	pi_3NcMtABjsMxFtgBe0Ns8bH2B_secret_MJw4Ci95Eb0s3Ttjk2yBJiOvX	\N	\N	\N	2023-08-07 06:26:00	2023-08-07 06:26:00
16	54	\N	5	480	{"user_id":54,"service_id":5,"pet_id":0,"pet_ids":["24"],"seats":"4","total":480,"vat":0,"discount":0,"paid_price":480,"grand_total":480,"date":"2023-08-09","status":5,"created_at":"2023-08-07 18:52:28"}	pi_3NcYXYBjsMxFtgBe0o6CNbgO_secret_arbKvWu6dWGN2UKaUkQ1cXSvZ	\N	\N	\N	2023-08-07 18:52:28	2023-08-07 18:52:28
17	54	\N	5	240	{"user_id":54,"service_id":5,"pet_id":0,"pet_ids":["5"],"seats":"2","total":240,"vat":0,"discount":0,"paid_price":240,"grand_total":240,"date":"2023-08-09","status":5,"created_at":"2023-08-07 21:05:07"}	pi_3NcabvBjsMxFtgBe1ONEpW7e_secret_eF12zkhSBMB0cx9myXOoVcfPT	\N	\N	\N	2023-08-07 21:05:07	2023-08-07 21:05:07
18	54	\N	5	360	{"user_id":54,"service_id":5,"pet_id":0,"pet_ids":["21"],"seats":"3","total":360,"vat":0,"discount":0,"paid_price":360,"grand_total":360,"date":"2023-08-09","status":5,"created_at":"2023-08-07 21:18:36"}	pi_3NcaozBjsMxFtgBe0LwOIfUB_secret_yQ5UUyE5wASlqFa2JweOxWg2a	\N	\N	\N	2023-08-07 21:18:36	2023-08-07 21:18:37
19	54	\N	5	480	{"user_id":54,"service_id":5,"pet_id":0,"pet_ids":["21"],"seats":"4","total":480,"vat":0,"discount":0,"paid_price":480,"grand_total":480,"date":"2023-08-09","status":5,"created_at":"2023-08-07 21:21:05"}	pi_3NcarOBjsMxFtgBe1r1dbNGg_secret_k426tA1VBW0WsLKlKX9ObOYdN	\N	\N	\N	2023-08-07 21:21:05	2023-08-07 21:21:06
20	54	\N	5	480	{"user_id":54,"service_id":5,"pet_id":0,"pet_ids":["24"],"seats":"4","total":480,"vat":0,"discount":0,"paid_price":480,"grand_total":480,"date":"2023-08-09","status":5,"created_at":"2023-08-07 21:24:30"}	pi_3NcauhBjsMxFtgBe04SRE5wV_secret_10D7Szk1C5NyfM2CV5OEIYZwn	\N	\N	\N	2023-08-07 21:24:30	2023-08-07 21:24:31
21	54	\N	5	360	{"user_id":54,"service_id":5,"pet_id":0,"pet_ids":["24"],"seats":"3","total":360,"vat":0,"discount":0,"paid_price":360,"grand_total":360,"date":"2023-08-09","status":5,"created_at":"2023-08-07 21:31:30"}	pi_3Ncb1TBjsMxFtgBe0fhEOSCn_secret_shGLbNhzceOOAvmDejKT8Aa5r	\N	\N	\N	2023-08-07 21:31:30	2023-08-07 21:31:31
\.


--
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- Data for Name: faq; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.faq (id, title, description, created_by, updated_by, active, created_at, updated_at) FROM stdin;
1	Can we feed raw chicken to cat	No, raw chicken and its bones is harmful for cats	1	1	1	2023-05-16 14:19:12	2023-05-16 14:19:12
\.


--
-- Data for Name: favourite_moda_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.favourite_moda_items (id, fav_id, product_id, product_attribute_id, moda_sub_category, user_id, created_at, updated_at, moda_category) FROM stdin;
\.


--
-- Data for Name: favourite_modas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.favourite_modas (id, moda_id, user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: feeding_schedules; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.feeding_schedules (id, name, active, deleted, created_at, updated_at) FROM stdin;
1	Two meals each day	1	0	2023-05-11 01:13:11	2023-05-11 01:13:24
2	While training	1	0	2023-05-16 14:08:54	2023-05-16 14:08:54
\.


--
-- Data for Name: food_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.food_categories (id, name, image, banner_image, parent_id, active, deleted, sort_order, created_uid, updated_uid, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: food_category_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.food_category_products (id, food_category_id, food_product_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: food_headings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.food_headings (id, name, active, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: food_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.food_items (id, name, active, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: food_menu_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.food_menu_products (id, food_menu_id, food_product_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: food_product_combo_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.food_product_combo_items (id, food_product_combo_id, food_item_id, is_default, extra_price, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: food_product_combos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.food_product_combos (id, food_product_id, food_heading_id, is_required, min_select, max_select, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: food_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.food_products (id, vendor_id, shared_product, store_id, is_editable_by_outlets, product_name, regular_price, sale_price, is_veg, promotion, product_images, description, deleted, product_status, created_at, updated_at, pieces) FROM stdin;
\.


--
-- Data for Name: foods; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.foods (id, name, image, active, deleted, created_at, updated_at) FROM stdin;
1	Pellet	\N	1	0	2023-05-16 04:49:05	2023-05-16 04:49:05
2	Pet Treat	168423683864636a26c7798_img.png	1	0	2023-05-16 11:33:58	2023-05-16 11:34:12
3	test1	\N	1	0	2023-08-04 12:07:30	2023-08-04 12:07:30
4	test2	\N	1	0	2023-08-04 12:07:38	2023-08-04 12:07:38
5	test3	\N	1	0	2023-08-04 12:07:47	2023-08-04 12:07:47
6	test4	\N	1	0	2023-08-04 12:07:56	2023-08-04 12:07:56
\.


--
-- Data for Name: groomer_calender_temps; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.groomer_calender_temps (id, groomer_id, event_date, start_time, end_time, device_id, event_title, created_at, updated_at) FROM stdin;
2	1	2023-07-04	00:30:00	01:00:00	64b8dfdc702581689837532	\N	2023-07-20 07:19:10	2023-07-20 07:19:10
10	2	2023-08-07	00:00:00	23:30:00	64d09bf4cd8d91691393012	\N	2023-08-07 07:23:45	2023-08-07 07:23:45
11	2	2023-08-08	00:00:00	23:30:00	64d09bf4cd8d91691393012	\N	2023-08-07 07:23:53	2023-08-07 07:23:53
\.


--
-- Data for Name: groomer_calenders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.groomer_calenders (id, groomer_id, event_date, start_time, end_time, event_title, created_at, updated_at) FROM stdin;
1	1	2023-06-25	07:00:00	10:00:00	\N	2023-06-22 07:04:27	2023-06-22 07:04:27
2	1	2023-07-26	08:00:00	14:30:00	\N	2023-07-24 12:33:25	2023-07-24 12:33:25
3	1	2023-07-26	15:00:00	18:00:00	\N	2023-07-24 12:33:25	2023-07-24 12:33:25
4	1	2023-07-27	17:00:00	20:00:00	\N	2023-07-24 12:33:25	2023-07-24 12:33:25
5	1	2023-08-01	02:00:00	08:30:00	\N	2023-07-27 09:55:15	2023-07-27 09:55:15
6	1	2023-07-29	02:00:00	08:30:00	\N	2023-07-27 09:56:06	2023-07-27 09:56:06
8	2	2023-08-03	10:00:00	23:30:00	\N	2023-08-03 07:24:45	2023-08-03 07:26:33
9	2	2023-08-07	00:00:00	23:30:00	\N	2023-08-07 07:44:51	2023-08-07 07:44:51
10	2	2023-08-08	00:00:00	23:30:00	\N	2023-08-07 07:44:51	2023-08-07 07:44:51
\.


--
-- Data for Name: groomers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.groomers (id, name, sunday, sun_from, sun_to, monday, mon_from, mon_to, tuesday, tues_from, tues_to, wednesday, wed_from, wed_to, thursday, thurs_from, thurs_to, friday, fri_from, fri_to, saturday, sat_from, sat_to, vendor, active, deleted, created_at, updated_at, image) FROM stdin;
1	tom	1	01:00 am	01:30 am	0	00:00	00:00	0	00:00	00:00	1	08:30 am	04:30 pm	1	08:30 am	04:30 pm	0	00:00	00:00	0	00:00	00:00	3	1	0	2023-05-11 01:16:00	2023-07-27 09:56:06	\N
2	sahla Groomer	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	3	1	0	2023-08-03 07:20:21	2023-08-07 07:44:51	169104722164cb5535ccf23_img.jpg
\.


--
-- Data for Name: grooming_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.grooming_types (id, name, active, deleted, created_at, updated_at) FROM stdin;
1	Nail Clipping	1	0	2023-05-16 14:09:18	2023-05-16 14:09:18
2	Hair Trimming	1	0	2023-05-16 14:09:31	2023-05-16 14:10:18
3	test	0	0	2023-08-03 05:44:36	2023-08-03 05:44:57
\.


--
-- Data for Name: hair_colors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hair_colors (id, name, color, active, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: hash_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hash_tags (id, tag, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: help; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.help (id, title, description, created_by, updated_by, active, created_at, updated_at) FROM stdin;
1	How can I order the out of stock products	We will email you once it is back in stock and share the link to the product and you can order from there	1	1	1	2023-05-16 14:20:23	2023-05-16 14:20:23
2	How can start using the app	We began our Community Project two years ago with the goal of creating a stronger community at St PETER’S SCHOOL. We have been working to help families connect with each other and participate in our community life, including academic and social events. Building on our progress, we are now excited to announce the creation of the Community Engagement Committee. Its mission will be to continue our efforts to build a committed, dynamic, participatory, supportive, welcoming, and inclusive school community through four lines of work:\r\n\r\nWelcome: We want to work on giving a warm welcome to new families and fostering connections between all members of our community to create strong and lasting bonds.\r\nSchool and social events: We would like our community to participate in the organization of school events such as International Day, September’s Welcome Day, the Christmas Fair, Halloween, and the Book Fair or the upcoming Bonasport Competition. Additionally, we want to involve you in all social events that help us strengthen the St. Peter’s community.\r\nVolunteering: We love it when parents and family members participate in classes and organise activities in collaboration with teachers. Would you like to get involved?\r\nCommunication: One of our goals is to encourage community participation in the communication of school and social events.\r\nParents or family members interested in joining the committee can attend the informative morning coffee session on Wednesday 24th of May, at 15:00h or sign up by email at cescorcia@stpeters.es. We look forward to continuing to work together to build an even stronger and more vibrant community at St PETER’S.	1	1	1	2023-05-31 11:54:28	2023-05-31 11:54:28
3	Qs1	We began our Community Project two years ago with the goal of creating a stronger community at St PETER’S SCHOOL. We have been working to help families connect with each other and participate in our community life, including academic and social events. Building on our progress, we are now excited to announce the creation of the Community Engagement Committee. Its mission will be to continue our efforts to build a committed, dynamic, participatory, supportive, welcoming, and inclusive school community through four lines of work:\r\n\r\nWelcome: We want to work on giving a warm welcome to new families and fostering connections between all members of our community to create strong and lasting bonds.\r\nSchool and social events: We would like our community to participate in the organization of school events such as International Day, September’s Welcome Day, the Christmas Fair, Halloween, and the Book Fair or the upcoming Bonasport Competition. Additionally, we want to involve you in all social events that help us strengthen the St. Peter’s community.\r\nVolunteering: We love it when parents and family members participate in classes and organise activities in collaboration with teachers. Would you like to get involved?\r\nCommunication: One of our goals is to encourage community participation in the communication of school and social events.\r\nParents or family members interested in joining the committee can attend the informative morning coffee session on Wednesday 24th of May, at 15:00h or sign up by email at cescorcia@stpeters.es. We look forward to continuing to work together to build an even stronger and more vibrant community at St PETER’S.	1	1	1	2023-05-31 11:54:50	2023-05-31 11:54:50
4	Qs2	We began our Community Project two years ago with the goal of creating a stronger community at St PETER’S SCHOOL. We have been working to help families connect with each other and participate in our community life, including academic and social events. Building on our progress, we are now excited to announce the creation of the Community Engagement Committee. Its mission will be to continue our efforts to build a committed, dynamic, participatory, supportive, welcoming, and inclusive school community through four lines of work:\r\n\r\nWelcome: We want to work on giving a warm welcome to new families and fostering connections between all members of our community to create strong and lasting bonds.\r\nSchool and social events: We would like our community to participate in the organization of school events such as International Day, September’s Welcome Day, the Christmas Fair, Halloween, and the Book Fair or the upcoming Bonasport Competition. Additionally, we want to involve you in all social events that help us strengthen the St. Peter’s community.\r\nVolunteering: We love it when parents and family members participate in classes and organise activities in collaboration with teachers. Would you like to get involved?\r\nCommunication: One of our goals is to encourage community participation in the communication of school and social events.\r\nParents or family members interested in joining the committee can attend the informative morning coffee session on Wednesday 24th of May, at 15:00h or sign up by email at cescorcia@stpeters.es. We look forward to continuing to work together to build an even stronger and more vibrant community at St PETER’S.	1	1	1	2023-05-31 11:55:02	2023-05-31 11:55:02
5	Qs3	We began our Community Project two years ago with the goal of creating a stronger community at St PETER’S SCHOOL. We have been working to help families connect with each other and participate in our community life, including academic and social events. Building on our progress, we are now excited to announce the creation of the Community Engagement Committee. Its mission will be to continue our efforts to build a committed, dynamic, participatory, supportive, welcoming, and inclusive school community through four lines of work:\r\n\r\nWelcome: We want to work on giving a warm welcome to new families and fostering connections between all members of our community to create strong and lasting bonds.\r\nSchool and social events: We would like our community to participate in the organization of school events such as International Day, September’s Welcome Day, the Christmas Fair, Halloween, and the Book Fair or the upcoming Bonasport Competition. Additionally, we want to involve you in all social events that help us strengthen the St. Peter’s community.\r\nVolunteering: We love it when parents and family members participate in classes and organise activities in collaboration with teachers. Would you like to get involved?\r\nCommunication: One of our goals is to encourage community participation in the communication of school and social events.\r\nParents or family members interested in joining the committee can attend the informative morning coffee session on Wednesday 24th of May, at 15:00h or sign up by email at cescorcia@stpeters.es. We look forward to continuing to work together to build an even stronger and more vibrant community at St PETER’S.	1	1	1	2023-05-31 11:55:15	2023-05-31 11:55:15
\.


--
-- Data for Name: hide_posts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hide_posts (id, user_id, post_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: hide_stories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hide_stories (id, user_id, hidden_user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: industry_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.industry_types (id, name, active, deleted, sort_order, created_uid, updated_uid, created_at, updated_at) FROM stdin;
2	Pet toy	1	0	0	1	1	2023-05-16 13:53:46	2023-05-16 14:02:33
1	Pet Care	1	0	0	1	1	2023-05-10 12:48:36	2023-05-16 14:04:38
3	Pet Food	1	0	0	1	1	2023-05-16 14:04:49	2023-05-16 14:04:49
\.


--
-- Data for Name: insurance_providers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.insurance_providers (id, name, active, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: menu_item_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.menu_item_types (id, title, is_active, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: menu_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.menu_items (id, menu_id, menu_item_type_id, title, image, description, price, quantity, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: menus; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.menus (id, vendor_id, about, subtitle, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: message_privacies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.message_privacies (id, user_id, privacy_id, show_nottifcation, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0000_00_00_000000_create_websockets_statistics_entries_table	1
2	2014_10_12_000000_create_users_table	1
3	2014_10_12_100000_create_password_resets_table	1
4	2019_08_19_000000_create_failed_jobs_table	1
5	2019_12_14_000001_create_personal_access_tokens_table	1
6	2022_07_22_072324_create_country_models_table	1
7	2022_07_28_095424_create_category_table	1
8	2022_07_29_113349_create_products_table	1
9	2022_07_29_115922_create_product_attributes_table	1
10	2022_07_29_121226_create_product_images_table	1
11	2022_08_01_044301_add_deleted_to_country_table	1
12	2022_08_01_052546_create_industry_types_table	1
13	2022_08_01_072954_create_attributes_table	1
14	2022_08_01_081612_create_attribute_type_table	1
15	2022_08_01_105755_create_attribute_values_table	1
16	2022_08_03_162220_create_users_role_table	1
17	2022_08_04_085250_create_states_table	1
18	2022_08_04_085323_create_cities_table	1
19	2022_08_04_102446_create_stores_table	1
20	2022_08_04_153341_update_users_table	1
21	2022_08_05_041320_create_vendor_details	1
22	2022_08_05_044559_create_bank_details	1
23	2022_08_05_055145_create_store_images_table	1
24	2022_08_05_162828_add_active_to_users	1
25	2022_08_05_165055_add_deleted_to_users	1
26	2022_08_06_042655_add_industry_type_to_vendor_details	1
27	2022_08_06_052804_update_vendor_details_table	1
28	2022_08_06_053808_alter_table_vendor_details_change_chamber_of_commerce_doc	1
29	2022_08_06_071210_alter_product_attribute_add_extra	1
30	2022_08_06_072956_alter_product_images_add_attribute_id	1
31	2022_08_06_155049_update_bank_details_table	1
32	2022_08_10_034617_alter_table_vendor_details_change_homedelivery	1
33	2022_08_10_153155_create_app_banners	1
34	2022_08_11_065227_create_articles	1
35	2022_08_11_071259_create_faq	1
36	2022_08_11_162220_create_bank	1
37	2022_08_14_152538_create_contact_us_settings	1
38	2022_08_14_154810_create_settings	1
39	2022_08_14_160604_create_notifications	1
40	2022_08_16_151905_create_product	1
41	2022_08_16_160300_add_display_name_to_users	1
42	2022_08_16_160422_add_business_name_to_users	1
43	2022_08_16_163007_create_product_attribute	1
44	2022_08_16_163708_create_product_attribute_values	1
45	2022_08_17_105931_create_product_category	1
46	2022_08_17_111528_drop_product_attributes	1
47	2022_08_17_113326_create_product_selected_attribute_list	1
48	2022_08_17_114730_create_product_docs	1
49	2022_08_17_143257_create_order_products	1
50	2022_08_17_144802_create_product_specifications	1
51	2022_08_17_145318_create_product_variations	1
52	2022_08_19_041937_create_brand	1
53	2022_08_19_042907_add_deleted_to_brand	1
54	2022_08_19_103034_alter_table_product_attribute_change_attribute_type	1
55	2022_08_19_103645_alter_table_product_attribute_change_is_deleted	1
56	2022_08_19_121718_alter_table_product_attribute_values_change_attribute_value_color	1
57	2022_08_19_121948_alter_table_product_attribute_values_change_attribute_value_label	1
58	2022_08_19_124250_create_product_selected_attributes_table	1
59	2022_08_20_050413_add_brand_to_product	1
60	2022_08_23_124030_create_bank_code_types	1
61	2022_08_24_035518_create_store_managers_types	1
62	2022_08_24_081624_add_columns_to_users_table	1
63	2022_08_25_093923_create_posts_table	1
64	2022_08_25_102809_create_post_users_table	1
65	2022_08_26_075605_create_post_likes_table	1
66	2022_08_26_083919_create_post_comments_table	1
67	2022_08_26_094609_create_comment_taged_users_table	1
68	2022_08_26_120123_alter_post_commets_add_extra	1
69	2022_08_26_131152_create_comment_likes_table	1
70	2022_08_27_182018_add_store_id_to_product	1
71	2022_08_29_020455_add_vendor_to_users	1
72	2022_08_30_023652_add_commission_to_stores	1
73	2022_08_30_035602_create_store_likes_table	1
74	2022_08_30_035706_create_product_likes_table	1
75	2022_08_30_053123_create_user_follows_table	1
76	2022_08_30_083554_add_vendor_id_column_to_store_managers_types	1
77	2022_08_30_110300_alter_user_add_about_me	1
78	2022_08_30_113554_alter_post_add_post_status	1
79	2022_08_31_175858_add_verified_to_users	1
80	2022_09_01_093209_create_coupon	1
81	2022_09_02_042305_create_amount_type	1
82	2022_09_02_062335_add_applied_to_coupon	1
83	2022_09_02_070349_create_designation_table	1
84	2022_09_02_105714_add_columns_to_user_table	1
85	2022_09_02_151343_create_coupon_category	1
86	2022_09_02_162532_create_user_privileges_table	1
87	2022_09_03_060222_create_product_temp_image	1
88	2022_09_03_093842_alter_product_attribute_change_attribute_type	1
89	2022_09_04_035948_create_admin_designation	1
90	2022_09_04_144626_create_cart_table	1
91	2022_09_05_073828_add_tax_percentage_to_settings_table	1
92	2022_09_05_094102_remove_unique_phone_from_users_table	1
93	2022_09_06_011715_create_orders	1
94	2022_09_07_014840_add_start_date_coupon	1
95	2022_09_07_015521_add_minimum_amount_coupon	1
96	2022_09_08_010349_create_user_adresses_table	1
97	2022_09_08_024755_create_temp_order_products_table	1
98	2022_09_08_024821_create_temp_orders_table	1
99	2022_09_08_035231_alter_order_products	1
100	2022_09_08_042318_create_payment_report_table	1
101	2022_09_12_124711_drop_amount_type	1
102	2022_09_12_124846_amount_type	1
103	2022_09_13_043222_create_moda_main_categories_table	1
104	2022_09_13_043731_create_moda_sub_categories_table	1
105	2022_09_13_063112_create_hair_colors_table	1
106	2022_09_13_063148_create_skin_colors_table	1
107	2022_09_13_094928_alter_product_add_moda_categories	1
108	2022_09_13_100148_alter_users_add_extra	1
109	2022_09_14_052904_create_store_type_table	1
110	2022_09_14_072323_create_wallet_histories_table	1
111	2022_09_14_072738_alter_users_add_wallet_amount	1
112	2022_09_14_102301_create_my_moda_table	1
113	2022_09_14_104738_create_my_moda_items_table	1
114	2022_09_16_045220_create_post_saves_table	1
115	2022_09_17_060127_alter_posts_add_visibity	1
116	2022_09_19_041614_add_password_reset_code	1
117	2022_09_19_132546_create_help_table	1
118	2022_09_19_141934_add_land_mark	1
119	2022_09_20_094958_add_size_chart	1
120	2022_09_20_114010_add_store_type	1
121	2022_09_21_044300_alter_table_user_privileges_change_user_privileges	1
122	2022_09_21_063311_alter_post_add_extra_image_names	1
123	2022_09_22_062135_create_hide_posts_table	1
124	2022_09_23_043209_drop_brand_from_product	1
125	2022_09_23_043512_add_brand	1
126	2022_09_27_010402_alter_user_add_reset_otp	1
127	2022_09_29_082451_create_wallet_payment_report_table	1
128	2022_09_29_092516_alter_wallet_histories_table_add_pay_method	1
129	2022_10_04_014612_add_return_policy_fields_to_store_table	1
130	2022_10_04_021553_create_profile_bios_table	1
131	2022_10_06_050146_create_favourite_modas_table	1
132	2022_10_06_050331_create_favourite_moda_items_table	1
133	2022_10_06_051237_add_category_to_favourite_moda_items	1
134	2022_10_13_022919_create_coupon_histories_table	1
135	2022_10_13_023759_add_coupon_code_to_temp_order	1
136	2022_10_13_023815_add_coupon_code_to_order	1
137	2022_10_13_041211_alter_user_follows_add_request_status	1
138	2022_10_15_085230_create_stories_table	1
139	2022_10_15_093357_create_story_mentionsses_table	1
140	2022_10_17_092929_create_bad_words_table	1
141	2022_10_17_094023_alter_posts_add_is_exist_bad_word_details	1
142	2022_10_18_040929_create_hide_stories_table	1
143	2022_10_18_044111_create_block_users_table	1
144	2022_10_18_090055_create_user_reports_table	1
145	2022_10_18_123905_create_message_privacies_table	1
146	2022_10_18_124906_alter_user_add_message_privacy_settings	1
147	2022_10_21_013915_add_influencer_det_to_cart	1
148	2022_10_24_090639_create_story_likes_table	1
149	2022_10_24_100922_create_mute_stories_table	1
150	2022_10_28_013453_add_commission_to_users	1
151	2022_11_03_171934_alter_user_reports_add_problem_id	1
152	2022_11_04_125618_alter_stories_add_live_details	1
153	2022_11_05_032320_alter_product_add_return_fields	1
154	2022_11_07_024859_alter_settings_add_moda_commission	1
155	2022_11_08_013231_create_public_business_infos_table	1
156	2022_11_08_013303_create_hash_tags_table	1
157	2022_11_08_014755_add_public_business_info_to_user	1
158	2022_11_15_034933_alter_order_products_add_cols	1
159	2022_11_15_052452_alter_order_products_add_cols2	1
160	2022_11_15_083639_alter_post_comments_add_bad_words_col	1
161	2022_11_17_110723_create_user_locations	1
162	2022_11_17_112757_alter_posts_add_disable_comment	1
163	2022_11_22_010927_add_social_links_in_user	1
164	2022_11_22_012635_add_is_social_to_user	1
165	2022_11_22_013629_add_twitter_url_to_user	1
166	2022_11_23_162258_add_colors_to_my_moda	1
167	2022_11_23_170754_create_post_reports_table	1
168	2022_11_24_035925_create_story_views_table	1
169	2022_11_29_091420_create_post_files_table	1
170	2022_11_29_112711_create_user_favorites_table	1
171	2022_12_03_041816_create_nottification_tracks_table	1
172	2022_12_03_063824_alter_nottification_track_add_key_id	1
173	2022_12_06_010546_add_tiktok_url_to_user	1
174	2022_12_08_011010_create_story_reports_table	1
175	2022_12_12_033723_add_location_name_to_user_locations	1
176	2022_12_13_014746_add_influencer_det_to_temp_order_products	1
177	2022_12_13_014815_add_influencer_det_to_order_products	1
178	2022_12_13_142001_alter_stores_add_sort_order	1
179	2022_12_13_153929_alter_post_files_add_duration	1
180	2022_12_16_093416_create_user_profile_view_insights_table	1
181	2022_12_16_105646_create_post_view_insights_table	1
182	2022_12_27_082326_add_thumb_image_to_posts	1
183	2022_12_27_125550_update_user_address_table	1
184	2022_12_29_024630_alter_post_files_add_thumb_image	1
185	2023_01_03_052708_alter_post_files_add_hls	1
186	2023_01_21_074705_create_account_type_table	1
187	2023_01_21_075655_add_user_type_id_to_users_table	1
188	2023_01_21_094955_add_iban_code_to_bank_details	1
189	2023_01_23_075655_add_activity_type_id_to_users_table	1
190	2023_01_23_131043_create_activity_type_table	1
191	2023_01_24_032855_add_fields_to_user	1
192	2023_01_24_040319_add_address_to_users	1
193	2023_01_24_045910_create_user_vehicle_table	1
194	2023_02_22_075208_add_business_type_id_in_users_table	1
195	2023_02_22_190842_create_menus_table	1
196	2023_02_22_191206_create_menu_item_types_table	1
197	2023_02_22_191212_create_menu_items_table	1
198	2023_02_23_095622_create_wholesale_orders_table	1
199	2023_02_23_100849_create_wholesale_order_items_table	1
200	2023_02_24_053308_create_service_requests_table	1
201	2023_02_24_054539_create_service_request_images_table	1
202	2023_02_24_073249_create_service_request_status_descriptions_table	1
203	2023_02_24_102047_add_activity_id_in_activity_types_table	1
204	2023_03_03_013517_create_videos_table	1
205	2023_03_03_014631_create_photos_table	1
206	2023_03_04_005326_alter_wholesale_orders_add_admin_commission	1
207	2023_03_04_005543_alter_users_add_admin_commission_perc	1
208	2023_03_04_021943_alter_users_change_res_phone	1
209	2023_03_09_124202_add_residence_no	1
210	2023_04_05_041742_alter_table_users_add_rating_rated_count	1
211	2023_04_05_054716_alter_cart_add_user_id_default_value	1
212	2023_04_06_063001_create_coupon_products_table	1
213	2023_04_06_093320_alter_table_temp_orders_add_deligate	1
214	2023_04_10_064941_alter_orders_add_store_id	1
215	2023_04_11_115718_add_account_id_and_activity_id_columns	1
216	2023_04_13_055543_create_deligates_table	1
217	2023_04_13_074120_create_update_account_types	1
218	2023_04_14_090012_alter_order_and_temporder_add_deligate_to_integer	1
219	2023_04_17_050655_create_order_status_histroys_table	1
220	2023_04_17_115907_alter_payment_report_add_extra	1
221	2023_04_18_045607_alter_orders_add_order_otp	1
222	2023_04_19_042326_ater_product_likes_add_product_attribute_id	1
223	2023_04_19_051420_alter_orders_add_rating_fields	1
224	2023_04_20_131036_alter_user_add_banner_image	1
225	2023_04_27_061440_create_food_categories_table	1
226	2023_04_27_081152_create_food_products_table	1
227	2023_04_27_110429_create_food_category_products_table	1
228	2023_04_27_110441_create_food_menu_products_table	1
229	2023_04_28_055018_create_food_headings_table	1
230	2023_04_28_055056_create_food_items_table	1
231	2023_04_28_071321_alter_users_add_hide_profile	1
232	2023_04_28_111835_create_food_product_combos_table	1
233	2023_04_28_111843_create_food_product_combo_items_table	1
234	2023_04_29_104338_alter_orders_add_driver_muted	1
235	2023_04_29_123035_change_food_product_combo_items_constraint	1
236	2023_05_02_123034_alter_deligates_add_shipping_charge	1
237	2023_05_03_054833_alter_service_request_add_extra	1
238	2023_05_03_062139_add_pieces_to_food_products_table	1
239	2023_05_03_072823_create_cart_food_table	1
240	2023_05_09_014726_create_breeds_table	2
241	2023_05_09_014905_create_insurance_providers_table	2
242	2023_05_09_021728_create_my_pets_table	2
243	2023_05_10_003833_create_species_table	3
244	2023_05_10_003921_change_col_type_in_my_pets	3
245	2023_05_10_004104_alter_breeds_add_species	3
246	2023_05_10_021005_create_doctors_table	3
247	2023_05_10_111007_create_groomers_table	4
248	2023_05_10_180728_create_appointment_types_table	5
249	2023_05_11_003123_create_feeding_schedules_table	5
250	2023_05_11_003958_create_services_table	5
251	2023_05_11_011937_create_service_quotes_table	6
252	2023_05_11_114159_create_vendor_service_timings_table	7
253	2023_05_15_002505_alter_doctors_cols	8
254	2023_05_15_010530_alter_groomers_add_col	8
255	2023_05_15_011620_create_grooming_types_table	8
256	2023_05_15_013030_create_playtime_staffs_table	8
257	2023_05_15_023030_create_food_table	9
258	2023_05_16_053527_alter_service_quotes_add_cols	10
259	2023_05_16_061659_alter_service_quotes_add_cols_1	11
260	2023_05_20_025426_alter_cart_del_cols	12
261	2023_05_20_044403_alter_app_banners_add_cols	13
262	2023_05_22_014622_alter_address_table	14
263	2023_05_22_024709_alter_temp_order_products_add_cols	14
264	2023_05_22_024741_alter_order_products_add_cols1	14
265	2023_05_29_012937_alter_my_pets_add_col	15
266	2023_05_31_020328_alter_product_add_col	16
267	2023_06_01_020145_alter_notifications_table	17
268	2023_06_02_084427_create_doctor_calenders_table	18
269	2023_06_02_093337_create_doctor_calender_temps_table	18
270	2023_06_06_012222_alter_services_add_col	19
271	2023_06_08_021929_alter_my_pets_add_col1	20
272	2023_06_09_011908_create_room_types_table	21
273	2023_06_09_011956_create_appointment_times_table	21
274	2023_06_09_022614_alter_breeds_add_col	21
275	2023_06_15_012606_alter_service_quotes_add_col2	22
276	2023_06_17_033950_create_service_pets_table	23
277	2023_06_19_010946_create_contact_us_table	24
278	2023_06_20_005942_alter_service_quotes_add_col3	25
279	2023_06_20_010733_create_service_foods_table	25
280	2023_06_21_011905_create_groomer_calenders_table	26
281	2023_06_21_011930_create_groomer_calender_temps_table	26
282	2023_07_20_045159_create_temp_users_table	27
283	2023_07_20_140223_add_clug_column_in_category	28
284	2023_07_21_043728_add_slug_column_in_services	28
285	2023_07_21_103607_add_column_in_service_quotes	29
286	2023_07_26_101945_add_room_id_column_in_service_quotes	30
287	2023_07_27_052410_create_table_vendor_holiday_dates	31
288	2023_07_28_121401_create_doggy_play_time_table	32
289	2023_08_01_074201_add_seats_price_column_in_service_quotes	32
290	2023_08_01_081258_create_doggy_play_time_temp_bookings	32
291	2023_08_03_084950_add_change_mobile_columns_user_table	33
292	2023_08_03_124645_add_column_for_share_in_my_pets	34
\.


--
-- Data for Name: moda_main_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.moda_main_categories (id, name, created_at, updated_at) FROM stdin;
1	Head	2023-05-06 08:26:35	\N
2	Upper Body	2023-05-06 08:26:35	\N
3	Lower Body	2023-05-06 08:26:35	\N
4	Footwear	2023-05-06 08:26:35	\N
5	Makeup	2023-05-06 08:26:35	\N
6	Accessories	2023-05-06 08:26:35	\N
\.


--
-- Data for Name: moda_sub_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.moda_sub_categories (id, main_category, name, gender, image, active, sort_order, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mute_stories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mute_stories (id, user_id, mute_user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: my_moda; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.my_moda (id, user_id, date, created_at, updated_at, hair_color, skin_color) FROM stdin;
\.


--
-- Data for Name: my_moda_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.my_moda_items (id, my_moda_id, product_id, product_attribute_id, moda_sub_category, user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: my_pets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.my_pets (id, user_id, name, breed_id, sex, dob, weight, food, additional_notes, active, deleted, created_at, updated_at, species, image, medicine_instructions) FROM stdin;
1	2	Charlie	1	1	2023-01-01	6	Pedigree Pro		1	0	2023-05-11 01:03:38	2023-05-11 01:03:38	1	\N	\N
6	54	New	2	2	2022-12-05	2.5	Pedigree	a	1	0	2023-06-06 12:37:01	2023-06-06 12:37:01	1	1686055021647f286deb313_img.png	\N
4	46	New	2	2	2022-12-05	2.5	Pedigree	a	1	0	2023-06-06 09:18:23	2023-06-06 09:18:23	1	\N	\N
3	46	New	2	2	2022-12-05	2.5	Pedigree		1	0	2023-06-06 07:53:33	2023-06-06 07:53:33	1	1686038013647ee5fd0b19e_img.png	\N
2	2	New	2	2	2022-12-05	2.5	Pedigree		1	0	2023-06-05 04:02:25	2023-06-05 04:02:25	1	\N	\N
8	54	Jumbo	1	1	2022-12-05	49	jsjs		1	0	2023-06-08 05:47:35	2023-06-08 05:47:35	1	168620325564816b7749d22_img.jpg	
9	59	Dog	1	1	1970-01-01	10	Dog Food	Test	1	0	2023-06-17 08:59:56	2023-06-17 08:59:56	1	1686992396648d760c62dc0_img.jpg	
10	59	Cat	2	1	1970-01-01	4	Test	Rocky	1	0	2023-06-21 04:20:55	2023-06-21 04:20:55	2	168732125564927aa7a0058_img.jpg	
25	91	Jumbo	10	1	2023-08-01	5			1	1	2023-08-05 12:19:53	2023-08-05 12:19:56	1	169123799364ce3e690c35d_img.jpeg	
11	69	New updated	2	2	2022-12-05	2.5	Pedigree		1	1	2023-07-28 13:09:41	2023-07-28 13:09:54	1	\N	None
5	54	New	2	2	2022-12-05	2.5	Pedigree	a	1	1	2023-06-06 12:36:36	2023-07-29 06:37:57	1	\N	\N
7	54	Jumbo	1	0	2022-12-05	49	buscuit	sleeps a lot	1	1	2023-06-07 13:51:29	2023-07-29 06:38:43	1	168614588964808b618a62a_img.jpg	\N
13	54	Rambo	1	1	1970-01-01	4	milk		1	0	2023-07-29 12:40:51	2023-07-29 12:40:51	1	169063445164c508d386ed6_img.jpg	
15	77	Kitty	2	2	1970-01-01	10	Veg		1	1	2023-07-31 12:12:57	2023-08-01 06:20:04	2	169080557764c7a549abdcd_img.jpg	
16	69	New	2	2	2022-12-05	2.5	Pedigree		1	0	2023-08-01 12:43:02	2023-08-01 12:43:02	1	\N	None
14	76	ccv	2	1	1970-01-01	44	ff	vddv	1	1	2023-07-31 07:06:21	2023-08-03 06:05:54	2	169078718164c75d6da0b9e_img.jpg	
12	76	cocky1	2	2	2023-07-29	6	test		1	1	2023-07-29 11:55:15	2023-08-03 06:05:57	2	169063171564c4fe23933a1_img.png	\N
17	76	cocky	2	2	1970-01-01	1	normal	testing	1	0	2023-08-03 06:39:04	2023-08-03 08:55:41	2	169104474464cb4b8868c1e_img.jpg	
18	82	rocky	92	1	1970-01-01	10	test	Additional information	1	0	2023-08-03 12:44:01	2023-08-03 12:44:01	1	169106664164cba111478f2_img.jpg	
19	84	pets	190	1	2023-08-03	20	test	rttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffffrttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffffrttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffffrttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffffrttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffffrttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffffrttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffffrttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffffrttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffffrttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffffrttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffffrttttttttttttttttttttttttybgffffffffffffffffffffffffffffffffff	1	0	2023-08-03 13:44:19	2023-08-03 13:44:48	2	\N	\N
21	54	New	2	2	2022-12-05	2.5			1	0	2023-08-04 06:17:11	2023-08-04 06:17:11	1	\N	None
20	85	Pepper	190	2	1970-01-01	10		123	1	1	2023-08-04 05:39:30	2023-08-04 06:19:51	2	169112757064cc8f12785b4_img.jpg	
22	85	Pepper	187	2	2022-08-04	5		qwe	1	0	2023-08-04 06:31:25	2023-08-04 06:31:25	2	169113068564cc9b3dd0b2a_img.jpg	
26	91	Jumbo	10	1	2023-08-01	6			1	1	2023-08-05 12:22:02	2023-08-05 12:22:07	1	169123812264ce3eeaa0e11_img.jpeg	
23	85	GomezA	10	1	2022-08-02	6		1234	1	0	2023-08-04 08:07:58	2023-08-04 08:07:58	1	169113647864ccb1dee3c34_img.jpg	
24	54	Rocky	10	1	2022-08-01	6			1	0	2023-08-04 14:31:47	2023-08-04 14:31:47	1	169115950764cd0bd30bb21_img.jpg	
27	91	Jumbo	10	1	2023-08-01	6			1	1	2023-08-05 12:25:35	2023-08-05 12:26:23	1	169123833564ce3fbff1105_img.jpeg	
28	91	Jumbo	10	1	2023-08-01	6			1	1	2023-08-05 12:29:40	2023-08-05 12:29:43	1	169123858064ce40b4979ca_img.jpeg	
\.


--
-- Data for Name: my_pets_sharers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.my_pets_sharers (id, user_id, pet_id, created_at, updated_at) FROM stdin;
1	77	13	2023-08-04 14:05:42	2023-08-04 14:05:42
2	77	8	2023-08-04 14:32:35	2023-08-04 14:32:35
3	77	24	2023-08-04 14:38:57	2023-08-04 14:38:57
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notifications (id, description, title, image, created_at, updated_at) FROM stdin;
3	Description	Banners	16855382562023-05-31 16_32_57-Global Citizen Week_ Empowering Change for a Sustainable Future - St. Peters Sch.png	2023-05-31 13:04:00	\N
4	Description	Banners	16855382592023-05-31 16_32_57-Global Citizen Week_ Empowering Change for a Sustainable Future - St. Peters Sch.png	2023-05-31 13:04:00	\N
5	Test Notification	Test		2023-06-01 02:24:00	\N
\.


--
-- Data for Name: nottification_tracks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.nottification_tracks (id, type, from_user_id, to_user_id, firebase_node_id, created_at, updated_at, key_id) FROM stdin;
\.


--
-- Data for Name: order_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_products (id, order_id, product_id, product_attribute_id, product_type, quantity, price, discount, total, vendor_id, order_status, admin_commission, vendor_commission, shipping_charge, delivered_on, is_returned, ret_status, returned_on, ret_reason, ret_status_changed_on, ret_status_changed_by, grand_total, admin_commission_percentage) FROM stdin;
1	1	13	13	1	1	10	0	10	3	1	0	0	0	\N	0	0	\N	\N	\N	0	10	0
2	2	7	7	1	1	650	0	650	3	1	0	0	0	\N	0	0	\N	\N	\N	0	650	0
3	2	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
4	3	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
5	4	8	8	1	1	280	0	280	3	1	0	0	0	\N	0	0	\N	\N	\N	0	280	0
6	5	3	3	1	1	160	0	160	3	1	0	0	0	\N	0	0	\N	\N	\N	0	160	0
7	5	7	7	1	1	650	0	650	3	1	0	0	0	\N	0	0	\N	\N	\N	0	650	0
8	5	13	13	1	5	10	0	50	3	1	0	0	0	\N	0	0	\N	\N	\N	0	50	0
9	5	4	4	1	2	179	0	358	3	1	0	0	0	\N	0	0	\N	\N	\N	0	358	0
10	5	5	5	1	6	120	0	720	3	1	0	0	0	\N	0	0	\N	\N	\N	0	720	0
11	5	10	10	1	19	145	0	2755	3	1	0	0	0	\N	0	0	\N	\N	\N	0	2755	0
12	6	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
13	6	3	3	1	2	160	0	320	3	1	0	0	0	\N	0	0	\N	\N	\N	0	320	0
14	6	5	5	1	3	120	0	360	3	1	0	0	0	\N	0	0	\N	\N	\N	0	360	0
15	7	5	5	1	3	120	0	360	3	1	0	0	0	\N	0	0	\N	\N	\N	0	360	0
16	7	7	7	1	4	650	0	2600	3	1	0	0	0	\N	0	0	\N	\N	\N	0	2600	0
17	7	10	10	1	5	145	0	725	3	1	0	0	0	\N	0	0	\N	\N	\N	0	725	0
18	8	10	10	1	5	145	0	725	3	1	0	0	0	\N	0	0	\N	\N	\N	0	725	0
19	8	13	13	1	5	10	0	50	3	1	0	0	0	\N	0	0	\N	\N	\N	0	50	0
20	9	8	8	1	1	280	0	280	3	1	0	0	0	\N	0	0	\N	\N	\N	0	280	0
21	9	10	10	1	3	145	0	435	3	1	0	0	0	\N	0	0	\N	\N	\N	0	435	0
22	10	7	7	1	1	650	0	650	3	1	0	0	0	\N	0	0	\N	\N	\N	0	650	0
23	11	7	7	1	1	650	0	650	3	1	0	0	0	\N	0	0	\N	\N	\N	0	650	0
24	12	7	7	1	1	650	0	650	3	1	0	0	0	\N	0	0	\N	\N	\N	0	650	0
25	13	5	5	1	1	120	0	120	3	1	0	0	0	\N	0	0	\N	\N	\N	0	120	0
26	14	7	7	1	1	650	0	650	3	1	0	0	0	\N	0	0	\N	\N	\N	0	650	0
27	15	13	13	1	2	10	0	20	3	1	0	0	0	\N	0	0	\N	\N	\N	0	20	0
28	15	10	10	1	3	145	0	435	3	1	0	0	0	\N	0	0	\N	\N	\N	0	435	0
29	15	4	4	1	8	179	0	1432	3	1	0	0	0	\N	0	0	\N	\N	\N	0	1432	0
30	15	5	5	1	6	120	0	720	3	1	0	0	0	\N	0	0	\N	\N	\N	0	720	0
31	15	5	5	1	5	120	0	600	3	1	0	0	0	\N	0	0	\N	\N	\N	0	600	0
32	15	3	3	1	5	160	0	800	3	1	0	0	0	\N	0	0	\N	\N	\N	0	800	0
33	15	3	3	1	15	160	0	2400	3	1	0	0	0	\N	0	0	\N	\N	\N	0	2400	0
34	15	5	5	1	7	120	0	840	3	1	0	0	0	\N	0	0	\N	\N	\N	0	840	0
35	16	3	3	1	1	160	0	160	3	1	0	0	0	\N	0	0	\N	\N	\N	0	160	0
36	16	13	13	1	1	10	0	10	3	1	0	0	0	\N	0	0	\N	\N	\N	0	10	0
37	16	5	5	1	1	120	0	120	3	1	0	0	0	\N	0	0	\N	\N	\N	0	120	0
38	17	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
39	17	3	3	1	1	160	0	160	3	1	0	0	0	\N	0	0	\N	\N	\N	0	160	0
40	18	7	7	1	1	650	0	650	3	1	0	0	0	\N	0	0	\N	\N	\N	0	650	0
41	18	8	8	1	1	280	0	280	3	1	0	0	0	\N	0	0	\N	\N	\N	0	280	0
42	18	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
43	19	7	7	1	1	650	0	650	3	1	0	0	0	\N	0	0	\N	\N	\N	0	650	0
44	20	10	10	1	6	145	0	870	3	1	0	0	0	\N	0	0	\N	\N	\N	0	870	0
45	21	5	5	1	2	120	0	240	3	1	0	0	0	\N	0	0	\N	\N	\N	0	240	0
46	22	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
47	22	13	13	1	3	10	0	30	3	1	0	0	0	\N	0	0	\N	\N	\N	0	30	0
48	23	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
49	23	5	5	1	2	120	0	240	3	1	0	0	0	\N	0	0	\N	\N	\N	0	240	0
50	23	12	14	2	2	19	0	38	3	1	0	0	0	\N	0	0	\N	\N	\N	0	38	0
51	23	4	4	1	1	179	0	179	3	1	0	0	0	\N	0	0	\N	\N	\N	0	179	0
52	24	10	10	1	2	145	0	290	3	1	0	0	0	\N	0	0	\N	\N	\N	0	290	0
53	25	8	8	1	1	280	0	280	3	1	0	0	0	\N	0	0	\N	\N	\N	0	280	0
54	26	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
55	27	7	7	1	2	650	0	1300	3	1	0	0	0	\N	0	0	\N	\N	\N	0	1300	0
56	27	8	8	1	1	280	0	280	3	1	0	0	0	\N	0	0	\N	\N	\N	0	280	0
57	28	6	6	1	2	450	0	900	3	1	0	0	0	\N	0	0	\N	\N	\N	0	900	0
58	28	7	7	1	3	650	0	1950	3	1	0	0	0	\N	0	0	\N	\N	\N	0	1950	0
59	29	12	14	2	2	19	0	38	3	1	0	0	0	\N	0	0	\N	\N	\N	0	38	0
60	30	10	10	1	4	145	0	580	3	1	0	0	0	\N	0	0	\N	\N	\N	0	580	0
61	30	13	13	1	4	10	0	40	3	1	0	0	0	\N	0	0	\N	\N	\N	0	40	0
62	31	10	10	1	5	145	0	725	3	1	0	0	0	\N	0	0	\N	\N	\N	0	725	0
63	32	13	13	1	3	10	0	30	3	1	0	0	0	\N	0	0	\N	\N	\N	0	30	0
64	32	12	14	2	3	19	0	57	3	1	0	0	0	\N	0	0	\N	\N	\N	0	57	0
65	33	13	13	1	3	10	0	30	3	1	0	0	0	\N	0	0	\N	\N	\N	0	30	0
66	34	8	8	1	2	280	0	560	3	1	0	0	0	\N	0	0	\N	\N	\N	0	560	0
67	35	8	8	1	1	280	0	280	3	1	0	0	0	\N	0	0	\N	\N	\N	0	280	0
68	36	7	7	1	2	650	0	1300	3	1	0	0	0	\N	0	0	\N	\N	\N	0	1300	0
69	37	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
70	37	12	14	2	1	19	0	19	3	1	0	0	0	\N	0	0	\N	\N	\N	0	19	0
71	38	13	13	1	5	10	0	50	3	1	0	0	0	\N	0	0	\N	\N	\N	0	50	0
72	39	7	7	1	2	650	0	1300	3	1	0	0	0	\N	0	0	\N	\N	\N	0	1300	0
73	40	13	13	1	2	10	0	20	3	1	0	0	0	\N	0	0	\N	\N	\N	0	20	0
74	41	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
75	42	12	14	2	1	19	0	19	3	1	0	0	0	\N	0	0	\N	\N	\N	0	19	0
76	43	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
77	44	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
78	45	13	13	1	1	10	0	10	3	1	0	0	0	\N	0	0	\N	\N	\N	0	10	0
79	46	12	14	2	1	19	0	19	3	1	0	0	0	\N	0	0	\N	\N	\N	0	19	0
80	47	8	8	1	1	280	0	280	3	1	0	0	0	\N	0	0	\N	\N	\N	0	280	0
81	48	12	14	2	1	19	0	19	3	1	0	0	0	\N	0	0	\N	\N	\N	0	19	0
82	49	8	8	1	1	280	0	280	3	1	0	0	0	\N	0	0	\N	\N	\N	0	280	0
83	50	12	14	2	1	19	0	19	3	1	0	0	0	\N	0	0	\N	\N	\N	0	19	0
84	51	12	14	2	1	19	0	19	3	1	0	0	0	\N	0	0	\N	\N	\N	0	19	0
85	52	13	13	1	5	10	0	50	3	1	0	0	0	\N	0	0	\N	\N	\N	0	50	0
86	53	12	14	2	1	19	0	19	3	1	0	0	0	\N	0	0	\N	\N	\N	0	19	0
87	54	13	13	1	1	10	0	10	3	1	0	0	0	\N	0	0	\N	\N	\N	0	10	0
88	55	13	13	1	1	10	0	10	3	1	0	0	0	\N	0	0	\N	\N	\N	0	10	0
89	56	13	13	1	1	10	0	10	3	1	0	0	0	\N	0	0	\N	\N	\N	0	10	0
90	57	13	13	1	1	10	0	10	3	1	0	0	0	\N	0	0	\N	\N	\N	0	10	0
91	57	12	14	2	2	19	0	38	3	1	0	0	0	\N	0	0	\N	\N	\N	0	38	0
92	57	3	3	1	4	160	0	640	3	1	0	0	0	\N	0	0	\N	\N	\N	0	640	0
93	57	6	6	1	8	450	0	3600	3	1	0	0	0	\N	0	0	\N	\N	\N	0	3600	0
94	57	8	8	1	1	280	0	280	3	1	0	0	0	\N	0	0	\N	\N	\N	0	280	0
95	57	13	13	1	3	10	0	30	3	1	0	0	0	\N	0	0	\N	\N	\N	0	30	0
96	58	13	13	1	2	10	0	20	3	1	0	0	0	\N	0	0	\N	\N	\N	0	20	0
97	59	10	10	1	1	145	0	145	3	1	0	0	0	\N	0	0	\N	\N	\N	0	145	0
98	60	13	13	1	1	10	0	10	3	1	0	0	0	\N	0	0	\N	\N	\N	0	10	0
99	61	13	13	1	1	10	0	10	3	1	0	0	0	\N	0	0	\N	\N	\N	0	10	0
\.


--
-- Data for Name: order_status_histroys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_status_histroys (id, order_id, order_status, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (order_id, invoice_id, user_id, address_id, total, vat, discount, grand_total, payment_mode, status, booking_date, total_qty, total_items_qty, oder_type, admin_commission, vendor_commission, shipping_charge, created_at, updated_at, coupon_code, coupon_id, store_id, request_deligate, order_otp, driver_id, driver_rating, driver_review, store_rating, store_review, store_viewed, driver_viewed) FROM stdin;
1	2647863fe27ce01685611518	2	1	10	0	0	10	3	1	2023-06-01 09:25:46	1	1	0	0	0	0	2023-06-01 09:25:46	2023-06-01 09:25:46	\N	0	0	0	\N	0	0	\N	0	\N	0	0
2	11647873a357e891685615523	11	1	795	0	0	795	2	1	2023-06-01 10:32:32	2	2	0	0	0	0	2023-06-01 10:32:32	2023-06-01 10:32:32	\N	0	0	0	\N	0	0	\N	0	\N	0	0
3	4864799c1a341081685691418	48	1	145	0	0	145	2	1	2023-06-02 07:37:29	1	1	0	0	0	0	2023-06-02 07:37:29	2023-06-02 07:37:29	\N	0	0	0	\N	0	0	\N	0	\N	0	0
4	496479a36f5d0211685693295	49	7	280	0	0	280	2	1	2023-06-02 08:08:35	1	1	0	0	0	0	2023-06-02 08:08:35	2023-06-02 08:08:35	\N	0	0	0	\N	0	0	\N	0	\N	0	0
5	26479e2366dc6d1685709366	2	1	4693	0	0	4693	2	1	2023-06-02 12:38:31	6	34	0	0	0	0	2023-06-02 12:38:31	2023-06-02 12:38:31	\N	0	0	0	\N	0	0	\N	0	\N	0	0
6	50647b14eb153701685787883	50	1	825	0	0	825	2	1	2023-06-03 10:25:05	3	6	0	0	0	0	2023-06-03 10:25:05	2023-06-03 10:25:05	\N	0	0	0	\N	0	0	\N	0	\N	0	0
7	11647b24e6773481685791974	11	1	3685	0	552.75	3132.25	2	1	2023-06-03 11:33:24	3	12	0	0	0	0	2023-06-03 11:33:24	2023-06-03 11:33:24	X236243HF56	1	0	0	\N	0	0	\N	0	\N	0	0
8	2647d7265c9cce1685942885	2	1	775	0	0	780	3	1	2023-06-05 05:30:14	2	10	0	0	0	0	2023-06-05 05:30:14	2023-06-05 05:30:14	\N	0	0	0	\N	0	0	\N	0	\N	0	0
9	53647d7dcf38e8b1685945807	53	11	715	0	0	720	2	1	2023-06-05 06:17:28	2	4	0	0	0	0	2023-06-05 06:17:28	2023-06-05 06:17:28	\N	0	0	0	\N	0	0	\N	0	\N	0	0
10	53647d8b30523821685949232	53	11	650	0	0	655	2	1	2023-06-05 07:14:19	1	1	0	0	0	0	2023-06-05 07:14:19	2023-06-05 07:14:19	\N	0	0	0	\N	0	0	\N	0	\N	0	0
11	53647d8c2b574801685949483	53	11	650	0	0	655	2	1	2023-06-05 07:18:31	1	1	0	0	0	0	2023-06-05 07:18:31	2023-06-05 07:18:31	\N	0	0	0	\N	0	0	\N	0	\N	0	0
12	53647d8d8e1a4f81685949838	53	11	650	0	0	655	2	1	2023-06-05 07:24:22	1	1	0	0	0	0	2023-06-05 07:24:22	2023-06-05 07:24:22	\N	0	0	0	\N	0	0	\N	0	\N	0	0
13	53647d986737d3f1685952615	53	11	120	0	0	125	2	1	2023-06-05 08:10:40	1	1	0	0	0	0	2023-06-05 08:10:40	2023-06-05 08:10:40	\N	0	0	0	\N	0	0	\N	0	\N	0	0
15	2647eecab586f01686039723	2	1	7247	0	0	7252	3	1	2023-06-06 08:23:23	8	51	0	0	0	0	2023-06-06 08:23:23	2023-06-06 08:23:24	\N	0	0	0	\N	0	0	\N	0	\N	0	0
16	2647f15a8801551686050216	2	1	290	0	0	295	2	1	2023-06-06 11:18:14	3	3	0	0	0	0	2023-06-06 11:18:14	2023-06-06 11:18:14	\N	0	0	0	\N	0	0	\N	0	\N	0	0
17	2647f179d7fc9a1686050717	2	1	305	0	0	310	2	1	2023-06-06 11:25:48	2	2	0	0	0	0	2023-06-06 11:25:48	2023-06-06 11:25:48	\N	0	0	0	\N	0	0	\N	0	\N	0	0
21	596487e7ff6d5f41686628351	59	15	240	12	0	262	2	1	2023-06-13 03:52:55	1	2	0	0	0	10	2023-06-13 03:52:55	2023-06-13 03:52:55	\N	0	0	0	\N	0	0	\N	0	\N	0	0
14	54647da292d15551685955218	54	12	650	0	0	655	2	4	2023-06-05 08:53:55	1	1	0	0	0	0	2023-06-05 08:53:55	2023-06-07 05:03:03	\N	0	0	0	\N	0	0	\N	0	\N	0	0
22	596488593f218281686657343	59	15	175	8.75	26.25	167.5	2	1	2023-06-13 11:56:14	2	4	0	0	0	10	2023-06-13 11:56:14	2023-06-13 11:56:14	X236243HF56	1	0	0	\N	0	0	\N	0	\N	0	0
23	606489c14863c071686749512	60	1	602	30.1	0	642.1	2	1	2023-06-14 13:33:28	4	6	0	0	0	10	2023-06-14 13:33:28	2023-06-14 13:33:28	\N	0	0	0	\N	0	0	\N	0	\N	0	0
18	5464801fea5f13d1686118378	54	12	1075	0	0	1080	2	4	2023-06-07 06:13:34	3	3	0	0	0	0	2023-06-07 06:13:34	2023-06-07 06:14:43	\N	0	0	0	\N	0	0	\N	0	\N	0	0
24	616489cdc533b9d1686752709	61	1	290	14.5	0	314.5	2	1	2023-06-14 14:25:42	1	2	0	0	0	10	2023-06-14 14:25:42	2023-06-14 14:25:42	\N	0	0	0	\N	0	0	\N	0	\N	0	0
19	546480239b6cc501686119323	54	12	650	0	0	655	2	3	2023-06-07 06:29:03	1	1	0	0	0	0	2023-06-07 06:29:03	2023-06-07 06:40:05	\N	0	0	0	\N	0	0	\N	0	\N	0	0
20	596486e3fe912411686561790	59	15	870	43.5	0	923.5	2	1	2023-06-12 09:24:10	1	6	0	0	0	10	2023-06-12 09:24:10	2023-06-12 09:24:10	\N	0	0	0	\N	0	0	\N	0	\N	0	0
25	62648b2481b893b1686840449	62	1	280	14	0	304	2	1	2023-06-15 14:48:05	1	1	0	0	0	10	2023-06-15 14:48:05	2023-06-15 14:48:05	\N	0	0	0	\N	0	0	\N	0	\N	0	0
26	62648b25ff657601686840831	62	1	145	7.25	0	162.25	2	1	2023-06-15 14:54:31	1	1	0	0	0	10	2023-06-15 14:54:31	2023-06-15 14:54:31	\N	0	0	0	\N	0	0	\N	0	\N	0	0
27	62648b26a6518f71686840998	62	1	1580	79	0	1669	2	1	2023-06-15 14:57:05	2	3	0	0	0	10	2023-06-15 14:57:05	2023-06-15 14:57:05	\N	0	0	0	\N	0	0	\N	0	\N	0	0
28	63648c1826dd6011686902822	63	1	2850	142.5	0	3002.5	2	1	2023-06-16 08:07:38	2	5	0	0	0	10	2023-06-16 08:07:38	2023-06-16 08:07:38	\N	0	0	0	\N	0	0	\N	0	\N	0	0
29	59648d3d4fb0e481686977871	59	15	38	1.9	0	49.9	2	1	2023-06-17 04:58:22	1	2	0	0	0	10	2023-06-17 04:58:22	2023-06-17 04:58:22	\N	0	0	0	\N	0	0	\N	0	\N	0	0
30	59648d7a392ceaa1686993465	59	16	620	31	0	661	2	1	2023-06-17 09:18:04	2	8	0	0	0	10	2023-06-17 09:18:04	2023-06-17 09:18:04	\N	0	0	0	\N	0	0	\N	0	\N	0	0
31	54648da51bd3cfc1687004443	54	12	725	36.25	0	771.25	2	1	2023-06-17 12:21:21	1	5	0	0	0	10	2023-06-17 12:21:21	2023-06-17 12:21:21	\N	0	0	0	\N	0	0	\N	0	\N	0	0
32	59648dac38aae001687006264	59	16	87	4.35	0	101.35	2	1	2023-06-17 12:51:23	2	6	0	0	0	10	2023-06-17 12:51:23	2023-06-17 12:51:23	\N	0	0	0	\N	0	0	\N	0	\N	0	0
33	5964925fd5603561687314389	59	16	30	1.5	0	41.5	2	1	2023-06-21 02:26:55	1	3	0	0	0	10	2023-06-21 02:26:55	2023-06-21 02:26:55	\N	0	0	0	\N	0	0	\N	0	\N	0	0
34	646492d4fabd2941687344378	64	17	560	28	0	598	2	1	2023-06-21 10:46:36	1	2	0	0	0	10	2023-06-21 10:46:36	2023-06-21 10:46:36	\N	0	0	0	\N	0	0	\N	0	\N	0	0
35	596492d7b89c3dd1687345080	59	16	280	14	0	304	2	1	2023-06-21 10:58:22	1	1	0	0	0	10	2023-06-21 10:58:22	2023-06-21 10:58:22	\N	0	0	0	\N	0	0	\N	0	\N	0	0
36	596492f60d1bb981687352845	59	16	1300	65	0	1375	2	1	2023-06-21 13:07:45	1	2	0	0	0	10	2023-06-21 13:07:45	2023-06-21 13:07:45	\N	0	0	0	\N	0	0	\N	0	\N	0	0
52	6964c1f66874a3b1690433128	69	1	50	2.5	0	62.5	2	0	2023-07-27 04:45:38	1	5	0	0	0	10	2023-07-27 04:45:38	2023-07-27 04:45:38	\N	0	0	0	\N	0	0	\N	0	\N	0	0
43	5464c0c9f595fe51690356213	54	14	145	7.25	0	162.25	2	4	2023-07-26 07:23:51	1	1	0	0	0	10	2023-07-26 07:23:51	2023-07-26 07:46:35	\N	0	0	0	\N	0	0	\N	0	\N	0	0
37	6664b6420a468961689666058	66	18	164	8.2	0	182.2	2	4	2023-07-18 07:41:17	2	2	0	0	0	10	2023-07-18 07:41:17	2023-07-18 07:43:41	\N	0	0	0	\N	0	0	\N	0	\N	0	0
53	5464c24edbcf2391690455771	54	23	19	0.95	0	29.95	2	1	2023-07-27 11:03:15	1	1	0	0	0	10	2023-07-27 11:03:15	2023-07-28 09:19:53	\N	0	0	0	\N	0	0	\N	0	\N	0	0
42	5464c0ba57c66051690352215	54	14	19	0.95	0	29.95	2	4	2023-07-26 06:17:15	1	1	0	0	0	10	2023-07-26 06:17:15	2023-07-26 10:25:09	\N	0	0	0	\N	0	0	\N	0	\N	0	0
38	7164ba8b6ee264e1689946990	71	20	50	2.5	0	62.5	2	4	2023-07-21 13:48:41	1	5	0	0	0	10	2023-07-21 13:48:41	2023-07-21 13:54:23	\N	0	0	0	\N	0	0	\N	0	\N	0	0
39	5464bfb2fbede091690284795	54	14	1300	65	0	1375	2	1	2023-07-25 11:33:42	1	2	0	0	0	10	2023-07-25 11:33:42	2023-07-25 11:33:42	\N	0	0	0	\N	0	0	\N	0	\N	0	0
40	7164bfc8b3a6ee01690290355	71	20	20	1	0	31	2	3	2023-07-25 13:06:11	1	2	0	0	0	10	2023-07-25 13:06:11	2023-07-25 13:07:31	\N	0	0	0	\N	0	0	\N	0	\N	0	0
45	5464c0f4e95a2751690367209	54	14	10	0.5	0	20.5	2	2	2023-07-26 10:27:06	1	1	0	0	0	10	2023-07-26 10:27:06	2023-07-26 10:33:57	\N	0	0	0	\N	0	0	\N	0	\N	0	0
46	5464c0ff35dd3dd1690369845	54	14	19	0.95	0	29.95	2	1	2023-07-26 11:11:04	1	1	0	0	0	10	2023-07-26 11:11:04	2023-07-26 11:11:04	\N	0	0	0	\N	0	0	\N	0	\N	0	0
41	7164bfc98d57ee81690290573	71	20	145	7.25	0	162.25	2	4	2023-07-25 13:09:53	1	1	0	0	0	10	2023-07-25 13:09:53	2023-07-25 13:13:15	\N	0	0	0	\N	0	0	\N	0	\N	0	0
54	7564c42417f15ba1690575895	75	26	10	0.5	0	20.5	2	0	2023-07-28 20:26:10	1	1	0	0	0	10	2023-07-28 20:26:10	2023-07-28 20:26:10	\N	0	0	0	\N	0	0	\N	0	\N	0	0
47	5464c0ffd0addee1690370000	54	14	280	14	0	304	2	1	2023-07-26 11:13:42	1	1	0	0	0	10	2023-07-26 11:13:42	2023-07-26 11:13:42	\N	0	0	0	\N	0	0	\N	0	\N	0	0
44	5464c0cce0805631690356960	54	14	145	7.25	0	162.25	2	4	2023-07-26 07:36:21	1	1	0	0	0	10	2023-07-26 07:36:21	2023-07-26 07:41:42	\N	0	0	0	\N	0	0	\N	0	\N	0	0
48	5464c100db4db891690370267	54	14	19	0.95	0	29.95	2	1	2023-07-26 11:18:08	1	1	0	0	0	10	2023-07-26 11:18:08	2023-07-26 11:18:08	\N	0	0	0	\N	0	0	\N	0	\N	0	0
49	5464c1015e5dfb61690370398	54	14	280	14	0	304	2	1	2023-07-26 11:20:15	1	1	0	0	0	10	2023-07-26 11:20:15	2023-07-26 11:20:15	\N	0	0	0	\N	0	0	\N	0	\N	0	0
50	5464c10eb88f6c71690373816	54	14	19	0.95	0	29.95	2	1	2023-07-26 12:17:15	1	1	0	0	0	10	2023-07-26 12:17:15	2023-07-26 12:17:15	\N	0	0	0	\N	0	0	\N	0	\N	0	0
57	6964cc266e91e161691100782	69	32	4598	229.9	0	4837.9	2	0	2023-08-03 22:13:21	6	19	0	0	0	10	2023-08-03 22:13:21	2023-08-03 22:13:21	\N	0	0	0	\N	0	0	\N	0	\N	0	0
51	5464c12179c4a431690378617	54	23	19	0.95	0	29.95	2	1	2023-07-26 13:37:26	1	1	0	0	0	10	2023-07-26 13:37:26	2023-07-26 13:38:18	\N	0	0	0	\N	0	0	\N	0	\N	0	0
58	8264cd01bdb13901691156925	82	34	20	0	0	20	2	0	2023-08-04 13:49:02	1	2	0	0	0	0	2023-08-04 13:49:02	2023-08-04 13:49:02	\N	0	0	0	\N	0	0	\N	0	\N	0	0
55	7564c4db68b618b1690622824	75	26	10	0.5	0	20.5	2	4	2023-07-29 09:27:27	1	1	0	0	0	10	2023-07-29 09:27:27	2023-07-29 10:16:29	\N	0	0	0	\N	0	0	\N	0	\N	0	0
56	7564c4e757dc7bb1690625879	75	26	10	0.5	0	20.5	2	0	2023-07-29 10:18:16	1	1	0	0	0	10	2023-07-29 10:18:16	2023-07-29 10:18:16	\N	0	0	0	\N	0	0	\N	0	\N	0	0
59	5464ce29e9c61eb1691232745	54	25	145	0	0	145	2	0	2023-08-05 10:52:57	1	1	0	0	0	0	2023-08-05 10:52:57	2023-08-05 10:52:57	\N	0	0	0	\N	0	0	\N	0	\N	0	0
60	8964ce81156f3501691255061	89	42	10	0	0	10	2	0	2023-08-05 17:04:41	1	1	0	0	0	0	2023-08-05 17:04:41	2023-08-05 17:04:41	\N	0	0	0	\N	0	0	\N	0	\N	0	0
61	9264d0ba2f9a8301691400751	92	43	10	0	0	10	2	0	2023-08-07 09:32:48	1	1	0	0	0	0	2023-08-07 09:32:48	2023-08-07 09:32:48	\N	0	0	0	\N	0	0	\N	0	\N	0	0
\.


--
-- Data for Name: password_resets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.password_resets (email, token, created_at) FROM stdin;
\.


--
-- Data for Name: payment_report; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment_report (id, transaction_id, payment_status, user_id, ref_id, amount, method_type, vat, wallet_amount_used, created_at, updated_at, payment_response) FROM stdin;
1	1164783b73385c91685601139	P	11	pi_3NE53XBjsMxFtgBe1ma0fgm7	145.00	1	0.00	0.00	2023-06-01 06:32:19	\N	\N
2	1164785d1b3d53f1685609755	P	11	pi_3NE7IVBjsMxFtgBe0rduEJnI	795.00	1	0.00	0.00	2023-06-01 08:55:55	\N	\N
3	1164785d3cd85621685609788	P	11	pi_3NE7J3BjsMxFtgBe1jd3jeFU	795.00	1	0.00	0.00	2023-06-01 08:56:29	\N	\N
4	1164785d9524bea1685609877	P	11	pi_3NE7KTBjsMxFtgBe1rJTc6Ma	795.00	1	0.00	0.00	2023-06-01 08:57:57	\N	\N
5	1164785d99258241685609881	P	11	pi_3NE7KXBjsMxFtgBe16GWrkms	795.00	1	0.00	0.00	2023-06-01 08:58:01	\N	\N
6	1164785dffede3f1685609983	P	11	pi_3NE7MCBjsMxFtgBe1O4JKYP7	795.00	1	0.00	0.00	2023-06-01 08:59:44	\N	\N
7	1164785e079df441685609991	P	11	pi_3NE7MJBjsMxFtgBe17lin10K	795.00	1	0.00	0.00	2023-06-01 08:59:52	\N	\N
8	1164785e0d0fdfc1685609997	P	11	pi_3NE7MPBjsMxFtgBe0ePpmUBM	795.00	1	0.00	0.00	2023-06-01 08:59:57	\N	\N
9	2647863fe27ce01685611518	A	2	pi_3NE7kwBjsMxFtgBe1Ll1DNf9	10.00	1	0.00	0.00	2023-06-01 09:25:18	2023-06-01 09:25:46	\N
10	1164786926bb8671685612838	P	11	pi_3NE86EBjsMxFtgBe0gVaXYdL	795.00	1	0.00	0.00	2023-06-01 09:47:19	\N	\N
11	11647869f6781e61685613046	P	11	pi_3NE89aBjsMxFtgBe1lS1Dx14	795.00	1	0.00	0.00	2023-06-01 09:50:46	\N	\N
12	1164786fab859ed1685614507	P	11	pi_3NE8X9BjsMxFtgBe1DgbibWR	795.00	1	0.00	0.00	2023-06-01 10:15:07	\N	\N
13	11647873a357e891685615523	A	11	pi_3NE8nXBjsMxFtgBe1Qs7h2Nx	795.00	1	0.00	0.00	2023-06-01 10:32:03	2023-06-01 10:32:32	\N
14	4864799c1a341081685691418	A	48	pi_3NESXeBjsMxFtgBe0GcHJEop	145.00	1	0.00	0.00	2023-06-02 07:36:58	2023-06-02 07:37:29	\N
15	496479a36f5d0211685693295	A	49	pi_3NET1vBjsMxFtgBe1fSBrqDk	280.00	1	0.00	0.00	2023-06-02 08:08:15	2023-06-02 08:08:35	\N
16	26479e1e4b678c1685709284	P	2	pi_3NEXBpBjsMxFtgBe1427SsTJ	4693.00	1	0.00	0.00	2023-06-02 12:34:45	\N	\N
17	26479e2366dc6d1685709366	A	2	pi_3NEXD8BjsMxFtgBe0fa03GiV	4693.00	1	0.00	0.00	2023-06-02 12:36:06	2023-06-02 12:38:31	\N
18	2647a20044252e1685725188	P	2	pi_3NEbKKBjsMxFtgBe16U2v8Dy	145.00	1	0.00	0.00	2023-06-02 16:59:48	\N	\N
19	2647a2063cfdb81685725283	P	2	pi_3NEbLsBjsMxFtgBe1P4TX7Mk	145.00	1	0.00	0.00	2023-06-02 17:01:24	\N	\N
20	2647a20a0157581685725344	P	2	pi_3NEbMqBjsMxFtgBe1ICC0YNH	145.00	1	0.00	0.00	2023-06-02 17:02:24	\N	\N
21	2647a20aab58a41685725354	P	2	pi_3NEbN1BjsMxFtgBe18Eh8MdV	145.00	1	0.00	0.00	2023-06-02 17:02:35	\N	\N
22	50647b13ecb51451685787628	P	50	pi_3NErZQBjsMxFtgBe12Vb4Y0p	825.00	1	0.00	0.00	2023-06-03 10:20:29	\N	\N
23	50647b14eb153701685787883	A	50	pi_3NErdXBjsMxFtgBe1s23BgMG	825.00	1	0.00	0.00	2023-06-03 10:24:43	2023-06-03 10:25:05	\N
24	11647b24e6773481685791974	A	11	pi_3NEshWBjsMxFtgBe0ApjkfOo	3132.25	1	0.00	0.00	2023-06-03 11:32:54	2023-06-03 11:33:24	\N
25	2647d7265c9cce1685942885	A	2	pi_3NFVxaBjsMxFtgBe1nly6v7A	780.00	1	0.00	0.00	2023-06-05 05:28:06	2023-06-05 05:30:14	\N
26	53647d7dcf38e8b1685945807	A	53	pi_3NFWihBjsMxFtgBe1418vDtK	720.00	1	0.00	0.00	2023-06-05 06:16:47	2023-06-05 06:17:28	\N
27	53647d8b30523821685949232	A	53	pi_3NFXbwBjsMxFtgBe064nfNPw	655.00	1	0.00	0.00	2023-06-05 07:13:52	2023-06-05 07:14:19	\N
28	53647d8c2b574801685949483	A	53	pi_3NFXfzBjsMxFtgBe06DvY78o	655.00	1	0.00	0.00	2023-06-05 07:18:03	2023-06-05 07:18:31	\N
29	53647d8d8e1a4f81685949838	A	53	pi_3NFXliBjsMxFtgBe09Gwm7Aq	655.00	1	0.00	0.00	2023-06-05 07:23:58	2023-06-05 07:24:22	\N
30	53647d986737d3f1685952615	A	53	pi_3NFYUVBjsMxFtgBe1ZwTsAVS	125.00	1	0.00	0.00	2023-06-05 08:10:15	2023-06-05 08:10:40	\N
31	54647da28bd91001685955211	P	54	pi_3NFZAOBjsMxFtgBe0cMM3Uvu	655.00	1	0.00	0.00	2023-06-05 08:53:32	\N	\N
32	54647da292d15551685955218	A	54	pi_3NFZAVBjsMxFtgBe1MPTw6LF	655.00	1	0.00	0.00	2023-06-05 08:53:39	2023-06-05 08:53:55	\N
33	2647db9f538a3d1685961205	P	2	pi_3NFaj3BjsMxFtgBe09PswSyI	5148.00	1	0.00	0.00	2023-06-05 10:33:25	\N	\N
34	2647ee853354161686038611	P	2	pi_3NFurXBjsMxFtgBe1E9oH29f	7252.00	1	0.00	0.00	2023-06-06 08:03:31	\N	\N
35	2647eecab586f01686039723	A	2	pi_3NFv9iBjsMxFtgBe0v3vcOGP	7252.00	1	0.00	0.00	2023-06-06 08:22:18	2023-06-06 08:23:24	\N
36	2647f0f73c39de1686048627	P	2	pi_3NFxT6BjsMxFtgBe0ri3A9m8	295.00	1	0.00	0.00	2023-06-06 10:50:28	\N	\N
37	2647f159c735ef1686050204	P	2	pi_3NFxsWBjsMxFtgBe1U1x7z2S	295.00	1	0.00	0.00	2023-06-06 11:16:44	\N	\N
38	2647f15a8801551686050216	A	2	pi_3NFxsiBjsMxFtgBe0fkHTwCo	295.00	1	0.00	0.00	2023-06-06 11:16:56	2023-06-06 11:18:14	\N
39	2647f179d7fc9a1686050717	A	2	pi_3NFy0nBjsMxFtgBe09OCSetj	310.00	1	0.00	0.00	2023-06-06 11:25:17	2023-06-06 11:25:48	\N
40	58647f1fefaf5ae1686052847	P	58	pi_3NFyZ9BjsMxFtgBe0q4YMXeg	125.00	1	0.00	0.00	2023-06-06 12:00:48	\N	\N
41	58647f1ff0d94f61686052848	P	58	pi_3NFyZBBjsMxFtgBe0B1UFOih	125.00	1	0.00	0.00	2023-06-06 12:00:49	\N	\N
42	5464800ea04645d1686113952	P	54	pi_3NGESiBjsMxFtgBe1PwcHxVW	430.00	1	0.00	0.00	2023-06-07 04:59:12	\N	\N
43	5464801fea5f13d1686118378	A	54	pi_3NGFc6BjsMxFtgBe0K5bKWlW	1080.00	1	0.00	0.00	2023-06-07 06:12:58	2023-06-07 06:13:34	\N
44	546480239b6cc501686119323	A	54	pi_3NGFrLBjsMxFtgBe19Y7hDKA	655.00	1	0.00	0.00	2023-06-07 06:28:43	2023-06-07 06:29:03	\N
45	596486e3e452f231686561764	P	59	pi_3NI6xUBjsMxFtgBe0CFovIsc	923.50	1	43.50	0.00	2023-06-12 09:22:44	\N	\N
46	596486e3f2f128c1686561778	P	59	pi_3NI6xjBjsMxFtgBe0IsQ5L3f	923.50	1	43.50	0.00	2023-06-12 09:22:59	\N	\N
47	596486e3fe912411686561790	A	59	pi_3NI6xuBjsMxFtgBe047zW9xH	923.50	1	43.50	0.00	2023-06-12 09:23:10	2023-06-12 09:24:10	\N
48	596487e6ff002921686628095	P	59	pi_3NIODLBjsMxFtgBe0aRxEBRG	262.00	1	12.00	0.00	2023-06-13 03:48:15	\N	\N
49	596487e7fb8ade11686628347	P	59	pi_3NIOHPBjsMxFtgBe02hOxq4b	262.00	1	12.00	0.00	2023-06-13 03:52:27	\N	\N
50	596487e7ff6d5f41686628351	A	59	pi_3NIOHTBjsMxFtgBe0eAhvN3T	262.00	1	12.00	0.00	2023-06-13 03:52:31	2023-06-13 03:52:55	\N
51	596488593f218281686657343	A	59	pi_3NIVp5BjsMxFtgBe1VTn4MoP	167.50	1	8.75	0.00	2023-06-13 11:55:43	2023-06-13 11:56:14	\N
52	606489c14863c071686749512	A	60	pi_3NItngBjsMxFtgBe1VCR2c6b	642.10	1	30.10	0.00	2023-06-14 13:31:52	2023-06-14 13:33:28	\N
53	616489cdc533b9d1686752709	A	61	pi_3NIudFBjsMxFtgBe0fCW8kqC	314.50	1	14.50	0.00	2023-06-14 14:25:09	2023-06-14 14:25:42	\N
54	62648b2481b893b1686840449	A	62	pi_3NJHSPBjsMxFtgBe0WYJlFoV	304.00	1	14.00	0.00	2023-06-15 14:47:30	2023-06-15 14:48:05	\N
55	62648b25ff657601686840831	A	62	pi_3NJHYZBjsMxFtgBe0A74Pa2q	162.25	1	7.25	0.00	2023-06-15 14:53:52	2023-06-15 14:54:31	\N
56	62648b26a6518f71686840998	A	62	pi_3NJHbGBjsMxFtgBe1muJriSG	1669.00	1	79.00	0.00	2023-06-15 14:56:38	2023-06-15 14:57:05	\N
57	63648c17b9e65581686902713	P	63	pi_3NJXegBjsMxFtgBe11CNaot1	3002.50	1	142.50	0.00	2023-06-16 08:05:14	\N	\N
58	63648c1826dd6011686902822	A	63	pi_3NJXgRBjsMxFtgBe0jMgcbzh	3002.50	1	142.50	0.00	2023-06-16 08:07:03	2023-06-16 08:07:38	\N
59	59648d3d4a5e2481686977866	P	59	pi_3NJrCoBjsMxFtgBe0RL2pkyT	49.90	1	1.90	0.00	2023-06-17 04:57:46	\N	\N
60	59648d3d4fb0e481686977871	A	59	pi_3NJrCtBjsMxFtgBe1Anl05BJ	49.90	1	1.90	0.00	2023-06-17 04:57:52	2023-06-17 04:58:22	\N
61	59648d7a392ceaa1686993465	A	59	pi_3NJvGPBjsMxFtgBe1r3NVOGU	661.00	1	31.00	0.00	2023-06-17 09:17:45	2023-06-17 09:18:04	\N
62	54648da51bd3cfc1687004443	A	54	pi_3NJy7UBjsMxFtgBe1SJqPUvf	771.25	1	36.25	0.00	2023-06-17 12:20:44	2023-06-17 12:21:21	\N
63	59648dac38aae001687006264	A	59	pi_3NJyaqBjsMxFtgBe04xmO47v	101.35	1	4.35	0.00	2023-06-17 12:51:05	2023-06-17 12:51:23	\N
64	5964925fd5603561687314389	A	59	pi_3NLGkbBjsMxFtgBe1WbbmJSE	41.50	1	1.50	0.00	2023-06-21 02:26:29	2023-06-21 02:26:55	\N
65	646492d4fabd2941687344378	A	64	pi_3NLOYIBjsMxFtgBe1NIvA93v	598.00	1	28.00	0.00	2023-06-21 10:46:19	2023-06-21 10:46:36	\N
66	596492d7b89c3dd1687345080	A	59	pi_3NLOjcBjsMxFtgBe0ro9wIwE	304.00	1	14.00	0.00	2023-06-21 10:58:01	2023-06-21 10:58:22	\N
67	596492f60d1bb981687352845	A	59	pi_3NLQkrBjsMxFtgBe1iu0STmU	1375.00	1	65.00	0.00	2023-06-21 13:07:25	2023-06-21 13:07:45	\N
68	596492f65f0e01d1687352927	P	59	pi_3NLQmBBjsMxFtgBe0yGIBhDj	29.95	1	0.95	0.00	2023-06-21 13:08:47	\N	\N
69	6664b6420a468961689666058	A	66	pi_3NV8WkBjsMxFtgBe08taSJr1	182.20	1	8.20	0.00	2023-07-18 07:40:58	2023-07-18 07:41:17	\N
70	7164ba8b6ee264e1689946990	A	71	pi_3NWJbvBjsMxFtgBe1NRyMD4p	62.50	1	2.50	0.00	2023-07-21 13:43:11	2023-07-21 13:48:41	\N
71	5464bfb2fbede091690284795	A	54	pi_3NXjUOBjsMxFtgBe0Uan1JHt	1375.00	1	65.00	0.00	2023-07-25 11:33:16	2023-07-25 11:33:42	\N
72	7164bfc8b3a6ee01690290355	A	71	pi_3NXkw3BjsMxFtgBe0xIDjIIu	31.00	1	1.00	0.00	2023-07-25 13:05:56	2023-07-25 13:06:11	\N
73	7164bfc98d57ee81690290573	A	71	pi_3NXkzZBjsMxFtgBe1raJ1ONe	162.25	1	7.25	0.00	2023-07-25 13:09:33	2023-07-25 13:09:53	\N
74	5464c0ba57c66051690352215	A	54	pi_3NY11oBjsMxFtgBe0ihqM0JD	29.95	1	0.95	0.00	2023-07-26 06:16:56	2023-07-26 06:17:15	\N
75	5464c0c9f595fe51690356213	A	54	pi_3NY24HBjsMxFtgBe18cOVa6g	162.25	1	7.25	0.00	2023-07-26 07:23:34	2023-07-26 07:23:51	\N
76	5464c0cce0805631690356960	A	54	pi_3NY2GKBjsMxFtgBe12KV2vyd	162.25	1	7.25	0.00	2023-07-26 07:36:00	2023-07-26 07:36:21	\N
77	5464c0f4e95a2751690367209	A	54	pi_3NY4vdBjsMxFtgBe0CKqEIgw	20.50	1	0.50	0.00	2023-07-26 10:26:49	2023-07-26 10:27:06	\N
78	5464c0ff35dd3dd1690369845	A	54	pi_3NY5cABjsMxFtgBe1HGpzlUv	29.95	1	0.95	0.00	2023-07-26 11:10:46	2023-07-26 11:11:04	\N
79	5464c0ffd0addee1690370000	A	54	pi_3NY5eeBjsMxFtgBe0haBnBTC	304.00	1	14.00	0.00	2023-07-26 11:13:21	2023-07-26 11:13:42	\N
80	5464c100db4db891690370267	A	54	pi_3NY5ixBjsMxFtgBe1hW7dtIC	29.95	1	0.95	0.00	2023-07-26 11:17:47	2023-07-26 11:18:08	\N
81	5464c1015e5dfb61690370398	A	54	pi_3NY5l4BjsMxFtgBe0hwYjcm8	304.00	1	14.00	0.00	2023-07-26 11:19:58	2023-07-26 11:20:15	\N
82	5464c10eb88f6c71690373816	A	54	pi_3NY6eCBjsMxFtgBe0lT6PXAG	29.95	1	0.95	0.00	2023-07-26 12:16:56	2023-07-26 12:17:15	\N
83	5464c12179c4a431690378617	A	54	pi_3NY7teBjsMxFtgBe03mEsNI8	29.95	1	0.95	0.00	2023-07-26 13:36:58	2023-07-26 13:37:26	\N
84	6964c1f66874a3b1690433128	A	69	pi_3NYM4qBjsMxFtgBe0bKdh6HA	62.50	1	2.50	0.00	2023-07-27 04:45:28	2023-07-27 04:45:38	\N
85	5464c24edbcf2391690455771	A	54	pi_3NYRy4BjsMxFtgBe0lphRSwd	29.95	1	0.95	0.00	2023-07-27 11:02:52	2023-07-27 11:03:16	\N
86	7564c42417f15ba1690575895	A	75	pi_3NYxDYBjsMxFtgBe0Kt61muq	20.50	1	0.50	0.00	2023-07-28 20:24:56	2023-07-28 20:26:10	\N
87	7564c4db68b618b1690622824	A	75	pi_3NZ9QSBjsMxFtgBe00ZEJnMN	20.50	1	0.50	0.00	2023-07-29 09:27:05	2023-07-29 09:27:27	\N
88	7564c4e757dc7bb1690625879	A	75	pi_3NZADkBjsMxFtgBe13B3kAaR	20.50	1	0.50	0.00	2023-07-29 10:18:00	2023-07-29 10:18:16	\N
89	2	P	69	pi_3NaHxfBjsMxFtgBe1IUk1hyv	200.00	1	0.00	0.00	2023-08-01 12:46:04	\N	\N
90	3	P	69	pi_3NaI0PBjsMxFtgBe1A3geqAa	400.00	1	0.00	0.00	2023-08-01 12:48:54	\N	\N
91	4	P	77	pi_3NaYQPBjsMxFtgBe0d2cxzEQ	400.00	1	0.00	0.00	2023-08-02 06:20:50	\N	\N
92	5	P	77	pi_3NaZvbBjsMxFtgBe1yb6hEZ5	400.00	1	0.00	0.00	2023-08-02 07:57:07	\N	\N
93	6	P	54	pi_3NaaEiBjsMxFtgBe1eLkNAYj	400.00	1	0.00	0.00	2023-08-02 08:16:52	\N	\N
94	7	P	54	pi_3NaaFZBjsMxFtgBe0dNDcbyS	400.00	1	0.00	0.00	2023-08-02 08:17:45	\N	\N
95	8	P	54	pi_3Nab22BjsMxFtgBe0WZ0rDPw	400.00	1	0.00	0.00	2023-08-02 09:07:50	\N	\N
96	9	P	76	pi_3NaypYBjsMxFtgBe0le87AQb	200.00	1	0.00	0.00	2023-08-03 10:32:32	\N	\N
97	10	P	76	pi_3NayrHBjsMxFtgBe0nM39jh1	200.00	1	0.00	0.00	2023-08-03 10:34:19	\N	\N
98	11	P	76	pi_3NayrOBjsMxFtgBe0fogwKYT	400.00	1	0.00	0.00	2023-08-03 10:34:26	\N	\N
99	12	P	76	pi_3NayrTBjsMxFtgBe02FRmecJ	200.00	1	0.00	0.00	2023-08-03 10:34:32	\N	\N
100	13	P	76	pi_3NayrbBjsMxFtgBe06S8Vtb3	1000.00	1	0.00	0.00	2023-08-03 10:34:39	\N	\N
101	6964cc266e91e161691100782	A	69	pi_3Nb9lSBjsMxFtgBe0xa0ECJN	4837.90	1	229.90	0.00	2023-08-03 22:13:03	2023-08-03 22:13:21	\N
102	6964cc2c458eedf1691102277	P	69	pi_3NbA9ZBjsMxFtgBe029I2pXw	20.50	1	0.50	0.00	2023-08-03 22:37:57	\N	\N
103	5464cce855f35c41691150421	P	54	pi_3NbMg6BjsMxFtgBe1IzJqCkw	200.00	1	0.00	0.00	2023-08-04 12:00:22	\N	\N
104	8264cd01b28c9c51691156914	P	82	pi_3NbOMoBjsMxFtgBe04MZCZ98	20.00	1	0.00	0.00	2023-08-04 13:48:35	\N	\N
105	8264cd01b933c331691156921	P	82	pi_3NbOMvBjsMxFtgBe1V4wQYmt	20.00	1	0.00	0.00	2023-08-04 13:48:41	\N	\N
106	8264cd01bdb13901691156925	A	82	pi_3NbOMzBjsMxFtgBe0LeicIBp	20.00	1	0.00	0.00	2023-08-04 13:48:46	2023-08-04 13:49:02	\N
107	5464cd11be0daab1691161022	P	54	pi_3NbPR4BjsMxFtgBe1lkzq0Vp	130.00	1	0.00	0.00	2023-08-04 14:57:02	\N	\N
108	5464cd11dd9fda01691161053	P	54	pi_3NbPRZBjsMxFtgBe0PGAyesT	130.00	1	0.00	0.00	2023-08-04 14:57:34	\N	\N
109	5464cd1232a04511691161138	P	54	pi_3NbPSwBjsMxFtgBe13E3YvkN	130.00	1	0.00	0.00	2023-08-04 14:58:59	\N	\N
110	5464cdff214f0d11691221793	P	54	pi_3NbfFFBjsMxFtgBe1WGWTXVb	123.00	1	0.00	0.00	2023-08-05 07:49:53	\N	\N
111	5464ce29e9c61eb1691232745	A	54	pi_3Nbi5uBjsMxFtgBe06S3iEna	145.00	1	0.00	0.00	2023-08-05 10:52:26	2023-08-05 10:52:57	\N
112	14	P	54	pi_3NbjgiBjsMxFtgBe1XIr8u1g	240.00	1	0.00	0.00	2023-08-05 12:34:32	\N	\N
113	8964ce81156f3501691255061	A	89	pi_3NbntpBjsMxFtgBe0Xj1O580	10.00	1	0.00	0.00	2023-08-05 17:04:21	2023-08-05 17:04:41	\N
114	8964ce9db8bdb0e1691262392	P	89	pi_3Nbpo4BjsMxFtgBe1ffS4ivY	625.00	1	0.00	0.00	2023-08-05 19:06:33	\N	\N
115	15	P	54	pi_3NcMtABjsMxFtgBe0Ns8bH2B	240.00	1	0.00	0.00	2023-08-07 06:26:00	\N	\N
116	9264d0ba2f9a8301691400751	A	92	pi_3NcPnfBjsMxFtgBe1Hvpseie	10.00	1	0.00	0.00	2023-08-07 09:32:32	2023-08-07 09:32:48	\N
117	16	P	54	pi_3NcYXYBjsMxFtgBe0o6CNbgO	480.00	1	0.00	0.00	2023-08-07 18:52:28	\N	\N
118	5464d13f07a5d411691434759	P	54	pi_3NcYeBBjsMxFtgBe1f86BVo9	99.00	1	0.00	0.00	2023-08-07 18:59:20	\N	\N
119	17	P	54	pi_3NcabvBjsMxFtgBe1ONEpW7e	240.00	1	0.00	0.00	2023-08-07 21:05:07	\N	\N
120	18	P	54	pi_3NcaozBjsMxFtgBe0LwOIfUB	360.00	1	0.00	0.00	2023-08-07 21:18:37	\N	\N
121	19	P	54	pi_3NcarOBjsMxFtgBe1r1dbNGg	480.00	1	0.00	0.00	2023-08-07 21:21:06	\N	\N
122	20	P	54	pi_3NcauhBjsMxFtgBe04SRE5wV	480.00	1	0.00	0.00	2023-08-07 21:24:31	\N	\N
123	21	P	54	pi_3Ncb1TBjsMxFtgBe0fhEOSCn	360.00	1	0.00	0.00	2023-08-07 21:31:31	\N	\N
\.


--
-- Data for Name: personal_access_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personal_access_tokens (id, tokenable_type, tokenable_id, name, token, abilities, last_used_at, created_at, updated_at) FROM stdin;
1	App\\Models\\User	2	Personal Access Token	3166a5d3322ce898416006f22004e502511dad56cea107a4b2f97c2a62a84e06	["*"]	\N	2023-05-20 03:01:26	2023-05-20 03:01:26
2	App\\Models\\User	2	Personal Access Token	e3b021fad0eed3e8ba4e7deb141049a438b1a5883a689b30a95302a356eb6085	["*"]	\N	2023-05-27 08:21:22	2023-05-27 08:21:22
3	App\\Models\\User	2	Personal Access Token	6847c4b26cfc44276ca070f86ab058e9d1be6ca318552d9328b83cc6e8411438	["*"]	\N	2023-05-27 08:21:47	2023-05-27 08:21:47
4	App\\Models\\User	2	Personal Access Token	0bc205325494150ea3beda90d5619a577928e0c2bf5de5d92b7561017412c7d7	["*"]	\N	2023-05-27 08:27:00	2023-05-27 08:27:00
5	App\\Models\\User	6	Personal Access Token	27c364f3dc5175ed4b5bbe94f23fc06d9efe96c69bd233364f9c0a76a7ff080a	["*"]	\N	2023-05-27 08:27:28	2023-05-27 08:27:28
6	App\\Models\\User	2	Personal Access Token	b81eeaa172f10c599fbfbd386e0565aa8111fb048f26338c06eb149c4f82abb8	["*"]	\N	2023-05-27 08:57:25	2023-05-27 08:57:25
7	App\\Models\\User	2	Personal Access Token	c00a002993e4bd5d21d6fe7fe6ac1f65f98fc579afc5b0f3517cfbbe6d5a1562	["*"]	\N	2023-05-27 08:57:43	2023-05-27 08:57:43
8	App\\Models\\User	2	Personal Access Token	0887e7063fdffc6ef7bb3f1043b846639be575c3fa0f57f4a6bcaa636cafc551	["*"]	\N	2023-05-27 09:51:50	2023-05-27 09:51:50
9	App\\Models\\User	2	Personal Access Token	7af330ced3183b1ff5890a0016ed05fd7460b8beae34fb4bbe5f98e4e46ec1f1	["*"]	\N	2023-05-27 12:41:33	2023-05-27 12:41:33
10	App\\Models\\User	2	Personal Access Token	2a23f8f1fbe76f1387eed42348b9c722de1ec792007ffbcadc4a1dd2095e30ed	["*"]	\N	2023-05-27 15:42:33	2023-05-27 15:42:33
11	App\\Models\\User	2	Personal Access Token	99344ab0eff7a1b1b4fbc4cf31eb29e5feba86f5fff444b5fa6401c97c26fa8a	["*"]	\N	2023-05-27 17:44:10	2023-05-27 17:44:10
12	App\\Models\\User	2	Personal Access Token	42e25639ec6857419545296616250e5eb73dd8f97bbe35b8d99f45edbbe72a23	["*"]	\N	2023-05-27 18:12:06	2023-05-27 18:12:06
13	App\\Models\\User	2	Personal Access Token	3be34bcf8ebb66979c8d9cfe238b63e6e3933cb31437d578d2e61335c96d5611	["*"]	\N	2023-05-27 18:22:01	2023-05-27 18:22:01
14	App\\Models\\User	2	Personal Access Token	20d18a83abb0060133fe8af6ebd024f49d4514ec0ead14712a683e9a39e277fa	["*"]	\N	2023-05-27 18:22:58	2023-05-27 18:22:58
15	App\\Models\\User	2	Personal Access Token	2158d77fb0b5bc6d20e94bbc289bce99bb111377b71c5725aec711557abc3a17	["*"]	\N	2023-05-27 18:23:14	2023-05-27 18:23:14
16	App\\Models\\User	2	Personal Access Token	69cee69e6f36fcd351676d24fc0723851093ce9cd510f944c6b8311ea1ab63d1	["*"]	\N	2023-05-27 18:24:42	2023-05-27 18:24:42
17	App\\Models\\User	2	Personal Access Token	194b98ca0e12ebdb2d0b025aaac25dcbe434086f1c775ff42fd27bbe60d7e048	["*"]	\N	2023-05-27 18:26:03	2023-05-27 18:26:03
18	App\\Models\\User	2	Personal Access Token	6e913aeea73b0d827eb9a372c2bb0361cbcdbfc4c1b78548c092f9b7bbbd0b75	["*"]	\N	2023-05-27 18:28:30	2023-05-27 18:28:30
19	App\\Models\\User	2	Personal Access Token	9383a8a4fe5afc5cafdf184c0f75803dd6a244bf2a57d875c87a02956de6c199	["*"]	\N	2023-05-27 18:29:45	2023-05-27 18:29:45
20	App\\Models\\User	2	Personal Access Token	c9f3e2596398c97fc523cd8002a5437b10156858201d65e6f20b891d9c93fa6c	["*"]	\N	2023-05-27 18:34:25	2023-05-27 18:34:25
21	App\\Models\\User	2	Personal Access Token	7a75e08997ae556446732b620aaab1dbab8fd8426422fb1d4d0a421568e879dd	["*"]	\N	2023-05-27 18:37:50	2023-05-27 18:37:50
22	App\\Models\\User	2	Personal Access Token	72d60ad3e4a5008807ee5a103a62f58995b2ff008c2a09c935771f32ea671416	["*"]	\N	2023-05-27 18:38:32	2023-05-27 18:38:32
23	App\\Models\\User	2	Personal Access Token	3ea827248dff2f77730da6f73f44bf974335d243769348f7aea8eebd85eb0f4e	["*"]	\N	2023-05-27 18:52:12	2023-05-27 18:52:12
24	App\\Models\\User	2	Personal Access Token	58950f37bb851f33340b8f6746d570515a12fdaf6337698e0008b7198fe974dd	["*"]	\N	2023-05-27 18:56:59	2023-05-27 18:56:59
25	App\\Models\\User	2	Personal Access Token	ee1bc3ad01dfb6b0f7f312f77eefc152ea83a49d57ae3b58fae4da830b56505e	["*"]	\N	2023-05-27 18:57:12	2023-05-27 18:57:12
26	App\\Models\\User	2	Personal Access Token	982f80931524b745aa70a9d6ab8cb6bd33bd64a7f3fa16438582a41a35bdf5ee	["*"]	\N	2023-05-27 18:59:27	2023-05-27 18:59:27
27	App\\Models\\User	2	Personal Access Token	6caeca338c50a1c75d629275718a0e913e627f5451ded37a5affc26a55f96d83	["*"]	\N	2023-05-27 19:06:13	2023-05-27 19:06:13
28	App\\Models\\User	2	Personal Access Token	adfc013e832a8067cdf2d75de2d17d275025cef142350976aa956fc81ebcabe3	["*"]	\N	2023-05-28 17:31:30	2023-05-28 17:31:30
29	App\\Models\\User	2	Personal Access Token	96bbd9a7efc11a264897d34ebe05f676bbd1320e34e738911d4b3acd6014fa48	["*"]	\N	2023-05-28 17:39:44	2023-05-28 17:39:44
30	App\\Models\\User	2	Personal Access Token	1a0b17c45b6882d3b11d30f9d1e6e91f8cf9f60a19bf0a2181a057091a46776e	["*"]	\N	2023-05-28 18:44:58	2023-05-28 18:44:58
31	App\\Models\\User	2	Personal Access Token	2e2d3ddfd82e26518202ce4b0cd25c411435e92489c215c01c08122a0cc6f8b2	["*"]	\N	2023-05-28 18:52:56	2023-05-28 18:52:56
32	App\\Models\\User	8	Personal Access Token	8922c4a7722ca2b9c301ea2d60304f6d244ca2dc1407154cc904d9fe149dc1b0	["*"]	\N	2023-05-28 19:00:48	2023-05-28 19:00:48
33	App\\Models\\User	2	Personal Access Token	88abd82fb202dda71e0309f25b416853bf910320b16a1eeb44ba579314d0738d	["*"]	\N	2023-05-29 04:39:56	2023-05-29 04:39:56
34	App\\Models\\User	2	Personal Access Token	bb0e0bc41251a0c7834b73e6f5212fc36b8fb94fe6c43dc70b1e3266bcb18f46	["*"]	\N	2023-05-29 04:46:38	2023-05-29 04:46:38
35	App\\Models\\User	2	Personal Access Token	5c9eb8126a9ee74063698151a54940eafb8eb1e74f5a325e029cb45aff5bccb4	["*"]	\N	2023-05-29 05:06:21	2023-05-29 05:06:21
36	App\\Models\\User	2	Personal Access Token	b4d8042c098468ac2ecca273e38c92326fdc06453c2bf1b2e138cec52dc73c2a	["*"]	\N	2023-05-29 05:06:30	2023-05-29 05:06:30
37	App\\Models\\User	2	Personal Access Token	5ee0eb85d7800cb90e255422537a01a354b5dc90e589c39c3036883e267f0946	["*"]	\N	2023-05-29 05:23:33	2023-05-29 05:23:33
38	App\\Models\\User	10	Personal Access Token	4d1963ac30e82bad15a5b2c839e59a7018a91c42d96efedd7d07e10f06ed53fb	["*"]	\N	2023-05-29 06:32:49	2023-05-29 06:32:49
39	App\\Models\\User	2	Personal Access Token	febe09c4de55d05f3170a8bfb4db1850607a4e85cd84562c5e2a6c4477b36146	["*"]	\N	2023-05-29 06:33:03	2023-05-29 06:33:03
40	App\\Models\\User	11	Personal Access Token	866260e44bcd964a5f17dbe235786c95e6374fbcedec3d0f49815748ea90a88d	["*"]	\N	2023-05-29 06:34:41	2023-05-29 06:34:41
41	App\\Models\\User	12	Personal Access Token	8096d6cb04c106cdc906e9008b0362d5e5eb9df9c0d120f6c4f32c23d6afacb8	["*"]	\N	2023-05-29 06:36:48	2023-05-29 06:36:48
42	App\\Models\\User	2	Personal Access Token	a77a246d53590da72af05f07006ee3b10a365ac6a31f2c69bf5a3fc0419f90c5	["*"]	\N	2023-05-29 07:23:24	2023-05-29 07:23:24
43	App\\Models\\User	13	Personal Access Token	0b0434528dc1cb18f201aa364a0bc1fc1b12e688655c59ca0301a7498dea1b4d	["*"]	\N	2023-05-29 07:41:19	2023-05-29 07:41:19
44	App\\Models\\User	14	Personal Access Token	90ffe07ecbf89aca2e3a6582f4acaf3c760ae42089641e7d268de01eceb0792b	["*"]	\N	2023-05-29 09:24:19	2023-05-29 09:24:19
45	App\\Models\\User	15	Personal Access Token	601069990915966a3cf308e38910539d96c3a87a064f3eeff8af706dd9954cf6	["*"]	\N	2023-05-29 10:04:33	2023-05-29 10:04:33
46	App\\Models\\User	2	Personal Access Token	4019d79c663ebddbd605c6d062e708870faac0354d4ab50ceafcd7c90f831183	["*"]	\N	2023-05-29 10:06:18	2023-05-29 10:06:18
47	App\\Models\\User	14	Personal Access Token	be50fa177edaa667473b96bb39dff940e22834a58abfaea44be4ebf703d0b934	["*"]	\N	2023-05-29 11:05:36	2023-05-29 11:05:36
48	App\\Models\\User	16	Personal Access Token	8aa24b8b0efd9e83d56c9ecc204acaf9fbf3af7ca6a88665a93d48a6e79b92f7	["*"]	\N	2023-05-29 11:47:39	2023-05-29 11:47:39
49	App\\Models\\User	16	Personal Access Token	d22e475bfb71573356ef43e70ca849c998a2c63e9414b297b8f89e4c5fc1ac9c	["*"]	\N	2023-05-29 11:49:10	2023-05-29 11:49:10
50	App\\Models\\User	16	Personal Access Token	9b761706db06ea7ea9b9f3a3cd30d1f19fbb59bc6714fd30cc025e415ce28e0b	["*"]	\N	2023-05-29 11:49:48	2023-05-29 11:49:48
51	App\\Models\\User	2	Personal Access Token	a14c42a40097f62c8d2b9c7a51e05b7a21e88104371db576709bffbade9c3d36	["*"]	\N	2023-05-29 12:29:59	2023-05-29 12:29:59
52	App\\Models\\User	17	Personal Access Token	c3bc2f86f58ef91d0d720fbddbf32d13ced1e1d4e242464e620634452b81bed0	["*"]	\N	2023-05-29 12:50:22	2023-05-29 12:50:22
53	App\\Models\\User	18	Personal Access Token	0bfac7cd4604f0b8e476b3eaa8013ab0179ac611ead814e75db7cf1fd8c59931	["*"]	\N	2023-05-29 12:54:25	2023-05-29 12:54:25
54	App\\Models\\User	19	Personal Access Token	273dfbe7b18696c02e4f09c0fc27734f6af66c5a657e9d79d0c54d1d860c0966	["*"]	\N	2023-05-29 12:56:54	2023-05-29 12:56:54
55	App\\Models\\User	20	Personal Access Token	9c0c0fb2cce7051e4d66071a7d29db4da6c9527091641c9e095929ea766a86f0	["*"]	\N	2023-05-29 13:01:26	2023-05-29 13:01:26
56	App\\Models\\User	21	Personal Access Token	b2c93025820d6bf9c0b7f17c843f3260b9c255783b7079aa7de9eac78e5829a6	["*"]	\N	2023-05-29 13:02:59	2023-05-29 13:02:59
57	App\\Models\\User	22	Personal Access Token	11ca8caca127bd863a369fe16a247eb427dd1d7b92881bc788a2ec9001435c81	["*"]	\N	2023-05-29 13:08:02	2023-05-29 13:08:02
58	App\\Models\\User	23	Personal Access Token	94f46efa36663edbefd72ad729697c61b1f438d4901ffdb24f57487087fdf2c4	["*"]	\N	2023-05-30 01:40:29	2023-05-30 01:40:29
59	App\\Models\\User	23	Personal Access Token	e96bfc8faadcfab9dfe380abbbd8c190bc87ad1f1c47cd36dce06945f8b6ac41	["*"]	\N	2023-05-30 01:42:44	2023-05-30 01:42:44
60	App\\Models\\User	23	Personal Access Token	1fc26b67e605b37e1b6bb08d194db3cbbd3f35906e9027261ac094994b0cd8cb	["*"]	\N	2023-05-30 01:44:01	2023-05-30 01:44:01
61	App\\Models\\User	2	Personal Access Token	fa940357f34fdbe3906b24e632acd41496b99d1bd0060acd8470c401433cfc16	["*"]	\N	2023-05-30 01:44:12	2023-05-30 01:44:12
62	App\\Models\\User	16	Personal Access Token	03170cbd3073e4458436caf5291fd643e5606706c8f615f900dfaf115557a966	["*"]	\N	2023-05-30 04:39:45	2023-05-30 04:39:45
63	App\\Models\\User	24	Personal Access Token	c5389bbd749b2ebfad926ff4c935f72f1b7d1b00c4dabebbe2fdeb7e5e829675	["*"]	\N	2023-05-30 04:44:43	2023-05-30 04:44:43
64	App\\Models\\User	25	Personal Access Token	4619b2f87905036461b772b2cef39b5c78f5222dfc2b8aef9c8e4de5cfa398f0	["*"]	\N	2023-05-30 05:52:45	2023-05-30 05:52:45
65	App\\Models\\User	2	Personal Access Token	eb7b48ca90723803fec7548c8124145a8d8e9a38a4da1b1c02be59ed26e0a026	["*"]	\N	2023-05-30 06:54:59	2023-05-30 06:54:59
66	App\\Models\\User	2	Personal Access Token	31a487b6c29f0ac2cb457f40e61c358b98a0e18d31b65df08bb79cb88b32fa0c	["*"]	\N	2023-05-30 07:54:48	2023-05-30 07:54:48
67	App\\Models\\User	2	Personal Access Token	a0361bd2fe116659c25a9c7bd7421f7edf9b2bc6db448483f58670a126dd6373	["*"]	\N	2023-05-30 07:56:50	2023-05-30 07:56:50
68	App\\Models\\User	2	Personal Access Token	21d5c56d579f234dff35ce21eb85edb29d06f8478166092f97732a8dabfc7692	["*"]	\N	2023-05-30 11:08:46	2023-05-30 11:08:46
69	App\\Models\\User	2	Personal Access Token	05ab597751840354a52468f3d123a944c2129899459aaeff34651b38d8a1100a	["*"]	\N	2023-05-30 11:16:57	2023-05-30 11:16:57
70	App\\Models\\User	2	Personal Access Token	a4bc05211ffe339378a9e22b37d7e015eee37fd9e5af05ef6270514718466ac3	["*"]	\N	2023-05-30 11:52:50	2023-05-30 11:52:50
71	App\\Models\\User	2	Personal Access Token	ae10461780f2c49f56e427c6cdd7cf14fbfb4deed5eb085affcd130ccd1e56cc	["*"]	\N	2023-05-31 02:46:46	2023-05-31 02:46:46
72	App\\Models\\User	26	Personal Access Token	6661c1c47e2a915af732cfd2d265ba649190b94dec92b8a0fbcac94d682dfa0d	["*"]	\N	2023-05-31 04:02:19	2023-05-31 04:02:19
73	App\\Models\\User	27	Personal Access Token	9bb4ac4c70129b860c85d103a801067d9297db71f7b096ea21be3202963981f1	["*"]	\N	2023-05-31 04:30:18	2023-05-31 04:30:18
74	App\\Models\\User	24	Personal Access Token	9eb8be4d5338233eb9a37f5436421500bc05dc9668ce6fa18bb605fa2ac468b7	["*"]	\N	2023-05-31 04:42:28	2023-05-31 04:42:28
75	App\\Models\\User	28	Personal Access Token	337afed85bf5ccb07ea535dbcd8ca697b0a3752f0b18691d93c35ff9d908fb24	["*"]	\N	2023-05-31 05:56:20	2023-05-31 05:56:20
76	App\\Models\\User	29	Personal Access Token	8326e03eb60b6155b65f7466b227bcf9ba0eb28cc7a5a3200c8fde605eac604c	["*"]	\N	2023-05-31 05:57:47	2023-05-31 05:57:47
77	App\\Models\\User	30	Personal Access Token	e6c6606a27b30fa2b29d7a122e08537eef3c0c00a75326f9f2e2ccc1aeeba881	["*"]	\N	2023-05-31 06:05:37	2023-05-31 06:05:37
78	App\\Models\\User	31	Personal Access Token	199890c60f81e6cf3f14ade013e1c0d6a60a306ee11c91be10e5569ef8f367f2	["*"]	\N	2023-05-31 06:06:03	2023-05-31 06:06:03
79	App\\Models\\User	32	Personal Access Token	19337775465558ca50a546f06e1f36bec6313dee5609b24650b03448088a116f	["*"]	\N	2023-05-31 06:19:57	2023-05-31 06:19:57
80	App\\Models\\User	33	Personal Access Token	eda312f8b38fda4125bd1fd24854e77fee5ae6f320e40e55c51970bf35b1f15f	["*"]	\N	2023-05-31 07:01:19	2023-05-31 07:01:19
81	App\\Models\\User	34	Personal Access Token	46fdfc669f43b2a64a09b54fdb90051ea15ecda9501c265b8dbd718cd580b42b	["*"]	\N	2023-05-31 07:22:34	2023-05-31 07:22:34
82	App\\Models\\User	35	Personal Access Token	fa9c6fd5a784b6dec927e00e7d7c2ec872d056815ce34dd9e1bb956ad650b873	["*"]	\N	2023-05-31 07:29:11	2023-05-31 07:29:11
83	App\\Models\\User	36	Personal Access Token	a893fadf1961e52b7c1faa478463407cd435efaad760c77860db6422648b4ff8	["*"]	\N	2023-05-31 07:34:10	2023-05-31 07:34:10
84	App\\Models\\User	37	Personal Access Token	749eadb28f6f3568546459e8ae1d6bc3676f8672b9cdeafb8bc8e567f4bb5724	["*"]	\N	2023-05-31 07:39:57	2023-05-31 07:39:57
85	App\\Models\\User	38	Personal Access Token	0236f3b5d1ee779c8644b40344664e2fd2e876fecef8dd83e479aa3455658391	["*"]	\N	2023-05-31 07:51:30	2023-05-31 07:51:30
86	App\\Models\\User	39	Personal Access Token	88a383a4832edf54a7f283dde203ddbfea4761c1c0efd58aadd98b1d9f1ed5eb	["*"]	\N	2023-05-31 07:53:12	2023-05-31 07:53:12
87	App\\Models\\User	39	Personal Access Token	3ab4755ae51c8fa508593e0c005002803932f2e0098adafa94d0679f3f8747e9	["*"]	\N	2023-05-31 07:54:30	2023-05-31 07:54:30
88	App\\Models\\User	39	Personal Access Token	1b2ff0f5bf0bd1a500443125ff9b245f6b5ca5270556c5d627155bc35d5b7b97	["*"]	\N	2023-05-31 08:41:38	2023-05-31 08:41:38
89	App\\Models\\User	39	Personal Access Token	c0f3657485794bee07d31ba0bdd602227600bad43076c5cbe5eb050c059869de	["*"]	\N	2023-05-31 08:43:26	2023-05-31 08:43:26
90	App\\Models\\User	40	Personal Access Token	982e29ccc4bb9dbb8cd61742fa3514b365a9f966d4ce29e378cfb78f0f8fcd1d	["*"]	\N	2023-05-31 08:55:00	2023-05-31 08:55:00
91	App\\Models\\User	40	Personal Access Token	c782ade055d69f943100b557e4072ac090503b4c6983ea43c6f7a9b1f8449c8e	["*"]	\N	2023-05-31 08:57:11	2023-05-31 08:57:11
92	App\\Models\\User	42	Personal Access Token	a5ce0545fb6a5eddfbecbe3b6b45b25476da69b2891f542fc5c05f7002a9b552	["*"]	\N	2023-05-31 11:08:26	2023-05-31 11:08:26
93	App\\Models\\User	43	Personal Access Token	81ade3b5769428e5f2d3965f8b9d7ca55b0373ead720506f530ebcac9c238828	["*"]	\N	2023-05-31 11:27:55	2023-05-31 11:27:55
94	App\\Models\\User	44	Personal Access Token	2166ec9fac7b84b0d9c28f461df0cb87a00c4f02bb3e2b2d0b2190645d662080	["*"]	\N	2023-05-31 11:29:43	2023-05-31 11:29:43
95	App\\Models\\User	45	Personal Access Token	2888391c452b0fae48f08ba402e7facf2c69d9a84b9683c528decb3a6080bd24	["*"]	\N	2023-05-31 12:49:50	2023-05-31 12:49:50
96	App\\Models\\User	2	Personal Access Token	b20ce483709c139cad4deb2fcf62846ffe03b0c5286849ed55a6d7a4dc3dd97e	["*"]	\N	2023-06-01 01:42:05	2023-06-01 01:42:05
97	App\\Models\\User	46	Personal Access Token	e54fbe7c623348721980956bdb983b4284124eb1712f42d59961d429159cd560	["*"]	\N	2023-06-01 01:56:59	2023-06-01 01:56:59
98	App\\Models\\User	11	Personal Access Token	5d8bfc587f3ee8a6e721be5657de2fff916645cd3beb08a2f33d7cfc543c9c87	["*"]	\N	2023-06-01 04:04:36	2023-06-01 04:04:36
99	App\\Models\\User	11	Personal Access Token	a5058e5bf060a443376f491be89c056751b529e602550c06d0c8ea0ac617ffcd	["*"]	\N	2023-06-01 05:24:29	2023-06-01 05:24:29
100	App\\Models\\User	2	Personal Access Token	1578a6b199548cec6b6c2c59133d8476dc6244ef15fab57c55c91c527cfba8e1	["*"]	\N	2023-06-01 05:52:01	2023-06-01 05:52:01
101	App\\Models\\User	2	Personal Access Token	b61dbc93e76d30c5374e22a681a64dd194c849a02e5542e1a1cf145ea2d3b5f0	["*"]	\N	2023-06-01 05:52:35	2023-06-01 05:52:35
102	App\\Models\\User	2	Personal Access Token	4b49747fc9b010bfa9109eabe09a89a5426de4a4577b1ebfa2a8e56ecf8e01a3	["*"]	\N	2023-06-01 06:05:47	2023-06-01 06:05:47
103	App\\Models\\User	11	Personal Access Token	cc3c3f0be672a816f1dcdae38d1d5b2494773e8bca15b85c9aa2965cb916dd48	["*"]	\N	2023-06-01 07:48:35	2023-06-01 07:48:35
104	App\\Models\\User	11	Personal Access Token	137aae6d463c81aa2c89b9706f76ee1f2ecf9e5995bf9430c0caac24675b2062	["*"]	\N	2023-06-01 08:40:11	2023-06-01 08:40:11
105	App\\Models\\User	11	Personal Access Token	b43a2e659cb84d9bd1db0fb7a55cff44fa39b4d66d6ea6036350e81cebe7f3f8	["*"]	\N	2023-06-01 08:50:37	2023-06-01 08:50:37
106	App\\Models\\User	11	Personal Access Token	ee03ecceed8f91418a2dd68981fe76dbd9140a14e3901c3ed6e594f9d9f2f7ca	["*"]	\N	2023-06-01 08:54:33	2023-06-01 08:54:33
107	App\\Models\\User	11	Personal Access Token	d9c5afa3f7c705cbd7629d93e19aa5a81917a13a2b74b38c4c44909183e56b62	["*"]	\N	2023-06-01 08:56:14	2023-06-01 08:56:14
108	App\\Models\\User	11	Personal Access Token	c2d77af39752b03f36436d8b30beb27169dfb26f1ca006fe123a77dcdc4e9838	["*"]	\N	2023-06-01 08:57:38	2023-06-01 08:57:38
109	App\\Models\\User	11	Personal Access Token	b79368c88973845824cd86cf5eed0273d29056cd4d98dbad4ec6b6892ab6570a	["*"]	\N	2023-06-01 09:02:08	2023-06-01 09:02:08
110	App\\Models\\User	2	Personal Access Token	9803added910444d16d82599c776ebe3ac9abf8fc17457f32ccac74b947f2e79	["*"]	\N	2023-06-01 09:23:59	2023-06-01 09:23:59
111	App\\Models\\User	11	Personal Access Token	453c89398546563fa7da57be3f30f1ca7ecedee0d039043c2977742e33a39d17	["*"]	\N	2023-06-01 09:47:07	2023-06-01 09:47:07
112	App\\Models\\User	11	Personal Access Token	fbe01c54441eb665feb0642dcf72b531c24d80cc291f43c322ba8bc62ecd7e23	["*"]	\N	2023-06-01 10:14:55	2023-06-01 10:14:55
113	App\\Models\\User	11	Personal Access Token	0f8ffcb955af3223b51708f21a12c8abd3985354a91e82fb70c6c4eb23d40ee0	["*"]	\N	2023-06-01 10:32:47	2023-06-01 10:32:47
114	App\\Models\\User	11	Personal Access Token	f596f24d8a4bbcb9b9acdaac401ff3af895684b53abdb3170bac34ad7c1216f0	["*"]	\N	2023-06-01 10:51:20	2023-06-01 10:51:20
115	App\\Models\\User	11	Personal Access Token	c0dd0d8b609d766a4c93f88a031bcdac78861ba0b8716d5347ff20ded3f33b79	["*"]	\N	2023-06-01 10:51:32	2023-06-01 10:51:32
116	App\\Models\\User	11	Personal Access Token	c69b40c940cd2dbfaee157ec916475e1657d3699ee03e5f7a38d5a88a67a935d	["*"]	\N	2023-06-01 11:18:52	2023-06-01 11:18:52
117	App\\Models\\User	11	Personal Access Token	47118bd583079729b3070eac689e33e1a2fc2c34d9b697b92150180d09cc2ecb	["*"]	\N	2023-06-01 11:22:42	2023-06-01 11:22:42
118	App\\Models\\User	2	Personal Access Token	cf30b6a4f3bc4f49d921a87fb5ea58bb6f0c69ade9c87bee530400b69b72c9fa	["*"]	\N	2023-06-01 11:24:15	2023-06-01 11:24:15
119	App\\Models\\User	11	Personal Access Token	5840d6bf96572802ecc26062ecded7f2bafb8b1ed3350f3547d9dd43ec92380e	["*"]	\N	2023-06-01 12:01:16	2023-06-01 12:01:16
120	App\\Models\\User	2	Personal Access Token	64d3905263e1ea32452ff626e3aff2ab492510b72b58a08507e4b59a1ae49db4	["*"]	\N	2023-06-01 12:24:25	2023-06-01 12:24:25
121	App\\Models\\User	11	Personal Access Token	3aac1a50be8aa92e341f4eb5fc58af326b1797c271c5c2518c4e0ba5482fd78d	["*"]	\N	2023-06-01 12:26:30	2023-06-01 12:26:30
122	App\\Models\\User	11	Personal Access Token	407dd68e9bd0e133883dc7392fca897706d0ce25437cc267eec7922aae164750	["*"]	\N	2023-06-01 12:50:50	2023-06-01 12:50:50
123	App\\Models\\User	11	Personal Access Token	eb5383260472841df1b9ddad778b8f8fdb0710fbd27c99ee48eb9643f44a02ec	["*"]	\N	2023-06-01 13:30:08	2023-06-01 13:30:08
124	App\\Models\\User	2	Personal Access Token	d259409c75d988e5fe95553abd190db18049c912beadc5e70eafeb2f846d23c5	["*"]	\N	2023-06-01 14:23:48	2023-06-01 14:23:48
125	App\\Models\\User	2	Personal Access Token	9bd350c6dd6a86ba92efd5d609644de03681f0ccffa0090983e4f429660824d9	["*"]	\N	2023-06-01 14:28:27	2023-06-01 14:28:27
126	App\\Models\\User	2	Personal Access Token	22a80f40a360a55b4e0f2586b1f86388fcfb8746d65f780d604c03fe3fdf6986	["*"]	\N	2023-06-01 14:35:11	2023-06-01 14:35:11
127	App\\Models\\User	2	Personal Access Token	f83425e76f3e1c2ee2f0fd8beaaed42f053ccde30d0b4d3b8e36fb0e96c103cb	["*"]	\N	2023-06-01 14:39:28	2023-06-01 14:39:28
128	App\\Models\\User	2	Personal Access Token	0f8a3606dced321532fba3dbba690fbe4a98a3fd34d7fc19a071995d49131298	["*"]	\N	2023-06-01 14:49:33	2023-06-01 14:49:33
129	App\\Models\\User	2	Personal Access Token	a58000136c6d28c679d0f373bb94f03b876ac9f0255a32054ea3e2c1f3492ab3	["*"]	\N	2023-06-01 14:50:45	2023-06-01 14:50:45
130	App\\Models\\User	2	Personal Access Token	5b399f4b70f557295f37c640b4a037e2aa20afe4dcbf8880fc9dd3639466ef89	["*"]	\N	2023-06-01 14:56:45	2023-06-01 14:56:45
131	App\\Models\\User	11	Personal Access Token	9d8c873f225bc4956312bcd3473f30a4f685daf2fc433453ba4736e2549177ca	["*"]	\N	2023-06-01 14:59:30	2023-06-01 14:59:30
132	App\\Models\\User	47	Personal Access Token	86d1809021726813f7408d6f9129ecbe2345c7f8ea81254c60d667a6d7a2bd0a	["*"]	\N	2023-06-01 15:04:26	2023-06-01 15:04:26
133	App\\Models\\User	2	Personal Access Token	c616c527e37042b68c8a769f8b30c65fed36d1300147410ebca926dbb17c1c83	["*"]	\N	2023-06-01 15:29:10	2023-06-01 15:29:10
134	App\\Models\\User	2	Personal Access Token	0f718ad6ef7dc4ad203733dd4069559412fb3db5e87f9cb313de90bac6d6bd32	["*"]	\N	2023-06-02 04:47:56	2023-06-02 04:47:56
135	App\\Models\\User	2	Personal Access Token	c343d7a1ac821072a1417337e38b64ee89f17bda5cc0cc93a4758a1c7fa8dc49	["*"]	\N	2023-06-02 04:52:17	2023-06-02 04:52:17
136	App\\Models\\User	2	Personal Access Token	269817ba6413bcbe386c8912151e872989d3a51db540964adcb6fd44aa6adfe5	["*"]	\N	2023-06-02 05:01:28	2023-06-02 05:01:28
137	App\\Models\\User	11	Personal Access Token	d976ecfe630e0747ec824b34b50c716c2c59260d15c0cb3b7f5673b2f9efb139	["*"]	\N	2023-06-02 05:09:18	2023-06-02 05:09:18
138	App\\Models\\User	2	Personal Access Token	bee7c275d710ca0961235e6e0ac2a0ac0635a2c352540c20f12b5f607d035495	["*"]	\N	2023-06-02 06:08:03	2023-06-02 06:08:03
139	App\\Models\\User	11	Personal Access Token	e6c8f9c54fd1b7a76ae31054dda0506f095341a24e36a9da93cb873ad8ce8fa0	["*"]	\N	2023-06-02 06:20:45	2023-06-02 06:20:45
140	App\\Models\\User	2	Personal Access Token	f68239aec2d452a38825af77ab3b4eee9ecbe661c3a9ebabaa0220b03833faa9	["*"]	\N	2023-06-02 06:41:05	2023-06-02 06:41:05
141	App\\Models\\User	2	Personal Access Token	db9a538df48914db1eedda594613e6cf673630ed0e3a8239ebcc29b0059d6d8f	["*"]	\N	2023-06-02 06:54:05	2023-06-02 06:54:05
142	App\\Models\\User	2	Personal Access Token	b0b9bfb719532041a9b98b3db4286c7c6e89fdcfc91486ef31434733bff08ffd	["*"]	\N	2023-06-02 07:00:27	2023-06-02 07:00:27
143	App\\Models\\User	2	Personal Access Token	b9833213b84ea69e7477818c6d5563985a26d1d90293bca15bb8bc7e1f9e02b6	["*"]	\N	2023-06-02 07:03:46	2023-06-02 07:03:46
144	App\\Models\\User	2	Personal Access Token	d71171a587e01ddeecca96fbc4945b7eb24cace84c488853d237f51eeba21f0f	["*"]	\N	2023-06-02 07:05:29	2023-06-02 07:05:29
145	App\\Models\\User	2	Personal Access Token	b4cd36407d92dec42bec8e0f35dad432af16e2089bbb7d00fde7a23dcafe2dde	["*"]	\N	2023-06-02 07:07:04	2023-06-02 07:07:04
146	App\\Models\\User	2	Personal Access Token	a64761768330b8405b6a00c8f3d42ea4fccc5219e743e8173e049c0f9eeb4d5d	["*"]	\N	2023-06-02 07:08:33	2023-06-02 07:08:33
147	App\\Models\\User	2	Personal Access Token	906f40aab6ed76c22f9623c39fc125c0d829ac75b047b8f7fae1f370f73ddc8b	["*"]	\N	2023-06-02 07:09:30	2023-06-02 07:09:30
148	App\\Models\\User	2	Personal Access Token	84b9980a9708294704999f2bd950b3284ff655253f7121f68f2b6eaddf290a2c	["*"]	\N	2023-06-02 07:13:23	2023-06-02 07:13:23
149	App\\Models\\User	2	Personal Access Token	a671070b405f9e4db9f74d5011c2be2e0dd0ba6b748405f5c3f9bfb124bd6d13	["*"]	\N	2023-06-02 07:25:35	2023-06-02 07:25:35
150	App\\Models\\User	48	Personal Access Token	95cde00f63ad5c47afbb15311bdec7fbb0fc588b9d4f7c629becc403aac4ee8d	["*"]	\N	2023-06-02 07:32:53	2023-06-02 07:32:53
151	App\\Models\\User	48	Personal Access Token	5c2fd687b36ae0667f9346bc3273059eaa59c8609c460e89daf91963d2854f8b	["*"]	\N	2023-06-02 07:59:27	2023-06-02 07:59:27
152	App\\Models\\User	49	Personal Access Token	073889678804c5b5b84d17f60ff80ee22043b3812659f936d0b2184643c17f2a	["*"]	\N	2023-06-02 08:04:31	2023-06-02 08:04:31
153	App\\Models\\User	50	Personal Access Token	589b4bfdb0d94a90f3d11e1b71dd798552a8d250784871695a527b8362fb2306	["*"]	\N	2023-06-02 08:50:22	2023-06-02 08:50:22
154	App\\Models\\User	50	Personal Access Token	cde5e91f18a4d95a76b983258c7af3ee83996c40f195fa2f167693fd38a8365f	["*"]	\N	2023-06-02 08:53:11	2023-06-02 08:53:11
155	App\\Models\\User	2	Personal Access Token	0bcec5663fc425f74b956d5f16dbbb0767211e2207dcb537e99b4f96a27cffd1	["*"]	\N	2023-06-02 08:56:01	2023-06-02 08:56:01
156	App\\Models\\User	2	Personal Access Token	b64f42217b5d06fde14387a6c7426ebdd748583a1cd8942bfe0499b2f415528e	["*"]	\N	2023-06-02 09:03:54	2023-06-02 09:03:54
157	App\\Models\\User	48	Personal Access Token	74fae86b2e8058229213c94d8c9deb322c2c0d69adb0be8b5bdcfb8f4fdb93d8	["*"]	\N	2023-06-02 09:12:05	2023-06-02 09:12:05
158	App\\Models\\User	2	Personal Access Token	75df19bc6369545c77d66d57b70ff767a16b15bc8a61bd1fbdc3c6409fc22a67	["*"]	\N	2023-06-02 09:18:43	2023-06-02 09:18:43
159	App\\Models\\User	2	Personal Access Token	d01dc68bbf323454cb2b3ac27d0acce87c1baa5ad0d1f09311e240e572cfd9a5	["*"]	\N	2023-06-02 10:27:14	2023-06-02 10:27:14
160	App\\Models\\User	2	Personal Access Token	78884c120530b55e0d9ed5e92fe2821477da3114fddfb80081fb2014613c033a	["*"]	\N	2023-06-02 11:01:41	2023-06-02 11:01:41
161	App\\Models\\User	48	Personal Access Token	b8b734ed69b58c658288e66174d684fbab688057d3ce25a9a9e561f9e928e460	["*"]	\N	2023-06-02 11:24:25	2023-06-02 11:24:25
162	App\\Models\\User	2	Personal Access Token	bc139aa343fa67acfb781583732d086758665cccf7d74eb5ecad51ae122520a2	["*"]	\N	2023-06-02 12:34:25	2023-06-02 12:34:25
163	App\\Models\\User	2	Personal Access Token	211701631b3d556189d37e2aac8b11138ce5387ddddcf99972f1d833b8d62f1d	["*"]	\N	2023-06-02 12:39:35	2023-06-02 12:39:35
164	App\\Models\\User	2	Personal Access Token	007633f083289ae90c84615647b32c927482f697c109f09612a83c222d5a314b	["*"]	\N	2023-06-02 12:41:22	2023-06-02 12:41:22
165	App\\Models\\User	40	Personal Access Token	30cd84d63d7315e9ee35f795a988900208a392aa680d6849506610bd0b5a328e	["*"]	\N	2023-06-02 12:42:49	2023-06-02 12:42:49
166	App\\Models\\User	2	Personal Access Token	2dc7e7fc2cc9cd7043c9a26c7b4a8d9e74265753cc26c5f72816d96bde049037	["*"]	\N	2023-06-02 12:49:53	2023-06-02 12:49:53
167	App\\Models\\User	11	Personal Access Token	97f9fed5e2f8be1b3cfdff455588b4adc50893200476dc3eb3754629d472a62b	["*"]	\N	2023-06-02 16:20:33	2023-06-02 16:20:33
168	App\\Models\\User	11	Personal Access Token	7b9b384de4ce5c850df7960ac3788a42801b558969e80b3160dd4b21885c4684	["*"]	\N	2023-06-02 16:21:41	2023-06-02 16:21:41
169	App\\Models\\User	2	Personal Access Token	3e6ae82d88f86e92bb570a5c2326d67b8c00e69d7dc40d6412df85e354d846dd	["*"]	\N	2023-06-02 16:55:54	2023-06-02 16:55:54
170	App\\Models\\User	2	Personal Access Token	8e502eb940f2ca890667f5a4934575979d732647ea9bcbb0459fd557c2462f83	["*"]	\N	2023-06-03 02:38:37	2023-06-03 02:38:37
171	App\\Models\\User	11	Personal Access Token	90c30f3c83a9a2a11be864648407b67c531cdaf7a4ec0f3e12e1fa1b3e2a3de5	["*"]	\N	2023-06-03 05:52:01	2023-06-03 05:52:01
172	App\\Models\\User	2	Personal Access Token	3f6ed454a32957bac505b1d23c0fc528aa6eaf8a360d8cd16a09fd6299bd2a79	["*"]	\N	2023-06-03 06:40:38	2023-06-03 06:40:38
173	App\\Models\\User	51	Personal Access Token	7f61267a397a40e8cc9489336b3e6e33f2a87c27a88a9e86917644e2ba5265eb	["*"]	\N	2023-06-03 11:43:20	2023-06-03 11:43:20
174	App\\Models\\User	52	Personal Access Token	ba1bc2a82beb21354d3813d937b9f9bbad77cfa2b687be92057488b4160aa6ce	["*"]	\N	2023-06-03 11:52:46	2023-06-03 11:52:46
175	App\\Models\\User	53	Personal Access Token	e2017dd331eaee5215dbfe41da6e436943a1a8e70772dba5694409e73088c452	["*"]	\N	2023-06-03 11:59:21	2023-06-03 11:59:21
176	App\\Models\\User	48	Personal Access Token	00989d6b92d14adfa942232023ecc88c8a6bc3a69dc262491e13d2a993202366	["*"]	\N	2023-06-03 13:42:58	2023-06-03 13:42:58
177	App\\Models\\User	48	Personal Access Token	c94ec627eef0a373fbf6b6c34b0e3a2cb8188ee37701f27aec23c947fa018ad3	["*"]	\N	2023-06-03 14:06:25	2023-06-03 14:06:25
178	App\\Models\\User	48	Personal Access Token	029b78c0b93c8d310282cbfc3b4b94a194a31d01ff0effe6bf8e4086476bdebe	["*"]	\N	2023-06-03 14:37:34	2023-06-03 14:37:34
179	App\\Models\\User	2	Personal Access Token	8a4e24fd24f73dffbd104c38d2a3f4ffb5b6df252447a3be836ef9abedf0f852	["*"]	\N	2023-06-05 04:01:05	2023-06-05 04:01:05
180	App\\Models\\User	2	Personal Access Token	d1c9455e6469dd1a69f6275f7351a355e3992ca44459d61454dbae3b797b12e1	["*"]	\N	2023-06-05 04:07:35	2023-06-05 04:07:35
181	App\\Models\\User	2	Personal Access Token	b854e7df27a1ffcdef6a67271f61a7892c5f88f756e94a3f7b8a7252893b2a84	["*"]	\N	2023-06-05 05:26:09	2023-06-05 05:26:09
182	App\\Models\\User	2	Personal Access Token	05a9d3cc3ca60a307be7dfdf18cd609f21305844e42d6cf03fd44cf9aea419ed	["*"]	\N	2023-06-05 05:30:44	2023-06-05 05:30:44
183	App\\Models\\User	53	Personal Access Token	6ece246db5020d212290e631611b2c370222f671bf7e18b7ef29845b190b1768	["*"]	\N	2023-06-05 06:16:13	2023-06-05 06:16:13
184	App\\Models\\User	2	Personal Access Token	aa7ff0376ffc98762e62e76f19fb9f2bc0e0abdc1d97ba5bd6355e586cdc84fc	["*"]	\N	2023-06-05 06:18:50	2023-06-05 06:18:50
185	App\\Models\\User	53	Personal Access Token	0df22e823c0cf3af67e808b47bf82784a38d2bb192f1dd9d77c94df981e36b91	["*"]	\N	2023-06-05 07:10:58	2023-06-05 07:10:58
186	App\\Models\\User	2	Personal Access Token	c78d7354c3109913bd5624923385776b059e9ed83eec257b670e62c0c8b35745	["*"]	\N	2023-06-05 07:39:26	2023-06-05 07:39:26
187	App\\Models\\User	2	Personal Access Token	f402e07478f15eddb077ad7e1fe2d61a996aabe0b97936f95c45079ae65fdf62	["*"]	\N	2023-06-05 07:58:39	2023-06-05 07:58:39
188	App\\Models\\User	53	Personal Access Token	faee15b887054966e052f89a7c04f0d1fa0e1c836ccbe51fb2124453ee0ed596	["*"]	\N	2023-06-05 08:09:53	2023-06-05 08:09:53
189	App\\Models\\User	54	Personal Access Token	fd9a63ad513eaec5624b94742aeeafc6653650698ca2dc3b861b8d552d1e4cee	["*"]	\N	2023-06-05 08:52:31	2023-06-05 08:52:31
190	App\\Models\\User	2	Personal Access Token	3f785aa8b664eb532120cb076da62760e4fba60f92cdddbdcb5692c08eadb421	["*"]	\N	2023-06-05 09:57:19	2023-06-05 09:57:19
191	App\\Models\\User	2	Personal Access Token	efb5c22cd960ad6861d90d0e45b8e020b5917352ffc8774706aa5b3a37a8f288	["*"]	\N	2023-06-05 10:11:41	2023-06-05 10:11:41
192	App\\Models\\User	2	Personal Access Token	761e70f8d30120c79320205914722e34c8f9a2e1c64f8798e55ccb69cbe4e4b4	["*"]	\N	2023-06-05 10:14:08	2023-06-05 10:14:08
193	App\\Models\\User	2	Personal Access Token	46468bdc0f1073b62ff812e212f61b4691d3b66bb3abd2737763a305c363c08a	["*"]	\N	2023-06-05 10:19:05	2023-06-05 10:19:05
194	App\\Models\\User	2	Personal Access Token	e0c5ef81c20cf0637362fa4a55898d92255732b81987fcea790e464ad8ae5f96	["*"]	\N	2023-06-05 10:32:24	2023-06-05 10:32:24
195	App\\Models\\User	2	Personal Access Token	4333e0f2580f7bfb21b62016c4d13bedc3bbd56bb50f69d7f574f27397d9a1e7	["*"]	\N	2023-06-05 11:50:40	2023-06-05 11:50:40
196	App\\Models\\User	46	Personal Access Token	6f2c6c2f81f7b95cb7b4b8dfe479f3fc17e6be8fdf044469ea8c02e3f3925c1b	["*"]	\N	2023-06-05 12:33:30	2023-06-05 12:33:30
197	App\\Models\\User	46	Personal Access Token	0b1877525e98c210892039550b129b08c7ed0e742ed9535d5362b2aa3352e59e	["*"]	\N	2023-06-05 12:33:49	2023-06-05 12:33:49
198	App\\Models\\User	55	Personal Access Token	fdfd00cb966d3ad286a0843b13d21677ee14b4be173220d1b1c335c2510c4505	["*"]	\N	2023-06-05 12:55:51	2023-06-05 12:55:51
199	App\\Models\\User	2	Personal Access Token	918f765b33ef9f6ac7d4f048742190a4a809d903609b0512dd05af314b2dce96	["*"]	\N	2023-06-05 13:59:51	2023-06-05 13:59:51
200	App\\Models\\User	2	Personal Access Token	f20d45d8f52088296ae9cc79477fd63921ca3e5dc73e5c788a3d3bf1a3bc430c	["*"]	\N	2023-06-05 17:17:35	2023-06-05 17:17:35
201	App\\Models\\User	2	Personal Access Token	1abc41b7a79b754520b48612504a759e0edde44393d908b373f3f1ccff7d75ae	["*"]	\N	2023-06-05 17:20:42	2023-06-05 17:20:42
202	App\\Models\\User	56	Personal Access Token	188edd224d7752919ba298762c2b764936e55994dda53af872731f6770f9bf01	["*"]	\N	2023-06-06 05:34:27	2023-06-06 05:34:27
203	App\\Models\\User	57	Personal Access Token	e2543b44504828047493bd6c04551b1d8e9162767f248b6dcf9cb21cd1ba9732	["*"]	\N	2023-06-06 05:34:52	2023-06-06 05:34:52
204	App\\Models\\User	2	Personal Access Token	f0abc9d40d311568ef77ee0cae9821cfa7052a1f098a57f80ec9bdc16feef9f5	["*"]	\N	2023-06-06 05:55:46	2023-06-06 05:55:46
205	App\\Models\\User	2	Personal Access Token	99157340ea62d0e78592408b071cd0d8e52ce95d0d5ef965c5c797c3aae79285	["*"]	\N	2023-06-06 06:16:47	2023-06-06 06:16:47
206	App\\Models\\User	2	Personal Access Token	01b3a0ed02fa21c94a7c0983389ee3e64edce0dc98f82ea2d6586f02fb5c9d41	["*"]	\N	2023-06-06 06:33:49	2023-06-06 06:33:49
207	App\\Models\\User	2	Personal Access Token	3bc01c3fc753b3952503253d1b83943d5dffe0e56df453f3a800fc4ae4d5125b	["*"]	\N	2023-06-06 06:47:03	2023-06-06 06:47:03
208	App\\Models\\User	2	Personal Access Token	8c0594ef3b9742e814ef521b1670fccc129b34a341916e0535375205c71bc4db	["*"]	\N	2023-06-06 07:27:34	2023-06-06 07:27:34
209	App\\Models\\User	2	Personal Access Token	a09f7c7a7c668af13c45976db78f9382bd647051d9f5e6a959fbcd4e7998a6c9	["*"]	\N	2023-06-06 08:03:18	2023-06-06 08:03:18
210	App\\Models\\User	2	Personal Access Token	fe06ffef29f1f488cae147ac31a3e45b77076e20d507848900ecac345eb50fab	["*"]	\N	2023-06-06 08:06:14	2023-06-06 08:06:14
211	App\\Models\\User	2	Personal Access Token	e319f68dde4da312389bae9ed7ff931449c7e7fc7c2304ac2edbab3401194465	["*"]	\N	2023-06-06 08:20:40	2023-06-06 08:20:40
212	App\\Models\\User	2	Personal Access Token	0740990becca170d890029c619ef0b455f2f3a02f8b47057783b63db582ee41a	["*"]	\N	2023-06-06 09:09:41	2023-06-06 09:09:41
213	App\\Models\\User	2	Personal Access Token	028754831e4ae8f00ae59ecef567eac4df3eaab678dc0becb5240d2b801becee	["*"]	\N	2023-06-06 10:14:33	2023-06-06 10:14:33
214	App\\Models\\User	2	Personal Access Token	5904ecd50e80e3eec1af79c7a74c487407d7615834dc59ad7c87c2a9e47eff51	["*"]	\N	2023-06-06 10:50:06	2023-06-06 10:50:06
215	App\\Models\\User	54	Personal Access Token	c1ec79b1651c74a145f951451b2c6f97540db63cb108024dcea45f42ed997b97	["*"]	\N	2023-06-06 11:08:38	2023-06-06 11:08:38
216	App\\Models\\User	54	Personal Access Token	285d97cd94c7a4a2a4fcf38edf10a0cc8b4db7b3da0c80dda184e18d2a5f3835	["*"]	\N	2023-06-06 11:50:22	2023-06-06 11:50:22
217	App\\Models\\User	54	Personal Access Token	fe8cd04a314c71a7befa64c87b237f913ec381fcee67a31913f771d64ecb6032	["*"]	\N	2023-06-06 11:55:40	2023-06-06 11:55:40
218	App\\Models\\User	58	Personal Access Token	ec7df4bf90fdb616b8a843f537e27ec62cbe39cdea9e4a110b4835ab1214b83e	["*"]	\N	2023-06-06 12:00:10	2023-06-06 12:00:10
219	App\\Models\\User	2	Personal Access Token	1eb57bdf74bb374e74bfe9857f8b0cae58031e99922940fb0dd872da6b4848de	["*"]	\N	2023-06-06 12:00:29	2023-06-06 12:00:29
220	App\\Models\\User	54	Personal Access Token	becd6074dbaa3a52e17de083bf73607892757f5d243755b93d8161d218dd330b	["*"]	\N	2023-06-06 12:36:23	2023-06-06 12:36:23
221	App\\Models\\User	54	Personal Access Token	e585907f73e3f76503746ea684471b48c5e3c19f31973276c94b614d528e028c	["*"]	\N	2023-06-06 12:53:05	2023-06-06 12:53:05
222	App\\Models\\User	54	Personal Access Token	78f6050b81f2e2e11ee977217bbe8a536fe5e535640c6a395e6fdcdba4a44aa2	["*"]	\N	2023-06-06 12:57:26	2023-06-06 12:57:26
223	App\\Models\\User	2	Personal Access Token	1e23f9d19ba9801dcde0d30edc0e40529bd9ad8d5b73d1ea309926130da76102	["*"]	\N	2023-06-06 13:06:45	2023-06-06 13:06:45
224	App\\Models\\User	2	Personal Access Token	df1336fe1e39e7aa1393aa4f716619bf9ec9f5d2c8fb3f4ce00fc69b1d36b23d	["*"]	\N	2023-06-06 13:53:22	2023-06-06 13:53:22
225	App\\Models\\User	54	Personal Access Token	b02175d43a74408410f9872b0b89a57d491e31c4c76a1cf41286a7ac7f710338	["*"]	\N	2023-06-06 13:58:36	2023-06-06 13:58:36
226	App\\Models\\User	54	Personal Access Token	60967063439962d306ed9e7667b20916468c7c241eff40d7f09ff9fc1054f068	["*"]	\N	2023-06-06 14:12:30	2023-06-06 14:12:30
227	App\\Models\\User	54	Personal Access Token	bba2b8ef2a91d49c34df989886a2fc7c86bb3f567968010001ca63cc213bf5ec	["*"]	\N	2023-06-06 14:17:41	2023-06-06 14:17:41
228	App\\Models\\User	54	Personal Access Token	0d79ba5bce2366856f8319202aca572dd648f87922c3f75998963c5ed43eb887	["*"]	\N	2023-06-06 14:18:26	2023-06-06 14:18:26
229	App\\Models\\User	54	Personal Access Token	2e44766b50964726230d29f9338daea16dcdf449ba5b10252f7ef9e11edf1f06	["*"]	\N	2023-06-06 14:29:59	2023-06-06 14:29:59
230	App\\Models\\User	2	Personal Access Token	023ac08d59cc2ba2b7f53743de7f1bd7db7620ced6f5260459b85834bcf3e942	["*"]	\N	2023-06-07 02:55:09	2023-06-07 02:55:09
231	App\\Models\\User	54	Personal Access Token	3867529cd5e8fc20e42de332965456a9066445242f22781d8bf2400513fe77dc	["*"]	\N	2023-06-07 04:59:00	2023-06-07 04:59:00
232	App\\Models\\User	54	Personal Access Token	c17d5cd72b32bab1f99752d44fc4ae9e33f5255bd9d0446669800c76df24a7ec	["*"]	\N	2023-06-07 04:59:47	2023-06-07 04:59:47
233	App\\Models\\User	54	Personal Access Token	b0dcbee260f3d8385e4d22de6a5199b838899a86f517b4c39f3a5a100528ba5b	["*"]	\N	2023-06-07 06:06:22	2023-06-07 06:06:22
234	App\\Models\\User	54	Personal Access Token	4296c92997efce0edbb0f37d09ad3e9b133f99217e053e368b5c9d563fa30067	["*"]	\N	2023-06-07 06:12:41	2023-06-07 06:12:41
235	App\\Models\\User	54	Personal Access Token	8b199606ac571f3c193867f38ee091a97bc5f9099c23587c25c44e3a208d549c	["*"]	\N	2023-06-07 06:27:39	2023-06-07 06:27:39
236	App\\Models\\User	54	Personal Access Token	6d8d060f80b4d720f9401f8a1cd0656045e462f4ae62926aa382f8186b707e02	["*"]	\N	2023-06-07 12:00:06	2023-06-07 12:00:06
237	App\\Models\\User	54	Personal Access Token	19d56966e819289e26c696bc62376a3e7f09f64263ac59fb469a6c9b97e61fc9	["*"]	\N	2023-06-07 13:40:46	2023-06-07 13:40:46
238	App\\Models\\User	2	Personal Access Token	2c971aa3475db243d8181b2450f8ddc1223d20cef884c1dbe6bafa8afd85c212	["*"]	\N	2023-06-07 13:53:03	2023-06-07 13:53:03
239	App\\Models\\User	54	Personal Access Token	8d9d12c6389507243d86bb64666f8eed32701af894f6862115809a47ba7a0e39	["*"]	\N	2023-06-08 06:11:30	2023-06-08 06:11:30
240	App\\Models\\User	54	Personal Access Token	e6c2f46bf71e62781bf43da3cd4ebf57baa12cadf529ff2c30dcf65065245f2e	["*"]	\N	2023-06-08 06:37:16	2023-06-08 06:37:16
241	App\\Models\\User	2	Personal Access Token	747f894aab630a4b5709d4ef4c2928140257cb26ae5cbbdc2498cbfa0c43166d	["*"]	\N	2023-06-08 07:23:03	2023-06-08 07:23:03
242	App\\Models\\User	2	Personal Access Token	0abf9e459c31183a6d98b1312f3797827516b6462593bd2940aeb8682d3bdf60	["*"]	\N	2023-06-08 07:44:17	2023-06-08 07:44:17
243	App\\Models\\User	54	Personal Access Token	e4a5254a8a3eb9fb1113283c64bd4a2e77a3d37394231db249412a606b82b579	["*"]	\N	2023-06-08 07:45:13	2023-06-08 07:45:13
244	App\\Models\\User	54	Personal Access Token	9574b258c6deab4248e6501e82a18deac8d57889209f47e96b8317fb45b48e05	["*"]	\N	2023-06-08 07:49:40	2023-06-08 07:49:40
245	App\\Models\\User	55	Personal Access Token	27b0a4aa0fb85ce7ad7498e9f9f34abcb41a1136f1ed295ab03cf7e951313c7b	["*"]	\N	2023-06-08 07:49:53	2023-06-08 07:49:53
246	App\\Models\\User	2	Personal Access Token	f868680275afbab918fe17bae5d9687107cac03ba98cb1d08dac3d33ee19d5b7	["*"]	\N	2023-06-12 07:21:16	2023-06-12 07:21:16
247	App\\Models\\User	54	Personal Access Token	4c3a278c7704154a57552303ff28891af679d731dff1db3ce01e681d140f0c08	["*"]	\N	2023-06-12 09:11:19	2023-06-12 09:11:19
248	App\\Models\\User	59	Personal Access Token	8c00700439529bbf81e74c7095991af373968eaeaf7c13a4006e976d68ab9f6b	["*"]	\N	2023-06-12 09:20:45	2023-06-12 09:20:45
249	App\\Models\\User	54	Personal Access Token	61c8147b3298f212e36fdded01dce23d0f8ee3c5de041a8e5049bb32f7905f69	["*"]	\N	2023-06-12 09:40:05	2023-06-12 09:40:05
250	App\\Models\\User	59	Personal Access Token	1a1866fa98ce3750de555ef79666ecfcb33f9ba5d38d2e487ea2f5b4aaf53d35	["*"]	\N	2023-06-12 10:16:45	2023-06-12 10:16:45
251	App\\Models\\User	59	Personal Access Token	d0c66780ae943446321f0df30a7fb73e7ce16d037b2fc5d5846080326950a27e	["*"]	\N	2023-06-12 10:17:28	2023-06-12 10:17:28
252	App\\Models\\User	59	Personal Access Token	524202f767ddb8b5878a317f9a34c88db35c414c47fc230ab8deb669fb1b34ae	["*"]	\N	2023-06-12 10:22:14	2023-06-12 10:22:14
253	App\\Models\\User	59	Personal Access Token	0b358b73a9d238dbbce3d659f393ebab10b4e7cc9a6abb506c8a4b3b82a4fbd0	["*"]	\N	2023-06-12 11:55:58	2023-06-12 11:55:58
254	App\\Models\\User	59	Personal Access Token	423bbb6b551d7e7911a725bc37112222b9748441d36c8004518781137986b01b	["*"]	\N	2023-06-13 03:45:26	2023-06-13 03:45:26
255	App\\Models\\User	54	Personal Access Token	14ecccf9a4fbfbfbdf971500834bfdcc6fa7f46d58973525b47cfe6a5ca75352	["*"]	\N	2023-06-13 05:37:37	2023-06-13 05:37:37
256	App\\Models\\User	54	Personal Access Token	ed0894432fba8a7c34da4f487f920360ba0e565609d95f974b31ee1f0560fdbb	["*"]	\N	2023-06-13 06:50:24	2023-06-13 06:50:24
257	App\\Models\\User	2	Personal Access Token	81698c4600bc000708b4b0d54005f685a76c74410f9618813dff205fe09fc45a	["*"]	\N	2023-06-13 08:24:55	2023-06-13 08:24:55
258	App\\Models\\User	60	Personal Access Token	ca7ee629522efa965e1f2299b71adacb85206d0d1e818d12590ad3a6a168fb1c	["*"]	\N	2023-06-14 13:28:33	2023-06-14 13:28:33
259	App\\Models\\User	61	Personal Access Token	93365f03b96539072baa6243fa64da24696982b4187de00fe6294b999b44dd86	["*"]	\N	2023-06-14 14:24:22	2023-06-14 14:24:22
260	App\\Models\\User	61	Personal Access Token	aa675de9e7b657fc1dfafbd4dd49ae72f5c66fdddd888aa244cce335ef6dede2	["*"]	\N	2023-06-15 08:19:15	2023-06-15 08:19:15
261	App\\Models\\User	62	Personal Access Token	171bc18ba02e45091831c9f1f51d1202d45d31042333cbc2ed3807c1f9d1b4b4	["*"]	\N	2023-06-15 08:52:02	2023-06-15 08:52:02
262	App\\Models\\User	54	Personal Access Token	b4bc373fec095026b82caa1207c0fbd2ad85aa5055f858bba891f0272db6623b	["*"]	\N	2023-06-15 09:46:36	2023-06-15 09:46:36
263	App\\Models\\User	62	Personal Access Token	7ca2ca6927c74450e21f6b37da3d37522acdf8d5ea7851bd73c0f354267b3b66	["*"]	\N	2023-06-15 10:29:25	2023-06-15 10:29:25
264	App\\Models\\User	61	Personal Access Token	f7ff65224cc8bdc3b34476ceb06da2ae4908dcd245a24dd2f6a9ac08db625a6a	["*"]	\N	2023-06-15 10:36:58	2023-06-15 10:36:58
265	App\\Models\\User	62	Personal Access Token	61041e8392d514970c443fe3f5633068b301c3662329aaf9e947a6bd329f0007	["*"]	\N	2023-06-15 10:38:22	2023-06-15 10:38:22
266	App\\Models\\User	63	Personal Access Token	20bc007235b2933f84c580d511d5d6c4c8db4170f314e2c01de6e54697fb6ed9	["*"]	\N	2023-06-16 08:04:25	2023-06-16 08:04:25
267	App\\Models\\User	59	Personal Access Token	2e1c9a2a25c321a692929bab2f5fc3c1a61ac6da5678f78ff002ea8c498873ed	["*"]	\N	2023-06-16 12:09:43	2023-06-16 12:09:43
268	App\\Models\\User	59	Personal Access Token	d76b45187141da1e0535a8c4e3ce4ea4623fc850e4d85d5239ce8b9d5091e64b	["*"]	\N	2023-06-17 04:56:59	2023-06-17 04:56:59
269	App\\Models\\User	59	Personal Access Token	801b95cd057f6e1a5978590f96e588e59a8032ac643a7f0930682d3cc7983d62	["*"]	\N	2023-06-17 05:42:50	2023-06-17 05:42:50
270	App\\Models\\User	59	Personal Access Token	059c25442a3d4fa35ea5a7b604cf4a4952ba43c76160e7b0646d63e652e3be6e	["*"]	\N	2023-06-17 06:32:57	2023-06-17 06:32:57
271	App\\Models\\User	59	Personal Access Token	a231d24b9ebfc004d9e84ecd586bc7a424c6163ddb23b6cb9f8f330df8b2352e	["*"]	\N	2023-06-17 07:23:46	2023-06-17 07:23:46
272	App\\Models\\User	54	Personal Access Token	64fc2d0ab52c01bd1d9ba615a50285ce064ea197351d8d846a6611801b2ef49e	["*"]	\N	2023-06-17 07:27:16	2023-06-17 07:27:16
273	App\\Models\\User	54	Personal Access Token	6daea7ddd0c298db62458e8ee0c8b9722217566710467a781c35b1354836364f	["*"]	\N	2023-06-17 08:10:20	2023-06-17 08:10:20
274	App\\Models\\User	54	Personal Access Token	22b970a9ec7689598399421a67b2a3ba5ef59b865971cf258815e163b6b940a8	["*"]	\N	2023-06-17 08:16:34	2023-06-17 08:16:34
275	App\\Models\\User	59	Personal Access Token	0571f552c0dbf7b59f24427a0a681e8c7bc6660e13da514fd6b6f8156f22d70c	["*"]	\N	2023-06-17 09:01:07	2023-06-17 09:01:07
276	App\\Models\\User	59	Personal Access Token	0cd36aab2179fa62669a693ffa69bf97f203755c3dc8a3ccfa7788630c6896d6	["*"]	\N	2023-06-17 09:14:18	2023-06-17 09:14:18
277	App\\Models\\User	54	Personal Access Token	6ad48a60daa1ac8f37e4a83769b794dc58ce937656d653c4058b116ae07f489e	["*"]	\N	2023-06-17 10:39:10	2023-06-17 10:39:10
278	App\\Models\\User	54	Personal Access Token	cbdde26e77753feaff8fa0d792fde5e4f71a7874e12940b23546b86f81ca3651	["*"]	\N	2023-06-17 10:43:32	2023-06-17 10:43:32
279	App\\Models\\User	54	Personal Access Token	ca9fb2706be6924ce25389e902cb2f188110a801077c0ada5b7c24b95a018e73	["*"]	\N	2023-06-17 10:44:35	2023-06-17 10:44:35
280	App\\Models\\User	59	Personal Access Token	55d074eabc5e27f133cada720d317c47f8e6910e87ce7bdc164617165dac3266	["*"]	\N	2023-06-17 12:50:23	2023-06-17 12:50:23
281	App\\Models\\User	2	Personal Access Token	8b2461e202ccbea8e9d80975be7e7c2f048114bf5e3a396880403467249a8f3a	["*"]	\N	2023-06-20 09:30:18	2023-06-20 09:30:18
282	App\\Models\\User	2	Personal Access Token	7fd422f6ea44bc4a2418c61636db3219c6d217acaf26b6979dff50d8f72c6337	["*"]	\N	2023-06-20 10:02:11	2023-06-20 10:02:11
283	App\\Models\\User	54	Personal Access Token	2c50e763e3eb5694353fba473fbd531c0bc74a28c91a515d6d7989fd29b07bf9	["*"]	\N	2023-06-20 10:03:13	2023-06-20 10:03:13
284	App\\Models\\User	54	Personal Access Token	bd1f8582565939a32d336a80cc34250a55d7d370460f66ee8c0ed7b5c4a9a586	["*"]	\N	2023-06-20 12:56:57	2023-06-20 12:56:57
285	App\\Models\\User	59	Personal Access Token	2e09f02bc2ae53a88f48e64a7a0bd6ebb5bae6e610a020e8013254c8981b1746	["*"]	\N	2023-06-21 02:19:34	2023-06-21 02:19:34
286	App\\Models\\User	54	Personal Access Token	d2234e1fbebce8a07b5a3dd97ca51bcce4f57626de1ef42ec7fadb8a638a2704	["*"]	\N	2023-06-21 06:40:27	2023-06-21 06:40:27
287	App\\Models\\User	54	Personal Access Token	9d3c88f337aca2f6737a599dd6bc5d9dada882ffeaefc91a4f3401255e5daf18	["*"]	\N	2023-06-21 07:43:55	2023-06-21 07:43:55
288	App\\Models\\User	64	Personal Access Token	4a8406bf973f11ca1619d805e1288e1ef906da31abbabddd56ce462d3926e2bb	["*"]	\N	2023-06-21 10:45:20	2023-06-21 10:45:20
289	App\\Models\\User	59	Personal Access Token	c28a1962822c0b7d029bea06e138df9a6e518b1543f45064d015d7e2187eb7a3	["*"]	\N	2023-06-21 10:57:38	2023-06-21 10:57:38
290	App\\Models\\User	59	Personal Access Token	ebe2a433c7b00b370187360ea8d00bbc7ffc435f3206312afdbb832d28781647	["*"]	\N	2023-06-21 10:59:05	2023-06-21 10:59:05
291	App\\Models\\User	64	Personal Access Token	4f9e7155ec435c4be49725bf94945149195390427d87be0db6ce8d8fd4ad3515	["*"]	\N	2023-06-21 11:30:37	2023-06-21 11:30:37
292	App\\Models\\User	54	Personal Access Token	8536970ed441b1b8846b8c65ef91f67648b39739325e8326fadf922c4d9cfe55	["*"]	\N	2023-06-21 11:32:03	2023-06-21 11:32:03
293	App\\Models\\User	64	Personal Access Token	b9572fabe94bba2fb1f8c1b1653e3ec19010c21636d360bb29d2d3c95646a8b4	["*"]	\N	2023-06-21 12:26:57	2023-06-21 12:26:57
294	App\\Models\\User	59	Personal Access Token	d6010fef7cfa9086fb60448323060c7b8b92539af5aa985d2ad8d7ac80bcc115	["*"]	\N	2023-06-21 13:05:22	2023-06-21 13:05:22
295	App\\Models\\User	54	Personal Access Token	bbc3c799ba5f02cb5721782365307582bc2b0da3f246102677ec91578a94c1c7	["*"]	\N	2023-06-22 09:09:19	2023-06-22 09:09:19
296	App\\Models\\User	2	Personal Access Token	e3299402ea1c020bc114641033b1b132fa6f2b3b4509891f3de1d54d6734901d	["*"]	\N	2023-06-22 09:33:41	2023-06-22 09:33:41
297	App\\Models\\User	65	Personal Access Token	6525262ba1d0de8bc5ad287d98abb166702aed3207ecadfc80299d84f36dd497	["*"]	\N	2023-06-22 09:39:22	2023-06-22 09:39:22
298	App\\Models\\User	54	Personal Access Token	3a7c52a23b61d92f0760e358dfb3989e369e0f36cc0eeb71e5dae19f0531ccfc	["*"]	\N	2023-06-22 09:40:59	2023-06-22 09:40:59
299	App\\Models\\User	2	Personal Access Token	34d1070a8fee16b2b601e3552872fa5ae1a47cbce4f94a9809d49634fa15aa58	["*"]	\N	2023-06-22 10:55:08	2023-06-22 10:55:08
300	App\\Models\\User	66	Personal Access Token	76620c1dec1e3c492d4681d6896b34529d0ffa32e540fd6cc4ea0cf00963fd19	["*"]	\N	2023-07-18 07:30:56	2023-07-18 07:30:56
301	App\\Models\\User	67	Personal Access Token	a4ba8b00d992a9cc9a1984586c7a942a021ead4a72228cd9c058c1d455255d34	["*"]	\N	2023-07-19 07:24:34	2023-07-19 07:24:34
302	App\\Models\\User	68	Personal Access Token	b1e5cc32b621f7e46975afed070d7384e3ed376d99217598d01319a4a1cc70c9	["*"]	\N	2023-07-19 08:10:50	2023-07-19 08:10:50
303	App\\Models\\User	1	Personal Access Token	f68c6a29a739fd180d9aeb76d5a776ab0d1ce4d129fefc052575e86d7ab36577	["*"]	\N	2023-07-20 05:30:37	2023-07-20 05:30:37
304	App\\Models\\User	1	Personal Access Token	899779294ed27e280dee92be6c2c7ea218ec536c2e8ffe52edacc2858c80107d	["*"]	\N	2023-07-20 05:32:03	2023-07-20 05:32:03
305	App\\Models\\User	54	Personal Access Token	1a88b978341518815a5843e9cf4090ecebbbc832a828d4bc88bbfc492611f9a6	["*"]	\N	2023-07-20 06:39:41	2023-07-20 06:39:41
306	App\\Models\\User	54	Personal Access Token	0ab009bd15658463c8d07cc16c0d2b2f8a296d3c7f0da31e0484de076adf421f	["*"]	\N	2023-07-20 11:02:44	2023-07-20 11:02:44
307	App\\Models\\User	69	Personal Access Token	077711f0e81c6f4bae8be851fd91550e13449a99ab8ea649b1d3935408693566	["*"]	\N	2023-07-20 11:35:52	2023-07-20 11:35:52
308	App\\Models\\User	69	Personal Access Token	59bb527b40c1dc8c17641954d39a47824a5f212126e89c9c6d7918d2a2f3e879	["*"]	\N	2023-07-20 11:36:11	2023-07-20 11:36:11
309	App\\Models\\User	54	Personal Access Token	5fe9ead23a3bae2f0b30cafc29411aa8e4f020d83183e0f389df91ef1d7f2837	["*"]	\N	2023-07-20 11:48:17	2023-07-20 11:48:17
310	App\\Models\\User	69	Personal Access Token	da8aa593ff61ffad9ea3c4921d768f993e7ade6c68586a1933e9103b1d1245f1	["*"]	\N	2023-07-20 11:56:04	2023-07-20 11:56:04
311	App\\Models\\User	70	Personal Access Token	9bc34393878b6af377d8d2227013403e37ef29b0e4766cc2ee21e43f2a60fc7c	["*"]	\N	2023-07-21 06:37:11	2023-07-21 06:37:11
312	App\\Models\\User	70	Personal Access Token	42f44942cb15fcfea55969dc10e99d06663a00f18afbf855664abc1c0ec81bee	["*"]	\N	2023-07-21 06:38:02	2023-07-21 06:38:02
313	App\\Models\\User	71	Personal Access Token	dc1ffb01845d6065720986f63d4ff527477d25aa2bb3595518c2c74e9508d7ef	["*"]	\N	2023-07-21 12:10:40	2023-07-21 12:10:40
314	App\\Models\\User	71	Personal Access Token	97da809d4b33b85d464a253170f0dac920590809e35ed9ab6eb0bf295e1044e0	["*"]	\N	2023-07-21 12:20:14	2023-07-21 12:20:14
315	App\\Models\\User	71	Personal Access Token	364aff1fc7c306deb91663da8440b54933cf1340688f24859b7f9f6a064474a8	["*"]	\N	2023-07-22 16:08:59	2023-07-22 16:08:59
316	App\\Models\\User	54	Personal Access Token	2080c987fe34d0e64fe45b4ecb619ec77aa05ea3c11b0e168e3728cb2e7522b4	["*"]	\N	2023-07-24 07:37:57	2023-07-24 07:37:57
317	App\\Models\\User	69	Personal Access Token	b303db9442960961eda3e1a1a248fe75d541d1e5c8d269dd4d2398ed58b13af5	["*"]	\N	2023-07-24 13:13:21	2023-07-24 13:13:21
318	App\\Models\\User	69	Personal Access Token	664058bc67359c1c17ab990dce20686d5657587e9cb010a048bf2719b11e76b6	["*"]	\N	2023-07-24 13:13:50	2023-07-24 13:13:50
319	App\\Models\\User	69	Personal Access Token	371a5812be824774fdedd666243dbc6b21da8c931ba25911c9691bf44884210b	["*"]	\N	2023-07-24 13:18:39	2023-07-24 13:18:39
320	App\\Models\\User	69	Personal Access Token	44539bb535fc8b4e02d054f916a79ce89619eb750b3dde5e6797e88eb2d17585	["*"]	\N	2023-07-24 15:44:11	2023-07-24 15:44:11
321	App\\Models\\User	72	Personal Access Token	bba700d07db9ad1fb88acf3423fb3a30025e66a21822fe4ed8fbef66d5e74088	["*"]	\N	2023-07-24 16:01:16	2023-07-24 16:01:16
322	App\\Models\\User	69	Personal Access Token	252fa50822c7445d15ce0e9c55ea164c2df2b71024ab5270df597f92198d537f	["*"]	\N	2023-07-25 07:03:00	2023-07-25 07:03:00
323	App\\Models\\User	54	Personal Access Token	dc662aeed796a304a381659a8d8632f7ad6ac183e28a05d34fed40a55e8a1f8f	["*"]	\N	2023-07-25 07:15:12	2023-07-25 07:15:12
324	App\\Models\\User	55	Personal Access Token	2580a910ebb3f09d9186b1c7289941301eb41382fcb3622ef161d29c86012f04	["*"]	\N	2023-07-25 07:15:21	2023-07-25 07:15:21
325	App\\Models\\User	54	Personal Access Token	1095c0a023fedb98d6b0b90e5a59c44dfd9b8f280dc68c374bbff3fe5ccfe1c6	["*"]	\N	2023-07-25 07:39:49	2023-07-25 07:39:49
326	App\\Models\\User	54	Personal Access Token	8b6ecbbebf0fec2e32a7a3f61e22b530e81d31953ab630e91013269477544ac6	["*"]	\N	2023-07-25 08:16:39	2023-07-25 08:16:39
327	App\\Models\\User	55	Personal Access Token	8aebdb0d10a788e39bc11aef40418f64bd3637c0bc8de640ec62f05d39b011eb	["*"]	\N	2023-07-25 08:21:56	2023-07-25 08:21:56
328	App\\Models\\User	71	Personal Access Token	e2392892ce94a9c0b07ec55bd0c0e643c9683eb5caab9ffd289ba3ed1af1a45e	["*"]	\N	2023-07-25 13:05:27	2023-07-25 13:05:27
329	App\\Models\\User	46	Personal Access Token	9ac7f69a9a3c1e25750d693b4d721cf32dfd996482af335844955c8a47c19576	["*"]	\N	2023-07-26 07:34:39	2023-07-26 07:34:39
330	App\\Models\\User	54	Personal Access Token	961ff5257be2dac578d187981b849150e540a438f676c426e060112085ea2649	["*"]	\N	2023-07-26 07:35:34	2023-07-26 07:35:34
331	App\\Models\\User	54	Personal Access Token	6f18f81e72337d13820962907040a51411faa6b11075f18b257d3d541f7d1571	["*"]	\N	2023-07-26 10:22:39	2023-07-26 10:22:39
332	App\\Models\\User	54	Personal Access Token	77cdec92508d9051aed53481ba4d5e4b3162d5edc9dea503c94d655f8aeaa5bc	["*"]	\N	2023-07-26 10:25:01	2023-07-26 10:25:01
333	App\\Models\\User	54	Personal Access Token	088b74036fe57385f2014f7ee2b80c6833698c845ee8d5ee8a3f482c9a1918c9	["*"]	\N	2023-07-26 10:26:29	2023-07-26 10:26:29
334	App\\Models\\User	55	Personal Access Token	ae3e40471835af4e0f8733577dd451d555efea3b4327d645e0cb3a96063c5e7f	["*"]	\N	2023-07-26 10:41:40	2023-07-26 10:41:40
335	App\\Models\\User	73	Personal Access Token	a0b5a142ffbc0b45bbc2180ba300b76efdf9ff55de19e486865c04eb85d61642	["*"]	\N	2023-07-26 10:41:48	2023-07-26 10:41:48
336	App\\Models\\User	74	Personal Access Token	b2f978e8d489356b3ad56aab87fa8c8b1ecdb0a9c3d59fcbbda7935b2f20f9a2	["*"]	\N	2023-07-26 10:43:34	2023-07-26 10:43:34
337	App\\Models\\User	54	Personal Access Token	34ebad378ac2066a87656b3271e67dc76e8f8665c4d1c2412df6d67b1f594768	["*"]	\N	2023-07-26 11:10:31	2023-07-26 11:10:31
338	App\\Models\\User	75	Personal Access Token	33d25917c3d03c7b6a23479cc79403d0a2e90a70d8b41a69fe5756bf84cd314c	["*"]	\N	2023-07-26 11:21:28	2023-07-26 11:21:28
339	App\\Models\\User	54	Personal Access Token	bb56113add09248ddd1d0d7a8681802f79188bf6fb9b5ee395fc3209ba0ac750	["*"]	\N	2023-07-26 12:16:07	2023-07-26 12:16:07
340	App\\Models\\User	54	Personal Access Token	c00d5d323278fa082a968b38bac6cdcd74134f919d3e3b4387f47d3ef587732a	["*"]	\N	2023-07-26 13:11:55	2023-07-26 13:11:55
341	App\\Models\\User	54	Personal Access Token	fdc366d1451bb1bf953aaffbfad3b244d9a2478db9f51ad973ff81a1083be4ad	["*"]	\N	2023-07-26 13:17:06	2023-07-26 13:17:06
342	App\\Models\\User	54	Personal Access Token	83e4395131de61b3bbba9a291d4d9449a451a6d2da31ab4921e03853486ceb33	["*"]	\N	2023-07-26 13:21:56	2023-07-26 13:21:56
343	App\\Models\\User	54	Personal Access Token	36ef97742c0b70d110cd5c052fb9df0bb65c334825a63937e85258ff3866bd3a	["*"]	\N	2023-07-26 13:36:10	2023-07-26 13:36:10
344	App\\Models\\User	54	Personal Access Token	65f1477237110699ac6a050840c491e7ad596d1f819797b7a7c7215f4135fac2	["*"]	\N	2023-07-26 13:45:05	2023-07-26 13:45:05
345	App\\Models\\User	69	Personal Access Token	0741d41cd6aa6d17bec5ead91eb9db08b72d18cf295355fbad61d3d8a887fb38	["*"]	\N	2023-07-27 04:40:49	2023-07-27 04:40:49
346	App\\Models\\User	54	Personal Access Token	5d9bf08cceb93ede515cca653c53ec44834c427f1755cc7afd4366b0fda191e8	["*"]	\N	2023-07-27 05:40:14	2023-07-27 05:40:14
347	App\\Models\\User	69	Personal Access Token	1669270f373b709b437e27b02e3357ce3f81be9a8536752be2ff6763b2e157cc	["*"]	\N	2023-07-27 07:00:02	2023-07-27 07:00:02
348	App\\Models\\User	54	Personal Access Token	2eee9768e63a9d5839352f176e54e1cbca8121bc13ceed01d8534d1ed1ad5acb	["*"]	\N	2023-07-27 09:44:58	2023-07-27 09:44:58
349	App\\Models\\User	75	Personal Access Token	9af529b68c7d7e0d0c57e50bc35c4250f6e0057daabc799fdef662460dbf1bf7	["*"]	\N	2023-07-28 20:22:29	2023-07-28 20:22:29
350	App\\Models\\User	75	Personal Access Token	c46e4a7b22f5506acd022de5164d2243702513f169abb942b1f20ca9ce8c12ed	["*"]	\N	2023-07-28 20:26:58	2023-07-28 20:26:58
351	App\\Models\\User	54	Personal Access Token	8d46a87ff6d094a4b328560b5e976772358ed3b1772940db296dbfa1d2bff63d	["*"]	\N	2023-07-29 07:45:40	2023-07-29 07:45:40
352	App\\Models\\User	54	Personal Access Token	1489e1c76d417c25819e5eeeb78d746c7a40fc47d2e8ba7c58a185d2d59bef13	["*"]	\N	2023-07-29 08:28:29	2023-07-29 08:28:29
353	App\\Models\\User	54	Personal Access Token	51ec3bbc915a70cecb232481761a983c42600ce19e90e29017c221c6d156cab6	["*"]	\N	2023-07-29 08:30:35	2023-07-29 08:30:35
354	App\\Models\\User	76	Personal Access Token	a31565773f806df82bf5e84232078bb6cb5a698d8364ecaddb246310765dc437	["*"]	\N	2023-07-29 10:51:59	2023-07-29 10:51:59
355	App\\Models\\User	54	Personal Access Token	92f03bae477d07c91e2c2e024ffcb43c63e633a3670191d28a0ed1a4ae7537a7	["*"]	\N	2023-07-29 11:02:25	2023-07-29 11:02:25
356	App\\Models\\User	76	Personal Access Token	c60635445e05df7d659842bcf15dbf7eedb48eb5c0ea22fcde033b9e721e5c6b	["*"]	\N	2023-07-29 11:42:16	2023-07-29 11:42:16
357	App\\Models\\User	76	Personal Access Token	ad170b03a4178dbc1173e02e7ccf44db880453f0a44fa5ac9df9b56430f31bd8	["*"]	\N	2023-07-29 12:48:56	2023-07-29 12:48:56
358	App\\Models\\User	76	Personal Access Token	8e44bd2bd1c1bdcc8bac4b55f36781b06b9bcd048b58a4c35a78c5ffb3920443	["*"]	\N	2023-07-30 10:40:03	2023-07-30 10:40:03
359	App\\Models\\User	77	Personal Access Token	4c0a3875824ffb2590649ea595a29e58aaeb0867a7a3424fb4081e17ab6a2d44	["*"]	\N	2023-07-31 07:23:31	2023-07-31 07:23:31
360	App\\Models\\User	77	Personal Access Token	8dfbb7311cf62abea35fb90d567d199da9a7ccba027d46588f3f475b294f2715	["*"]	\N	2023-07-31 12:08:19	2023-07-31 12:08:19
361	App\\Models\\User	69	Personal Access Token	2d5bd7d0dfc189e7c5b44b17ea654a4dc5adcef4bd75717eefdda7ebfa0a7cfe	["*"]	\N	2023-07-31 15:15:06	2023-07-31 15:15:06
362	App\\Models\\User	69	Personal Access Token	2386339ff07b250859e0084c045b608e239684ee4cd3c291c655578be33af108	["*"]	\N	2023-07-31 15:49:40	2023-07-31 15:49:40
363	App\\Models\\User	78	Personal Access Token	8edb43ae79d8b16f529e89701f0c2702c54a0ea4c30f0300db5a2cab31620954	["*"]	\N	2023-07-31 16:53:50	2023-07-31 16:53:50
364	App\\Models\\User	69	Personal Access Token	63b7dcb13d9155aaf46ac93c3cc8c66c808ad73acfac16824e67e08d547700d0	["*"]	\N	2023-07-31 17:48:29	2023-07-31 17:48:29
365	App\\Models\\User	75	Personal Access Token	1ac22a9bb9744e325df3180b887c701461709a7cc07bfe4155360a2d5071cbe8	["*"]	\N	2023-08-01 05:39:25	2023-08-01 05:39:25
366	App\\Models\\User	55	Personal Access Token	27b560218f223c61e572f85fdc12ca4545083fcaf95f6a165b09159769ee8844	["*"]	\N	2023-08-01 06:54:22	2023-08-01 06:54:22
367	App\\Models\\User	69	Personal Access Token	7b9b914bc1fb2f190017cf330479932e8b6c32eab10dfd62fbdf3670b35b6911	["*"]	\N	2023-08-01 12:42:40	2023-08-01 12:42:40
368	App\\Models\\User	79	Personal Access Token	5eaed2fe2e6a77ac5fb37e8f0cd916f133fbbea64330d883837e4aa9e25417c1	["*"]	\N	2023-08-01 15:29:09	2023-08-01 15:29:09
369	App\\Models\\User	79	Personal Access Token	56edb4dc66ef9bfe3c45946ee7aa13e0dcce3e3a11b019d26c5572ff0c74969e	["*"]	\N	2023-08-01 15:29:10	2023-08-01 15:29:10
370	App\\Models\\User	80	Personal Access Token	9f92fe7d1732886640f12bf3d3cdfce8bec6f6d63d36262ecda2fbaf7b43f4d1	["*"]	\N	2023-08-01 15:34:28	2023-08-01 15:34:28
371	App\\Models\\User	80	Personal Access Token	97e5afde354c6ee00272ad04132dca1f12b66f540d3a2ba837417f61eb74b202	["*"]	\N	2023-08-01 15:34:29	2023-08-01 15:34:29
372	App\\Models\\User	81	Personal Access Token	1e3621b8c5d8fd1c22bac4a92e008869c7cbf0859664187b0d516d6f81be4130	["*"]	\N	2023-08-01 15:40:10	2023-08-01 15:40:10
373	App\\Models\\User	81	Personal Access Token	5ced3000eb92769dcc12f57a926e6018c3d7ab07008444457390e0956ed2bf07	["*"]	\N	2023-08-01 15:40:11	2023-08-01 15:40:11
374	App\\Models\\User	69	Personal Access Token	8e7ac397327c0649fc13606b03cad5ea1ac4fa8a68863ba9c745f0088278b5aa	["*"]	\N	2023-08-01 16:06:02	2023-08-01 16:06:02
375	App\\Models\\User	69	Personal Access Token	82f2ab812dd12704fb9d9f463193e4d682a7cc92c07148d5d3018bceb505d42d	["*"]	\N	2023-08-01 16:12:19	2023-08-01 16:12:19
376	App\\Models\\User	69	Personal Access Token	cdcb45a71403449e2b77d39d7d3b88901113eff280d83215f90d7cd5f80c0b14	["*"]	\N	2023-08-01 16:12:53	2023-08-01 16:12:53
377	App\\Models\\User	77	Personal Access Token	5f62027faee66c7723e8e9673b2440beb164ffee3cf6d1fd87f9dc93636e68ae	["*"]	\N	2023-08-02 06:20:43	2023-08-02 06:20:43
378	App\\Models\\User	54	Personal Access Token	b8c3ba53d84b7e8eb36aaf26cc57bc6466a61bfc216cfaa96a6a813b8a54695a	["*"]	\N	2023-08-02 07:16:08	2023-08-02 07:16:08
379	App\\Models\\User	54	Personal Access Token	7ebc7ad852021b61e1bc6a1217587b1828e1474f87c1f14eb848c18d53fa305c	["*"]	\N	2023-08-02 08:16:36	2023-08-02 08:16:36
380	App\\Models\\User	54	Personal Access Token	410a58430bfb0752a45df41d7970a82e435d76f506ddb60eebf4455a71d460d0	["*"]	\N	2023-08-02 09:00:04	2023-08-02 09:00:04
381	App\\Models\\User	82	Personal Access Token	ac6a066082d823613b79d385239bd275057f84e6e87e62660bf4434a8021fac5	["*"]	\N	2023-08-02 12:34:06	2023-08-02 12:34:06
382	App\\Models\\User	82	Personal Access Token	c6af61877367c6686ad8c8ac8fb82570f3a5b91fb1e7bf5a988b60d2b46a245d	["*"]	\N	2023-08-02 12:34:07	2023-08-02 12:34:07
383	App\\Models\\User	82	Personal Access Token	7b66c41357c6345a1a9c5b3c7ff27ebf385c8198d9b7005b114f6ea8946d21f9	["*"]	\N	2023-08-02 12:38:20	2023-08-02 12:38:20
384	App\\Models\\User	82	Personal Access Token	1368aa7cbeb0accc3283b1091f5b2bd68ab6012308fafc11f6fc57b1a6b0f751	["*"]	\N	2023-08-02 12:47:39	2023-08-02 12:47:39
385	App\\Models\\User	82	Personal Access Token	9988766d09cb91297d83396cbe694119de4acbd1f1082e04199d99323a5f3248	["*"]	\N	2023-08-02 12:57:27	2023-08-02 12:57:27
386	App\\Models\\User	82	Personal Access Token	bc77086533a09c6ba4e3aac8eefff2d2a43c199ed5cfa625b0559e4e087d9f37	["*"]	\N	2023-08-02 13:35:24	2023-08-02 13:35:24
387	App\\Models\\User	76	Personal Access Token	8f80733514fc05b0648e58575ef61498633f883669a4c273613942a1b163328c	["*"]	\N	2023-08-02 13:38:30	2023-08-02 13:38:30
388	App\\Models\\User	76	Personal Access Token	06fd28ae29d0f86b3ebbbef03fe4eddbab03d317225bf4680f1185b0d9f618c1	["*"]	\N	2023-08-02 13:39:38	2023-08-02 13:39:38
389	App\\Models\\User	82	Personal Access Token	542f9af288098243343f6d40b8decb4b1c3f2f1832c369b747727923e9fbcae5	["*"]	\N	2023-08-03 12:34:59	2023-08-03 12:34:59
390	App\\Models\\User	54	Personal Access Token	158927b87a979e27d521a603a39e88acba3d46d01c1428858fa72689d058a6b0	["*"]	\N	2023-08-03 13:38:49	2023-08-03 13:38:49
391	App\\Models\\User	85	Personal Access Token	7cdd71b85b92d6bac8a666d9f794264f05962cf5667fd87090342d6c6043d81f	["*"]	\N	2023-08-03 13:53:05	2023-08-03 13:53:05
392	App\\Models\\User	85	Personal Access Token	4503a723796850c0160a2586a90feba14d48b85a2c16d7883757418bd8f41964	["*"]	\N	2023-08-03 13:53:06	2023-08-03 13:53:06
393	App\\Models\\User	69	Personal Access Token	79bac15928b06942931f7ff03b33b66c4c2534cf278debd900486faa104dff97	["*"]	\N	2023-08-03 15:11:00	2023-08-03 15:11:00
394	App\\Models\\User	69	Personal Access Token	56bb2f842becbe33f07534b2ca93461a6f0bb82ab1c09c6f47c15d7e20d73f33	["*"]	\N	2023-08-03 19:56:01	2023-08-03 19:56:01
395	App\\Models\\User	69	Personal Access Token	0d4cdb0ad1fe01fee72e3736c7c89ac0542b1233d8aedbce4b7f0b742cd551a8	["*"]	\N	2023-08-03 20:30:35	2023-08-03 20:30:35
396	App\\Models\\User	69	Personal Access Token	09de434b962bb45b9da3d0621f1cb6d948a0da59a11b256dac39ddd56f6af221	["*"]	\N	2023-08-03 20:33:38	2023-08-03 20:33:38
397	App\\Models\\User	54	Personal Access Token	667e813812a3462db45efe301286eac553bd36b79fdf539a2389e1ff36272719	["*"]	\N	2023-08-04 05:46:48	2023-08-04 05:46:48
398	App\\Models\\User	82	Personal Access Token	70aa9ae334362616e0459c5372fae1d306ca138e444bf9b3edd7e045ad514d5b	["*"]	\N	2023-08-04 07:14:42	2023-08-04 07:14:42
399	App\\Models\\User	82	Personal Access Token	638150be497101bf8a82f0622184e2bc6838a6c46da739e3a87c9db4cbd536fe	["*"]	\N	2023-08-04 07:34:02	2023-08-04 07:34:02
400	App\\Models\\User	82	Personal Access Token	6b395b48482d6d43753ec651b5efe69f94ae34d89a4ed0ec74e79418d05ed16b	["*"]	\N	2023-08-04 08:10:33	2023-08-04 08:10:33
401	App\\Models\\User	55	Personal Access Token	5d476903764d0f4968b6095fed1ee0591f693d617803b95d2ca2031a8aceb0bd	["*"]	\N	2023-08-04 08:34:03	2023-08-04 08:34:03
402	App\\Models\\User	74	Personal Access Token	e3d8f88e34c176ee7140d820378efa47086ec7a975188e0150dcb36de3f35df6	["*"]	\N	2023-08-04 08:34:07	2023-08-04 08:34:07
403	App\\Models\\User	55	Personal Access Token	1ebd45e1365e0b42979f2c02cf728bd098b520df2c26793aa2e8d792fc4f943e	["*"]	\N	2023-08-04 08:35:32	2023-08-04 08:35:32
404	App\\Models\\User	55	Personal Access Token	1df5b2de792d7777d5d7d5604fa6eeedbca5362f316fcac746471f234dd3ad1d	["*"]	\N	2023-08-04 08:39:24	2023-08-04 08:39:24
405	App\\Models\\User	55	Personal Access Token	5597b5df555a2511c164fd40f54c444a7d91a19001d7ad2287929af771b5ad77	["*"]	\N	2023-08-04 08:42:16	2023-08-04 08:42:16
406	App\\Models\\User	87	Personal Access Token	94a6e458d18f63bd93936c829f41d977adbfe8ee11052bd83e8e0ff8c1efc9cc	["*"]	\N	2023-08-04 08:46:40	2023-08-04 08:46:40
407	App\\Models\\User	87	Personal Access Token	0b2691e079ff88da33b362162a6652cedeff55f8acd2dfa602c0ec25a006ce17	["*"]	\N	2023-08-04 08:46:40	2023-08-04 08:46:40
408	App\\Models\\User	55	Personal Access Token	5c97943bf6ddbf34a03faa25b30e3277476e2cb1ce7af226dabf76ce2891e764	["*"]	\N	2023-08-04 08:50:58	2023-08-04 08:50:58
409	App\\Models\\User	76	Personal Access Token	19a64dd5ef692ae54e90f213a9dedfbbcfef55e7d97672dba56dc3adb0d4e654	["*"]	\N	2023-08-04 08:58:33	2023-08-04 08:58:33
410	App\\Models\\User	88	Personal Access Token	3e9c3fa784aaebe8098b25be1628b86aad0f2e26cf8eeb1f1a93abcd0e9669db	["*"]	\N	2023-08-04 09:09:58	2023-08-04 09:09:58
411	App\\Models\\User	88	Personal Access Token	0c8bce1efec96e0719db370d9d47f9556c8a30409854b29506f14c800bb10478	["*"]	\N	2023-08-04 09:09:58	2023-08-04 09:09:58
412	App\\Models\\User	55	Personal Access Token	89ced84b4d84fe68b9fd6f6a9d2ee7aac1d47702bb65df62e34fa873b20c0f93	["*"]	\N	2023-08-04 10:04:07	2023-08-04 10:04:07
413	App\\Models\\User	55	Personal Access Token	a62ab40824adb0fe6471ff0a5499af9912758347babef9bfa9d1d3651a4c64d4	["*"]	\N	2023-08-04 10:04:25	2023-08-04 10:04:25
414	App\\Models\\User	55	Personal Access Token	17f34408dc477bd992bbdf3f400c66c50563a94a3a5381a149d3729614d7fc7c	["*"]	\N	2023-08-04 10:11:32	2023-08-04 10:11:32
415	App\\Models\\User	55	Personal Access Token	ad05c3848303e21cf2d242572861b47f45827506e36bc5bc17bb8c919c99e60d	["*"]	\N	2023-08-04 10:25:07	2023-08-04 10:25:07
416	App\\Models\\User	55	Personal Access Token	c3ab1ffd68843be9646ab87e6eca40d0b4ebf77686b1bf51244c8bbdd710ccaf	["*"]	\N	2023-08-04 10:27:00	2023-08-04 10:27:00
417	App\\Models\\User	54	Personal Access Token	cfac2c04f709d84236ea122c5a632dc44e5768f22dbfd31355bd7c527b230e97	["*"]	\N	2023-08-04 10:32:48	2023-08-04 10:32:48
418	App\\Models\\User	76	Personal Access Token	8715ee41d8b11c7734813a1629770ccdb877ed1151c6641d54e99a45e505742c	["*"]	\N	2023-08-04 11:23:21	2023-08-04 11:23:21
419	App\\Models\\User	54	Personal Access Token	8b57c2613430a1571f8c2e88840ec99ec19873f8f6dc6a05cf9c920eb8dc20e6	["*"]	\N	2023-08-04 12:00:15	2023-08-04 12:00:15
420	App\\Models\\User	54	Personal Access Token	20c1a9c940e51aa77f8dd82ba8d86cada673de3541362d818a49c7ea23542496	["*"]	\N	2023-08-04 13:15:50	2023-08-04 13:15:50
421	App\\Models\\User	54	Personal Access Token	49314c4444a04262d29453aa65a2891494d63af52b98781d67e3eb9ce5630aae	["*"]	\N	2023-08-04 14:05:16	2023-08-04 14:05:16
422	App\\Models\\User	54	Personal Access Token	78a577d658e8dd6a56b636d9b3622ad8a0c22accbc3285f8267cbf5bf5a551e0	["*"]	\N	2023-08-04 14:26:19	2023-08-04 14:26:19
423	App\\Models\\User	54	Personal Access Token	8a5d729da8568ffc10ff242fbf0fb1008ba1335fc6573995e4d7a89b832e9ee9	["*"]	\N	2023-08-04 14:32:17	2023-08-04 14:32:17
424	App\\Models\\User	54	Personal Access Token	a3075c80ca50410dbe280343c1dffe484bdf70632791b5a3e69b2901812fb014	["*"]	\N	2023-08-04 14:38:30	2023-08-04 14:38:30
425	App\\Models\\User	54	Personal Access Token	d91668475c5b362e72e943ff81581b8dd3b0571a7263cf68109eed70e8bd8899	["*"]	\N	2023-08-04 14:42:27	2023-08-04 14:42:27
426	App\\Models\\User	54	Personal Access Token	1d747fd756f88dff53a527bdd6db6fafca351377aac9ef81a1a84e3b6e4c55f6	["*"]	\N	2023-08-04 14:56:10	2023-08-04 14:56:10
427	App\\Models\\User	54	Personal Access Token	320fb98ee7c0c3ab7738b41d0c08ba3860f20c41b0305b01a85d8e46a0712645	["*"]	\N	2023-08-04 14:57:19	2023-08-04 14:57:19
428	App\\Models\\User	89	Personal Access Token	51ce5796a760adff1574fcf9d5faa2fe4a94cb921cf91bfa84f8fd3d3475ac83	["*"]	\N	2023-08-04 16:12:06	2023-08-04 16:12:06
429	App\\Models\\User	89	Personal Access Token	112a3697bb2bb7f806abed3cd9b6126b5761b039cd095c2984cb02b7b4374b06	["*"]	\N	2023-08-04 16:12:46	2023-08-04 16:12:46
430	App\\Models\\User	89	Personal Access Token	c393d0d803258ba3bba276a4a1ebd97bc2fa43dd71e7413d69bdebce3c58417d	["*"]	\N	2023-08-04 16:14:49	2023-08-04 16:14:49
431	App\\Models\\User	89	Personal Access Token	fdedf69f89b6f920b742155f64ca4c05d2e16f11d5f5a6e2855157907d00dc92	["*"]	\N	2023-08-04 16:18:45	2023-08-04 16:18:45
432	App\\Models\\User	89	Personal Access Token	00d8d57e9789d495d11741ceea682fc3f2e2908b4d3c92030620489f4b686710	["*"]	\N	2023-08-04 16:39:31	2023-08-04 16:39:31
433	App\\Models\\User	89	Personal Access Token	ca3152cce45cc2fb46f537e300ecffdc6feb573d9f5056e43034aadeea8de2ad	["*"]	\N	2023-08-04 16:39:45	2023-08-04 16:39:45
434	App\\Models\\User	89	Personal Access Token	b2f3dc8a64cbe31d0c035186e6da02b8c8254dd09b10b608369c5f276ee6c4e2	["*"]	\N	2023-08-04 16:46:06	2023-08-04 16:46:06
435	App\\Models\\User	89	Personal Access Token	17bbd61d3cfbb536a02bf39f044ef33769a1594599e83414d24ef178defa7724	["*"]	\N	2023-08-04 16:50:54	2023-08-04 16:50:54
436	App\\Models\\User	89	Personal Access Token	5e671a9cd8a76db0810ba73fa96e8dff18834cd85a87f835841dc2520b8521a4	["*"]	\N	2023-08-04 17:11:45	2023-08-04 17:11:45
437	App\\Models\\User	69	Personal Access Token	9bcaf5e0e193ca8e74092c7e4baa25b4140a81e80e77cc697cede5f6f15fa7d0	["*"]	\N	2023-08-04 18:38:14	2023-08-04 18:38:14
438	App\\Models\\User	90	Personal Access Token	7805457f3b1a9b7149738558788b989bc400a5999dfd81729b8ccb3908b4d0fd	["*"]	\N	2023-08-05 04:58:21	2023-08-05 04:58:21
439	App\\Models\\User	54	Personal Access Token	44c0052ad6cbb2f497191e954b84b4707803525be34e7cce39ee0bf8c2a543ea	["*"]	\N	2023-08-05 06:53:49	2023-08-05 06:53:49
440	App\\Models\\User	54	Personal Access Token	5541eab11ff15ba53f0bb376ec0bd0021e926637258ecb3559bb8f4f9ec2b7da	["*"]	\N	2023-08-05 07:43:10	2023-08-05 07:43:10
441	App\\Models\\User	54	Personal Access Token	206d84811f1d22329e9ca857469e7e487db6ef3a7373bd7acbe84800c78d0373	["*"]	\N	2023-08-05 07:54:57	2023-08-05 07:54:57
442	App\\Models\\User	54	Personal Access Token	301a513bafbe41ca07694ea70c999ede2fad9001e78381cc7fc4a2e108bdb1be	["*"]	\N	2023-08-05 08:03:43	2023-08-05 08:03:43
443	App\\Models\\User	89	Personal Access Token	58fe5759a04b163150b50c2a07515d448e0c2f9ab17e189aacfc04896307023b	["*"]	\N	2023-08-05 09:34:00	2023-08-05 09:34:00
444	App\\Models\\User	69	Personal Access Token	9f109627f5d9c9cd698225bc86ac7776c69a9470c6c30e2173e148cbbed7ae15	["*"]	\N	2023-08-05 10:06:32	2023-08-05 10:06:32
445	App\\Models\\User	54	Personal Access Token	35ad4cbd4c4369cc1c1ccf2a8a0ae3fe38fdb3422debb9dc1ea3193c06a90e59	["*"]	\N	2023-08-05 10:28:53	2023-08-05 10:28:53
446	App\\Models\\User	54	Personal Access Token	0aac49e6778d7e319cf336293f139fc8316a057d473c3154a94c2b1f25f51e98	["*"]	\N	2023-08-05 10:34:00	2023-08-05 10:34:00
447	App\\Models\\User	54	Personal Access Token	7fae6c05f9f09a33b394c370e3e8db92edf88697ed7a2a0eafe1f05a27669e1b	["*"]	\N	2023-08-05 10:46:37	2023-08-05 10:46:37
448	App\\Models\\User	77	Personal Access Token	a0e483b26a809273801123a2b90ad8a19cf2a743ef8e2d3f43b86f0afbd538d9	["*"]	\N	2023-08-05 10:56:19	2023-08-05 10:56:19
449	App\\Models\\User	91	Personal Access Token	d8e28da46db2065eee04b22804f2df8fe9e91dca2762c6c4ca4d2ef836ddd6e8	["*"]	\N	2023-08-05 10:56:59	2023-08-05 10:56:59
450	App\\Models\\User	91	Personal Access Token	9fe3f5edc933d1e521d010fb22d7fc70194f97ab23025c5d5ad225862d2c3df2	["*"]	\N	2023-08-05 10:57:00	2023-08-05 10:57:00
451	App\\Models\\User	54	Personal Access Token	36520e2cd9fa81c98d7b3f847794bad73521852be6a7b79022e70ba28dfbd07a	["*"]	\N	2023-08-05 10:58:04	2023-08-05 10:58:04
452	App\\Models\\User	50	Personal Access Token	9aa0bf63d11f01e16557e54a200382374e4cd2e307f076c01e55d4936f8a73b6	["*"]	\N	2023-08-05 12:13:08	2023-08-05 12:13:08
453	App\\Models\\User	77	Personal Access Token	1af49741355d94258decefdebbc34326fec5bbbe90ea8c643a787152f6a60389	["*"]	\N	2023-08-05 12:16:34	2023-08-05 12:16:34
454	App\\Models\\User	91	Personal Access Token	5d34b39bb1e7c109df6cf65e35c2c130ee82486563ea84b3d585443dfc9c8be6	["*"]	\N	2023-08-05 12:17:01	2023-08-05 12:17:01
455	App\\Models\\User	91	Personal Access Token	0c8cc10fcca54eb66be85d1a7a0a9200ba0cd46bd92499ed5d41fa88a24bbfa1	["*"]	\N	2023-08-05 12:25:55	2023-08-05 12:25:55
456	App\\Models\\User	91	Personal Access Token	04991b00b1f829e39c823fcdb753f40bc3b466187703c64217fdac9f4a68455c	["*"]	\N	2023-08-05 12:28:53	2023-08-05 12:28:53
457	App\\Models\\User	54	Personal Access Token	7b41a6f52be0d32eaedc43d343775490f7cfc12dd720e064728980695fcd2400	["*"]	\N	2023-08-05 12:32:17	2023-08-05 12:32:17
458	App\\Models\\User	91	Personal Access Token	eb34ce1095aa9bce9a9f8197509bdc8b09f2119b076c2b13697069b6bc597116	["*"]	\N	2023-08-05 12:36:11	2023-08-05 12:36:11
459	App\\Models\\User	54	Personal Access Token	e19bfe4cf7cd0489f320bb961b778c5fd3895262d241ef16c73e68c1e97d1c2c	["*"]	\N	2023-08-05 12:36:20	2023-08-05 12:36:20
460	App\\Models\\User	54	Personal Access Token	51b8f8aee55a67ab4a96808c4048c7e6b780a6a0c4c410b069e4dded44d97b50	["*"]	\N	2023-08-05 12:52:31	2023-08-05 12:52:31
461	App\\Models\\User	54	Personal Access Token	d017a04d0028952ff7b3c6c6b8ed89061cc20d98c3154863200d07e697407574	["*"]	\N	2023-08-05 12:52:42	2023-08-05 12:52:42
462	App\\Models\\User	54	Personal Access Token	62d384f7e8a33867eb5b96052cc53c7a7647fa64c225a3e6f82be28d61aecfb8	["*"]	\N	2023-08-05 12:53:30	2023-08-05 12:53:30
463	App\\Models\\User	92	Personal Access Token	be14f42d86b8532304a9fd91fd9b2c2c60853b8c2bd57fe23ae4053026f53037	["*"]	\N	2023-08-05 13:29:38	2023-08-05 13:29:38
464	App\\Models\\User	69	Personal Access Token	f2eb28891695baa519d11f909671b6452f398eb607e0c64047fcbd6fc1e638c0	["*"]	\N	2023-08-05 14:59:29	2023-08-05 14:59:29
465	App\\Models\\User	69	Personal Access Token	a0bd58555dbac7a3d049e9d38f06141ec385733512aacb479366ab6e0293528b	["*"]	\N	2023-08-05 14:59:46	2023-08-05 14:59:46
466	App\\Models\\User	69	Personal Access Token	bdf5457848de2c555cfdfdc24f9825a79aeec33ff4ee01d998bac06c1ab2d344	["*"]	\N	2023-08-05 15:00:08	2023-08-05 15:00:08
467	App\\Models\\User	89	Personal Access Token	5e6fb97b9195e9403e1bc98045e2450feff49447990fc0db14caea51d19f6845	["*"]	\N	2023-08-05 15:21:52	2023-08-05 15:21:52
468	App\\Models\\User	54	Personal Access Token	c0c53f381310e38ed73413c8902615d1185ff341be9b5eaab9fc7299aa6d27a3	["*"]	\N	2023-08-05 15:32:40	2023-08-05 15:32:40
469	App\\Models\\User	93	Personal Access Token	594a2eb234f258e71850453a62d664a19b5f805384c0969ae0c17b8c82039d0c	["*"]	\N	2023-08-05 15:34:30	2023-08-05 15:34:30
470	App\\Models\\User	69	Personal Access Token	27af3e27a63915ecea269926799298841a9116abc462950525cc6ab0c572f606	["*"]	\N	2023-08-07 04:16:58	2023-08-07 04:16:58
471	App\\Models\\User	92	Personal Access Token	6efd84e8a448546e23cc45a9353677c3e34210231b56aa7fe83643b3698dfbcd	["*"]	\N	2023-08-07 05:38:21	2023-08-07 05:38:21
472	App\\Models\\User	54	Personal Access Token	af49ac8860236feb21fa937b88ba12944f91410b80267fef38535fe05e7dc0c0	["*"]	\N	2023-08-07 06:25:43	2023-08-07 06:25:43
473	App\\Models\\User	54	Personal Access Token	87a7168d89469c9d5c937aad810b5eafd204f94da04eb330aa25a1ec54c9d40f	["*"]	\N	2023-08-07 06:33:21	2023-08-07 06:33:21
474	App\\Models\\User	54	Personal Access Token	9cebad5c37eb115452bc224132088849d02aaa270e50d6dee640b4756773df49	["*"]	\N	2023-08-07 06:58:45	2023-08-07 06:58:45
475	App\\Models\\User	54	Personal Access Token	8810ccdd8631c63188264d54568015bff9669dde75e0e59af3d135ec961b32c3	["*"]	\N	2023-08-07 07:10:49	2023-08-07 07:10:49
476	App\\Models\\User	54	Personal Access Token	7e254149dba8352f90e0e264dee675155829b72d7e45a95a9692b255f8e01338	["*"]	\N	2023-08-07 07:12:04	2023-08-07 07:12:04
477	App\\Models\\User	92	Personal Access Token	f94918fe061d46a55ef6d84bddab6f676291dd7717bece023019c64adbcc0687	["*"]	\N	2023-08-07 07:42:51	2023-08-07 07:42:51
478	App\\Models\\User	54	Personal Access Token	4162773af5fa33a9ec8630b60e1da9cdeecdebe516fe1677df695c0110e9d284	["*"]	\N	2023-08-07 15:10:32	2023-08-07 15:10:32
479	App\\Models\\User	54	Personal Access Token	dd37c286aa118004a7908000e3ef2c52ce8c094d3d9636cef9bb747a9a4e4ec5	["*"]	\N	2023-08-07 15:36:45	2023-08-07 15:36:45
480	App\\Models\\User	54	Personal Access Token	04d2cc972e8dc48515d9358b3691ca42ccde82a2622317ffce2d116992505c1b	["*"]	\N	2023-08-07 18:02:34	2023-08-07 18:02:34
481	App\\Models\\User	54	Personal Access Token	fc94c8921653392d79273e37edc35168b4440aa6339679a8fdcd4a6f8e8ffff8	["*"]	\N	2023-08-07 18:51:58	2023-08-07 18:51:58
482	App\\Models\\User	54	Personal Access Token	bda285975f140db5d61d7bddff6794212cace095da728fdf87d75b0d01eddc82	["*"]	\N	2023-08-07 19:05:38	2023-08-07 19:05:38
483	App\\Models\\User	54	Personal Access Token	986f72df05038c8edae0b8df90006d76585fb39db441c6a435c3d8cb0b0385b7	["*"]	\N	2023-08-07 19:30:38	2023-08-07 19:30:38
484	App\\Models\\User	54	Personal Access Token	c6e4bb4f7fe15f7e7d057e713e6de633d497419ee998f59e33d333facff31ea3	["*"]	\N	2023-08-07 21:37:31	2023-08-07 21:37:31
485	App\\Models\\User	54	Personal Access Token	612fd315768a587d680f147bfa4c764d9e0216d209b59210aa26178141accc43	["*"]	\N	2023-08-07 22:56:07	2023-08-07 22:56:07
486	App\\Models\\User	69	Personal Access Token	5d455f766f0b9987c702331487db5dd25746d01a95fa63e10fd2ba8fc02f415c	["*"]	\N	2023-08-08 04:26:08	2023-08-08 04:26:08
487	App\\Models\\User	94	Personal Access Token	99ec74a7ecc526deeb5bb1c73ca27c0a0bc90690bfd98e3264df3bdad22743db	["*"]	\N	2023-08-08 04:31:51	2023-08-08 04:31:51
488	App\\Models\\User	94	Personal Access Token	f09c308f8803c9810efa016635818225932ecacae7d46a0efdfe76044509f33c	["*"]	\N	2023-08-08 04:31:52	2023-08-08 04:31:52
\.


--
-- Data for Name: photos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.photos (id, vendor_id, image, active, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: playtime_staffs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.playtime_staffs (id, name, sunday, sun_from, sun_to, monday, mon_from, mon_to, tuesday, tues_from, tues_to, wednesday, wed_from, wed_to, thursday, thurs_from, thurs_to, friday, fri_from, fri_to, saturday, sat_from, sat_to, image, vendor, active, deleted, created_at, updated_at) FROM stdin;
1	Abin	1	00:00	12:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	\N	3	1	0	2023-05-16 06:20:31	2023-05-16 06:20:31
\.


--
-- Data for Name: post_comments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.post_comments (id, user_id, post_id, parent_id, comment, created_at, updated_at, comment_node_id, bad_words, is_bad_word_exist, active) FROM stdin;
\.


--
-- Data for Name: post_files; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.post_files (id, post_id, height, width, extension, is_default, url, created_at, updated_at, duration, thumb_image, have_hls_url, hls_url, hls_cdn_url) FROM stdin;
\.


--
-- Data for Name: post_likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.post_likes (id, post_id, user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: post_reports; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.post_reports (id, user_id, post_id, reason, problem_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: post_saves; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.post_saves (id, post_id, user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: post_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.post_users (id, post_id, user_id) FROM stdin;
\.


--
-- Data for Name: post_view_insights; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.post_view_insights (id, post_id, viewed_user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: posts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.posts (id, user_id, caption, file_type, file, location_name, lattitude, longitude, post_firebase_node_id, created_at, updated_at, active, visibility, extra_file_names, is_bad_word_exist, bad_words, dissable_comment, thumb_image) FROM stdin;
\.


--
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product (id, product_type, product_desc_full, product_desc_short, product_sale_from, product_sale_to, product_featured_image, product_tag, product_created_by, product_updated_by, product_status, product_deleted, product_name, product_variation_type, product_taxable, product_vender_id, product_image, product_unique_iden, product_brand_id, product_name_arabic, product_desc_full_arabic, product_desc_short_arabic, cash_points, offer_enabled, deal_enabled, is_today_offer, today_offer_date, thanku_perc, custom_status, meta_title, meta_keyword, meta_description, product_vendor_status, product_gender, is_kandora, collection_id, hot_offer_enabled, trending_enabled, offers_list, zero_quantity_orders, product_code, product_tags, sort_order, offer_for_short, hot_offer_sort_order, new_trending_sort_order, author_id, deleted, default_category_id, default_attribute_id, created_at, updated_at, store_id, moda_main_category, moda_sub_category, brand, ret_applicable, ret_policy_days, ret_policy, account_id, activity_id, is_featured) FROM stdin;
2	1	\N	\N	\N	\N	\N	\N	3	0	1	0	Test 2	1	1	3	\N	780483057	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	1	0	2	2023-05-15 03:00:24	\N	0	0	0	1	1	0		0	0	0
1	1	\N	\N	\N	\N	\N	\N	3	0	1	0	Test	1	1	3	\N	798112369	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	1	0	1	2023-05-15 02:29:59	\N	0	0	0	1	1	0		0	0	0
4	1	\N	\N	\N	\N	\N	\N	3	0	1	0	First Bark Chic Wrap Mango & Chicken Wraps Flavour - 70 gm	1	1	3	\N	334345071	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	0	0	4	2023-05-16 05:46:14	\N	0	0	0	1	1	0		0	0	0
5	1	\N	\N	\N	\N	\N	\N	3	0	1	0	Bark Out Loud by Vivaldis Veggie Bacon Vegan Spanish Dog Treats -100 gm	1	1	3	\N	332158135	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	0	0	5	2023-05-16 06:17:47	\N	0	0	0	5	1	0		0	0	0
3	1	\N	\N	\N	\N	\N	\N	3	0	1	0	Drools Chicken & Egg Dog Biscuits - 400 gm	1	1	3	\N	111949530	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	0	0	3	2023-05-16 05:38:16	\N	0	0	0	1	1	0		0	0	0
6	1	\N	\N	\N	\N	\N	\N	3	0	1	0	Drools Puppy Ultium Performance 20kg	1	1	3	\N	334370602	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	0	0	6	2023-05-16 06:46:03	\N	0	0	0	6	1	0		0	0	0
7	1	\N	\N	\N	\N	\N	\N	3	0	1	0	Drools Focus All Breed Adult Dry Dog Food	1	1	3	\N	348146644	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	0	0	7	2023-05-16 06:48:57	\N	0	0	0	6	1	0		0	0	0
8	1	\N	\N	\N	\N	\N	\N	3	0	1	0	Pedigree Vegetarian Puppy & Adult Dry Food-3 Kg	1	1	3	\N	878158613	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	0	0	8	2023-05-16 06:53:02	\N	0	0	0	1	1	0		0	0	0
10	1	\N	\N	\N	\N	\N	\N	3	0	1	0	Me-O Salmon Adult Dry Cat Food - 1 kg	1	1	3	\N	276074821	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	0	0	10	2023-05-16 06:58:43	\N	0	0	0	7	1	0		0	0	0
9	1	\N	\N	\N	\N	\N	\N	3	0	1	0	Drools Cat Ocean Fish 3 kg + 1.2 kg	1	1	3	\N	682056372	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	1	0	9	2023-05-16 06:55:56	\N	0	0	0	6	1	0		0	0	0
13	1	\N	\N	\N	\N	\N	\N	3	3	1	0	Drools	1	1	3	\N	56894262	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	0	0	13	2023-05-31 13:19:55	2023-06-19 04:41:58	0	0	0	6	1	0		0	0	1
12	2	\N	\N	\N	\N	\N	\N	3	3	1	0	Felix Wet Cat Food - 350 gm	1	1	3	\N	667442612	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	0	0	12	2023-05-16 10:50:21	2023-08-04 13:55:38	0	0	0	4	1	0		0	0	1
15	2	\N	\N	\N	\N	\N	\N	3	0	1	0	twst	1	1	3	\N	733148873	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	1	0	0	2023-08-05 08:33:35	\N	0	0	0	5	1	0		0	0	0
14	2	\N	\N	\N	\N	\N	\N	3	0	0	0	Variable product	1	1	3	\N	904040117	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	0	0	0	2023-08-05 08:18:44	\N	0	0	0	5	1	0		0	0	0
11	1	\N	\N	\N	\N	\N	\N	3	0	1	0	Cat Food	1	1	3	\N	975424510	0	\N	\N	\N	0	0	0	0	\N	\N	\N	\N	\N	\N	0	\N	0	0	0	0	0	0	\N	\N	0	0	0	0	0	1	0	11	2023-05-16 10:35:56	\N	0	0	0	2	1	0		0	0	0
\.


--
-- Data for Name: product_attribute; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_attribute (attribute_id, attribute_name, attribute_status, attribute_created_date, attribute_name_arabic, attribute_type, is_deleted) FROM stdin;
1	Size	1	\N		1	0
2	Age	1	\N		1	0
\.


--
-- Data for Name: product_attribute_values; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_attribute_values (attribute_values_id, attribute_id, attribute_values, attribute_values_arabic, attribute_value_in, attribute_value_color, attribute_value_label, attribute_value_label_arabic, attribute_value_image, is_deleted, attribute_value_sort_order, attribute_color) FROM stdin;
1	1	Large		1	\N	\N	\N	\N	0	0	#ffffff
2	2	1-12 months		1	\N	\N	\N	\N	0	0	#ffffff
3	2	1 year		1	\N	\N	\N	\N	0	0	#ffffff
4	2	2 years		1	\N	\N	\N	\N	0	0	#ffffff
5	2	3 years		1	\N	\N	\N	\N	0	0	#ffffff
6	2	2+		1	\N	\N	\N	\N	0	0	#ffffff
7	1	Small		1	\N	\N	\N	\N	0	0	#ffffff
\.


--
-- Data for Name: product_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_category (product_category_id, product_id, category_id) FROM stdin;
1	1	2
2	2	1
3	3	4
4	4	4
5	5	4
6	6	3
7	7	3
8	8	3
9	9	1
10	10	1
11	11	1
22	13	4
23	12	1
24	14	1
25	15	1
\.


--
-- Data for Name: product_docs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_docs (id, product_id, title, doc_path) FROM stdin;
\.


--
-- Data for Name: product_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_images (id, product_id, image_name, product_attribute_id) FROM stdin;
\.


--
-- Data for Name: product_likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_likes (id, product_id, user_id, created_at, updated_at, product_attribute_id) FROM stdin;
1	8	2	2023-05-27 12:46:18	2023-05-27 12:46:18	5
2	8	46	2023-06-06 07:51:00	2023-06-06 07:51:00	5
18	13	2	2023-06-06 13:53:35	2023-06-06 13:53:35	13
20	4	59	2023-06-13 03:59:09	2023-06-13 03:59:09	4
21	3	59	2023-06-13 06:04:11	2023-06-13 06:04:11	3
22	6	59	2023-06-17 04:57:27	2023-06-17 04:57:27	6
23	13	66	2023-07-18 07:38:36	2023-07-18 07:38:36	13
25	3	66	2023-07-18 07:38:44	2023-07-18 07:38:44	3
26	10	71	2023-07-21 14:04:46	2023-07-21 14:04:46	10
28	13	75	2023-07-28 20:22:45	2023-07-28 20:22:45	13
48	12	81	2023-08-03 16:22:38	2023-08-03 16:22:38	12
49	4	81	2023-08-03 16:22:48	2023-08-03 16:22:48	4
50	8	81	2023-08-03 18:55:01	2023-08-03 18:55:01	8
54	12	54	2023-08-07 06:59:08	2023-08-07 06:59:08	12
55	8	54	2023-08-07 06:59:11	2023-08-07 06:59:11	8
\.


--
-- Data for Name: product_selected_attribute_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_selected_attribute_list (product_attribute_id, product_id, manage_stock, stock_quantity, allow_back_order, stock_status, sold_individually, weight, length, height, width, shipping_class, sale_price, regular_price, taxable, image, shipping_note, title, rating, rated_users, image_temp, barcode, image_action, pr_code, product_desc, product_full_descr, size_chart) FROM stdin;
1	1	0	12	0	0	0	\N	\N	\N	\N	0	10	11	0		\N	\N	\N	0	\N	\N	\N	12	\N	\N	\N
2	2	0	11	0	0	0	11	0	0	0	0	11	11	0		\N	\N	\N	0	\N	\N	\N	11	\N	\N	\N
3	3	0	100	0	0	0	0.4	0	0	0	0	160	200	0	646316c885ab2_1684215496.png,646316c88688f_1684215496.png	\N	\N	\N	0	\N	\N	\N	5	\N	Drools Biscuits is a delicious and crunchy dog treat which is highly palatable and digestible. The forti?ed vitamins and minerals makes your dog active and healthy. These biscuits reduces tartar build up, and strengthens teeth and gums.	\N
4	4	0	50	0	0	0	0.07	0	0	0	0	179	199	0	646318a614bdc_1684215974.jpg	\N	\N	\N	0	\N	\N	\N	50	\N	\N	\N
5	5	0	1000	0	0	0	0.1	0	0	0	0	120	300	0	6463200b85cbb_1684217867.jpg,6463200b869bf_1684217867.jpg,6463200b86cc2_1684217867.jpg	\N	\N	\N	0	\N	\N	\N	5	\N	Crude Protein Min 13.20%, Fat Content Min 2.00%, Crude Fibre Max 4%, Moisture Max 21.60%	\N
6	6	0	100	0	0	0	20	0	0	0	0	450	650	0	646326ab3f9c8_1684219563.jpg,646326ab406f0_1684219563.jpg	\N	\N	\N	0	\N	\N	\N	15	\N	Drools Ultium Performance dog food contains high-quality Real chicken, a blend of vitamins and minerals which ensure that your pet can get all the essential health benefits which promotes superior growth and muscle development for better agility and improved performance of your pet. At Drools, we realize your intense passion for pets and the importance of a healthy and nutritious diet for them. So, our team of nutritionists and veterinarians have created superior quality food, specific to the growing needs of pets. Not just that, extensive research has also ensured a consistent taste, better digestibility, and absorption across the products of Drools. These products are nutritionally balanced and undergo rigorous quality checks to ensure that the best quality food reaches your pet’s bowl.	\N
7	7	0	60	0	0	0	1.2	0	0	0	0	650	890	0	646327592c959_1684219737.jpg,646327592d6f9_1684219737.jpg	\N	\N	\N	0	\N	\N	\N	2	\N	\N	\N
8	8	0	100	0	0	0	3	0	0	0	0	280	350	0	6463284e9f8e8_1684219982.jpg,6463284ea06ad_1684219982.jpg	\N	\N	\N	0	\N	\N	\N	1	\N	\N	\N
9	9	0	100	0	0	0	4.2	0	0	0	0	300	380	0	646328fc41445_1684220156.jpg	\N	\N	\N	0	\N	\N	\N	10	\N	\N	\N
10	10	0	100	0	0	0	1	0	0	0	0	145	190	0	646329a339629_1684220323.jpg	\N	\N	\N	0	\N	\N	\N	1	\N	\N	\N
11	11	0	\N	0	0	0	\N	0	0	0	0	\N	\N	0		\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N
13	13	0	25	0	0	0	12	0	0	0	0	10	12	0	648fdc8b78761_1687149707.png	\N	\N	\N	0	\N	\N	\N	25	\N	Dog biscuit	
12	12	0	150	0	0	0	3	0	0	0	0	30	40	0	64880f0f99ff6_1686638351.jpg,	\N	\N	\N	0	\N		\N	100		test	
14	12	0	26	0	0	0	1.5	0	0	0	0	5	10	0	64880f0f9ac72_1686638351.png,	\N	\N	\N	0	\N		\N	6628			
15	14	0	50	0	0	0	0	0	0	0	0	50	51	0		\N	\N	\N	0	\N		\N	1111			\N
16	14	0	60	0	0	0	0	0	0	0	0	60	61	0		\N	\N	\N	0	\N		\N	1133			\N
17	15	0	43	0	0	0	43	0	0	0	0	43	67	0		\N	\N	\N	0	\N		\N	43		tets	\N
18	15	0	32	0	0	0	423	0	0	0	0	32	67	0		\N	\N	\N	0	\N		\N	32		424342	\N
\.


--
-- Data for Name: product_selected_attributes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_selected_attributes (product_selected_attributes_id, attribute_id, attribute_values_id, product_id) FROM stdin;
1	1	1	12
2	1	7	12
3	1	1	14
4	1	7	14
5	1	1	15
6	1	7	15
\.


--
-- Data for Name: product_specifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_specifications (prod_spec_id, product_id, spec_title, spec_descp, lang, spec_title_arabic, spec_descp_arabic) FROM stdin;
\.


--
-- Data for Name: product_temp_image; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_temp_image (id, product_id, product_attribute_id, image, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: product_variations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_variations (product_variations_id, attribute_id, attribute_values_id, product_attribute_id, product_id) FROM stdin;
1	1	1	12	12
2	1	7	14	12
3	1	1	15	14
4	1	7	16	14
5	1	1	17	15
6	1	7	18	15
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, product_type, name, active, deleted, created_by, updated_by, company_id, store_id, description, featured, meta_title, meta_description, meta_keywords, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: profile_bios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.profile_bios (id, value, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: public_business_infos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.public_business_infos (id, title, active, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: room_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.room_types (id, name, active, deleted, created_at, updated_at) FROM stdin;
1	Double	1	0	2023-06-09 02:42:41	2023-06-09 02:42:49
2	Small	1	0	2023-06-09 02:42:57	2023-06-09 02:42:57
\.


--
-- Data for Name: service_foods; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.service_foods (id, service_id, food_id) FROM stdin;
1	39	1
2	40	1
3	40	2
4	42	1
5	47	1
6	50	1
7	51	1
8	52	1
9	77	1
10	78	1
11	79	1
12	79	2
\.


--
-- Data for Name: service_pets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.service_pets (id, service_id, pet_id) FROM stdin;
1	20	8
2	20	6
3	21	8
4	21	6
5	22	8
6	22	6
7	23	8
8	23	6
9	24	8
10	24	6
11	25	8
12	25	6
13	26	8
14	26	6
15	27	8
16	28	9
17	29	9
18	30	8
19	31	8
20	32	8
21	33	8
22	33	6
23	34	8
24	35	9
25	36	10
26	37	10
27	38	10
28	39	8
29	40	8
30	41	10
31	42	10
32	42	9
33	43	9
34	44	8
35	45	8
36	46	8
37	47	11
38	48	8
39	49	6
40	50	8
41	51	8
42	52	8
43	53	12
44	54	16
45	55	16
46	56	16
47	57	16
48	58	16
49	59	16
50	60	16
51	61	16
52	62	11
53	63	11
54	64	13
55	65	13
56	66	13
57	67	12
58	68	12
59	69	12
60	70	17
61	71	17
62	72	17
63	73	17
64	74	17
65	75	17
66	76	17
67	77	17
68	78	17
69	79	18
70	80	13
71	81	13
72	82	13
73	83	13
74	84	17
75	85	17
76	86	17
77	87	17
78	88	13
79	89	8
80	90	13
81	91	13
82	92	13
83	93	6
84	95	21
85	96	24
86	97	21
87	98	24
88	99	21
89	100	24
\.


--
-- Data for Name: service_quotes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.service_quotes (id, service_id, user_id, pet_id, doctor_id, groomer_id, appointment_type, "time", date, drop_off_time, drop_off_date, pick_up_time, pick_up_date, feeding_schedule, food, specific_medication, notes, status, deleted, created_at, updated_at, quote_price, reject_reason, playtime_staff_id, medicine_instructions, food_id, grooming_service, quote_document, payment_ref_id, payment_mode, time_slot, room_id, seats, paid_price, total, vat, discount, grand_total) FROM stdin;
48	1	54	0	1	0	4	09:00:00	2023-07-26	\N	\N	\N	\N	0	\N	0	\N	5	0	2023-07-24 11:30:18	2023-08-04 14:59:18	130	\N	0	\N	0	0	169061720064c4c570ecadd_doc.pdf	\N	0	09:00 AM - 10:00 AM	0	0	0	0	0	0	0
1	1	2	1	1	0	1	13:00	2023-05-20	\N	\N	\N	\N	0	\N	0	\N	1	0	2023-05-16 06:31:02	2023-05-16 06:56:40	56	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
2	2	2	1	0	1	0	10:30	2023-06-01	\N	\N	\N	\N	0	\N	0	\N	2	0	2023-05-16 06:31:02	2023-05-16 08:48:00	\N	yfgyiiutiutiut	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
4	4	2	1	0	0	0	\N	\N	08:00	2023-08-01	21:30	2023-08-01	1	Himalaya Meat & Rice Healthy Pet Adult Dog Dry Food	0	\N	1	0	2023-05-16 06:31:02	2023-05-29 12:09:13	40	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
3	3	2	1	0	0	0	\N	\N	10:30	2023-06-01	13:30	2023-07-01	1	Himalaya Meat & Rice Healthy Pet Adult Dog Dry Food	0	\N	1	0	2023-05-16 06:31:02	2023-05-31 10:13:54	878	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
6	1	2	9	4	0	1	13:30:00	2023-06-20	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-14 12:29:31	2023-06-14 12:29:31	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
7	2	2	9	0	3	0	13:30:00	2023-06-20	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-15 05:48:02	2023-06-15 05:48:02	\N	\N	0	\N	0	1	\N	\N	0		0	0	0	0	0	0	0
8	3	2	9	0	0	0	\N	\N	13:30:00	2023-06-20	13:30:00	2023-06-25	1	\N	1	Additional notes here	0	0	2023-06-15 05:48:11	2023-06-15 05:48:11	\N	\N	0	Test	1	0	\N	\N	0		0	0	0	0	0	0	0
9	4	2	9	0	0	0	\N	\N	13:30:00	2023-06-20	13:30:00	2023-06-25	1	\N	1	Additional notes here	0	0	2023-06-15 05:48:15	2023-06-15 05:48:15	\N	\N	0	Test	1	0	\N	\N	0		0	0	0	0	0	0	0
10	1	2	9	4	0	1	13:30:00	2023-06-20	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-15 11:11:47	2023-06-15 11:11:47	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
11	1	2	9	4	0	1	1 :30 am	2023-06-20	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-15 11:11:57	2023-06-15 11:11:57	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
12	1	54	8	1	0	4	16:59:00	2023-06-16	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-15 11:27:59	2023-06-15 11:27:59	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
13	1	54	8	1	0	4	17:11:00	2023-06-23	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-15 11:42:08	2023-06-15 11:42:08	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
15	2	54	8	0	1	0	17:00:00	2023-06-22	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-15 12:26:08	2023-06-15 12:26:08	\N	\N	0	\N	0	2	\N	\N	0		0	0	0	0	0	0	0
16	1	54	8	1	0	4	12:38:00	2023-06-18	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-16 07:09:14	2023-06-16 07:09:14	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
17	2	54	8	0	1	0	19:00:00	2023-06-20	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-16 07:09:48	2023-06-16 07:09:48	\N	\N	0	\N	0	2	\N	\N	0		0	0	0	0	0	0	0
18	3	54	8	0	0	0	\N	\N	16:00:00	2023-06-19	13:00:00	2023-06-18	1	\N	1	n1	0	0	2023-06-16 07:24:27	2023-06-16 07:24:27	\N	\N	0	m1	1	0	\N	\N	0		0	0	0	0	0	0	0
19	4	54	8	0	0	0	\N	\N	13:00:00	2023-06-20	19:00:00	2023-06-20	1	\N	1	n2	0	0	2023-06-16 07:37:45	2023-06-16 07:37:45	\N	\N	0	m2	1	0	\N	\N	0		0	0	0	0	0	0	0
20	1	54	0	1	0	4	13:43:00	2023-06-20	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-17 08:12:32	2023-06-17 08:12:32	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
21	1	54	0	1	0	4	13:44:00	2023-06-20	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-17 08:14:29	2023-06-17 08:14:29	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
23	2	54	0	0	1	0	13:00:00	2023-06-20	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-17 08:35:15	2023-06-17 08:35:15	\N	\N	0	\N	0	2	\N	\N	0		0	0	0	0	0	0	0
24	3	54	0	0	0	0	\N	\N	13:00:00	2023-06-21	14:00:00	2023-06-22	1		0		0	0	2023-06-17 08:37:15	2023-06-17 08:37:15	\N	\N	0		1	0	\N	\N	0		0	0	0	0	0	0	0
25	4	54	0	0	0	0	\N	\N	13:00:00	2023-06-21	16:00:00	2023-06-21	1		0		0	0	2023-06-17 08:37:42	2023-06-17 08:37:42	\N	\N	0		1	0	\N	\N	0		0	0	0	0	0	0	0
26	3	54	0	0	0	0	\N	\N	16:00:00	2023-06-20	13:00:00	2023-06-21	1	abc	0		0	0	2023-06-17 08:43:54	2023-06-17 08:43:54	\N	\N	0		1	0	\N	\N	0		0	0	0	0	0	0	0
27	4	54	0	0	0	0	\N	\N	12:00:00	2023-06-21	16:00:00	2023-06-21	1	abc	0		0	0	2023-06-17 08:44:19	2023-06-17 08:44:19	\N	\N	0		2	0	\N	\N	0		0	0	0	0	0	0	0
28	1	59	0	1	0	4	14:30:00	2023-06-19	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-17 09:00:12	2023-06-17 09:00:12	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
29	1	59	0	1	0	2	10:24:00	2023-06-20	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-19 04:55:06	2023-06-19 04:55:06	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
22	1	54	0	1	0	4	13:46:00	2023-06-20	\N	\N	\N	\N	0	\N	0	\N	1	0	2023-06-17 08:16:51	2023-06-19 06:55:01	120	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
30	1	54	0	1	0	3	18:29:00	2023-06-21	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-20 13:00:35	2023-06-20 13:00:35	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
31	1	54	0	1	0	3	18:35:00	2023-06-21	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-20 13:05:37	2023-06-20 13:05:37	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
32	2	54	0	0	1	0	16:00:00	2023-06-21	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-20 13:07:45	2023-06-20 13:07:45	\N	\N	0	\N	0	2	\N	\N	0		0	0	0	0	0	0	0
33	3	54	0	0	0	0	\N	\N	19:00:00	2023-06-21	19:00:00	2023-06-21	1	dbdjd	1	dhdhd	0	0	2023-06-20 13:08:21	2023-06-20 13:08:21	\N	\N	0	sbdjs	1	0	\N	\N	0		0	0	0	0	0	0	0
34	4	54	0	0	0	0	\N	\N	20:00:00	2023-06-21	21:00:00	2023-06-21	1	zjsk	1	zdjd	0	0	2023-06-20 13:08:55	2023-06-20 13:08:55	\N	\N	0	sjsj	1	0	\N	\N	0		0	0	0	0	0	0	0
35	1	59	0	1	0	3	14:50:00	2023-06-22	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-21 04:15:03	2023-06-21 04:15:03	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
36	3	59	0	0	0	0	\N	\N	10:00:00	2023-06-22	10:00:00	2023-06-24	1	Test	1	Test	0	0	2023-06-21 04:27:13	2023-06-21 04:27:13	\N	\N	0	Test	1	0	\N	\N	0		0	0	0	0	0	0	0
37	4	59	0	0	0	0	\N	\N	10:00:00	2023-06-22	10:00:00	2023-06-22	1	tree st	0	test	0	0	2023-06-21 04:27:58	2023-06-21 04:27:58	\N	\N	0		1	0	\N	\N	0		0	0	0	0	0	0	0
38	4	59	0	0	0	0	\N	\N	10:00:00	2023-06-22	10:00:00	2023-06-22	1		0		0	0	2023-06-21 04:28:22	2023-06-21 04:28:22	\N	\N	0		1	0	\N	\N	0		0	0	0	0	0	0	0
39	4	54	0	0	0	0	\N	\N	14:00:00	2023-06-22	20:00:00	2023-06-22	1	zdnd	0		0	0	2023-06-21 10:36:05	2023-06-21 10:36:05	\N	\N	0		0	0	\N	\N	0		0	0	0	0	0	0	0
41	1	59	0	1	0	3	18:39:00	2023-06-23	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-21 13:09:58	2023-06-21 13:09:58	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
42	4	59	0	0	0	0	\N	\N	09:00:00	2023-06-23	13:00:00	2023-06-23	1		0	demo	0	0	2023-06-21 13:11:00	2023-06-21 13:11:00	\N	\N	0		0	0	\N	\N	0		0	0	0	0	0	0	0
43	1	59	0	1	0	4	18:41:00	2023-06-23	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-21 13:11:32	2023-06-21 13:11:32	\N	\N	0	\N	0	0	\N	\N	0		0	0	0	0	0	0	0
45	2	54	0	0	1	0	07:00:00	2023-06-25	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-06-22 09:14:06	2023-06-22 09:14:06	\N	\N	0	\N	0	2	\N	\N	0		0	0	0	0	0	0	0
14	2	2	9	0	3	0	13:30:00	2023-06-20	\N	\N	\N	\N	0	\N	0	\N	3	0	2023-06-15 11:58:13	2023-06-22 09:34:05	\N	\N	0	\N	0	1	\N	\N	0		0	0	0	0	0	0	0
40	3	54	0	0	0	0	\N	\N	19:00:00	2023-06-22	20:00:00	2023-06-22	1	hgdh	0		3	0	2023-06-21 10:37:13	2023-06-22 11:13:42	120	\N	0		0	0	16873489196492e6b77b809_doc.docx	\N	0		0	0	0	0	0	0	0
46	1	54	0	1	0	4	07:00:00	2023-06-25	\N	\N	\N	\N	0	\N	0	\N	3	0	2023-06-22 09:43:34	2023-06-22 11:26:41	120	\N	0	\N	0	0	168743293864942eea43e2b_doc.docx	\N	0		0	0	0	0	0	0	0
49	2	54	0	0	1	0	17:30:00	2023-07-27	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-07-25 06:59:57	2023-07-25 06:59:57	\N	\N	0	\N	0	2	\N	\N	0	05:30 PM - 06:00 PM	0	0	0	0	0	0	0
50	3	54	0	0	0	0	\N	\N	03:00:00	2023-07-28	10:00:00	2023-07-31	1		0		0	0	2023-07-27 11:01:02	2023-07-27 11:01:02	\N	\N	0		0	0	\N	\N	0		0	0	0	0	0	0	0
44	1	54	0	1	0	4	10:00:00	2023-06-25	\N	\N	\N	\N	0	\N	0	\N	3	0	2023-06-22 09:10:07	2023-08-05 08:09:09	100	\N	0	\N	0	0	169122292864ce03908572c_doc.pdf	\N	0		0	0	0	0	0	0	0
47	3	69	0	0	0	0	\N	\N	13:30:00	2023-07-22	13:30:00	2023-06-25	1		1	Additional notes here	4	0	2023-07-20 12:06:07	2023-07-28 13:07:27	\N	\N	0	Test	0	0	\N	\N	0		0	0	0	0	0	0	0
83	3	54	0	0	0	0	\N	\N	08:00:00	2023-08-07	09:00:00	2023-08-09	\N		0		5	0	2023-08-04 11:22:33	2023-08-05 07:50:11	123	\N	0		0	0	169122157064cdfe426712f_doc.pdf	\N	0		1	0	0	0	0	0	0
52	3	54	0	0	0	0	\N	\N	10:00:00	2023-07-31	10:00:00	2023-08-02	1		0		4	0	2023-07-29 08:32:37	2023-07-29 08:35:12	130	\N	0		0	0	169061958164c4cebda7e0d_doc.pdf	\N	0		0	0	0	0	0	0	0
53	1	76	0	2	0	4	02:00:00	2023-07-31	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-07-30 10:39:41	2023-07-30 10:39:41	\N	\N	0	\N	0	0	\N	\N	0	02:00 AM - 02:30 AM	0	0	0	0	0	0	0
54	5	69	0	0	0	0	\N	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-01 12:46:03	2023-08-01 12:46:11	\N	\N	0	\N	0	0	\N	\N	0		0	2	200	200	0	0	200
55	5	69	0	0	0	0	\N	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-01 12:46:03	2023-08-01 12:46:25	\N	\N	0	\N	0	0	\N	\N	0		0	2	200	200	0	0	200
56	5	69	0	0	0	0	\N	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-01 12:46:03	2023-08-01 12:46:28	\N	\N	0	\N	0	0	\N	\N	0		0	2	200	200	0	0	200
57	5	69	0	0	0	0	\N	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-01 12:46:03	2023-08-01 12:46:30	\N	\N	0	\N	0	0	\N	\N	0		0	2	200	200	0	0	200
58	5	69	0	0	0	0	\N	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-01 12:46:03	2023-08-01 12:46:32	\N	\N	0	\N	0	0	\N	\N	0		0	2	200	200	0	0	200
59	5	69	0	0	0	0	\N	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-01 12:46:03	2023-08-01 12:46:42	\N	\N	0	\N	0	0	\N	\N	0		0	2	200	200	0	0	200
60	5	69	0	0	0	0	\N	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-01 12:46:03	2023-08-01 12:46:44	\N	\N	0	\N	0	0	\N	\N	0		0	2	200	200	0	0	200
61	5	69	0	0	0	0	\N	2023-08-03	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-01 12:48:53	2023-08-01 12:49:00	\N	\N	0	\N	0	0	\N	\N	0		0	2	400	400	0	0	400
62	5	77	0	0	0	0	\N	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-02 06:20:49	2023-08-02 06:24:48	\N	\N	0	\N	0	0	\N	\N	0		0	2	400	400	0	0	400
63	5	77	0	0	0	0	\N	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-02 07:57:07	2023-08-02 07:57:20	\N	\N	0	\N	0	0	\N	\N	0		0	2	400	400	0	0	400
64	5	54	0	0	0	0	\N	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-02 08:16:52	2023-08-02 08:16:59	\N	\N	0	\N	0	0	\N	\N	0		0	2	400	400	0	0	400
65	5	54	0	0	0	0	\N	2023-08-03	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-02 08:17:45	2023-08-02 08:17:51	\N	\N	0	\N	0	0	\N	\N	0		0	2	400	400	0	0	400
66	5	54	0	0	0	0	\N	2023-08-03	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-02 09:07:50	2023-08-02 09:08:10	\N	\N	0	\N	0	0	\N	\N	0		0	2	400	400	0	0	400
75	1	76	0	1	0	4	20:00:00	2023-08-03	\N	\N	\N	\N	0	\N	0	\N	4	0	2023-08-03 09:11:02	2023-08-03 09:11:30	500	\N	0	\N	0	0	\N	\N	0	08:00 PM - 08:30 PM	0	0	0	0	0	0	0
67	1	76	0	1	0	4	09:00:00	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	3	0	2023-08-02 13:38:48	2023-08-02 13:41:34	7000	\N	0	\N	0	0	169098364064ca5cd87f9f9_doc.docx	\N	0	09:00 AM - 09:30 AM	0	0	0	0	0	0	0
68	1	76	0	1	0	4	09:00:00	2023-08-02	\N	\N	\N	\N	0	\N	0	\N	2	0	2023-08-02 13:42:20	2023-08-02 13:44:03	\N	test	0	\N	0	0	\N	\N	0	09:00 AM - 09:30 AM	0	0	0	0	0	0	0
70	2	76	0	0	2	0	22:30:00	2023-08-03	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-03 07:42:41	2023-08-03 07:42:41	\N	\N	0	\N	0	2	\N	\N	0	10:30 PM - 11:00 PM	0	0	0	0	0	0	0
71	2	76	0	0	2	0	10:30:00	2023-08-03	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-03 08:45:22	2023-08-03 08:45:22	\N	\N	0	\N	0	2	\N	\N	0	10:30 AM - 11:00 AM	0	0	0	0	0	0	0
76	5	76	0	0	0	0	\N	2023-08-05	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-03 10:34:39	2023-08-03 10:35:27	\N	\N	0	\N	0	0	\N	\N	0		0	5	1000	1000	0	0	1000
73	2	76	0	0	2	0	19:00:00	2023-08-03	\N	\N	\N	\N	0	\N	0	\N	2	0	2023-08-03 09:00:41	2023-08-03 09:02:37	\N	test	0	\N	0	2	\N	\N	0	07:00 PM - 07:30 PM	0	0	0	0	0	0	0
72	2	76	0	0	2	0	18:00:00	2023-08-03	\N	\N	\N	\N	0	\N	0	\N	3	0	2023-08-03 08:54:06	2023-08-03 09:05:26	600	\N	0	\N	0	1	\N	\N	0	06:00 PM - 06:30 PM	0	0	0	0	0	0	0
74	2	76	0	0	2	0	20:00:00	2023-08-03	\N	\N	\N	\N	0	\N	0	\N	4	0	2023-08-03 09:07:40	2023-08-03 09:08:31	56	\N	0	\N	0	2	\N	\N	0	08:00 PM - 08:30 PM	0	0	0	0	0	0	0
69	1	76	0	1	0	4	09:00:00	2023-08-03	\N	\N	\N	\N	0	\N	0	\N	1	0	2023-08-03 06:01:47	2023-08-04 06:31:24	400	\N	0	\N	0	0	169113068464cc9b3cb5d1d_doc.docx	\N	0	09:00 AM - 09:30 AM	0	0	0	0	0	0	0
77	4	76	0	0	0	0	\N	\N	10:00:00	2023-08-03	11:30:00	2023-08-03	1	tezt	0	test	3	0	2023-08-03 11:21:01	2023-08-03 11:33:21	600	\N	0		0	0	\N	\N	0		0	0	0	0	0	0	0
78	3	76	0	0	0	0	\N	\N	02:00:00	2023-08-03	02:00:00	2023-08-04	1	test	1	testing123	0	0	2023-08-03 12:17:32	2023-08-03 12:17:32	\N	\N	0	yes we havr meditations	0	0	\N	\N	0		0	0	0	0	0	0	0
79	3	82	0	0	0	0	\N	\N	02:00:00	2023-08-03	16:00:00	2023-08-04	1	test	1	test	3	0	2023-08-03 12:45:17	2023-08-03 12:50:59	600	\N	0	test	0	0	169106701864cba28ae8d99_doc.pdf	\N	0		0	0	0	0	0	0	0
84	1	76	0	1	0	4	09:00:00	2023-08-07	\N	\N	\N	\N	0	\N	0	\N	3	0	2023-08-04 12:37:11	2023-08-04 12:41:51	600	\N	0	\N	0	0	169115285164ccf1d307f0e_doc.docx	\N	0	09:00 AM - 09:30 AM	0	0	0	0	0	0	0
85	1	76	0	3	0	4	19:30:00	2023-08-07	\N	\N	\N	\N	0	\N	0	\N	2	0	2023-08-04 12:44:10	2023-08-04 12:44:45	\N	test	0	\N	0	0	\N	\N	0	07:30 PM - 08:00 PM	0	0	0	0	0	0	0
86	1	76	0	3	0	4	19:00:00	2023-08-07	\N	\N	\N	\N	0	\N	0	\N	4	0	2023-08-04 12:48:17	2023-08-04 12:49:35	500	\N	0	\N	0	0	169115332764ccf3afcc850_doc.docx	\N	0	07:00 PM - 07:30 PM	0	0	0	0	0	0	0
82	3	54	0	0	0	0	\N	\N	07:00:00	2023-08-07	10:00:00	2023-08-09	\N		0		1	0	2023-08-04 11:00:55	2023-08-05 07:50:58	120	\N	0		0	0	169122185864cdff62213aa_doc.pdf	\N	0		0	0	0	0	0	0	0
87	1	76	0	3	0	3	17:30:00	2023-08-07	\N	\N	\N	\N	0	\N	0	\N	3	0	2023-08-04 12:57:35	2023-08-04 13:06:30	89089	\N	0	\N	0	0	169115388564ccf5dd72049_doc.docx	\N	0	05:30 PM - 06:00 PM	0	0	0	0	0	0	0
81	1	54	0	3	0	4	16:00:00	2023-08-07	\N	\N	\N	\N	0	\N	0	\N	1	0	2023-08-04 10:49:45	2023-08-05 08:03:13	110	\N	0	\N	0	0	169122259364ce02415081b_doc.pdf	\N	0	04:00 PM - 05:00 PM	0	0	0	0	0	0	0
80	1	54	0	1	0	4	16:00:00	2023-08-03	\N	\N	\N	\N	0	\N	0	\N	1	0	2023-08-03 13:49:15	2023-08-05 08:04:21	90	\N	0	\N	0	0	169122266164ce028588219_doc.pdf	\N	0	04:00 PM - 05:00 PM	0	0	0	0	0	0	0
51	4	54	0	0	0	0	\N	\N	06:00:00	2023-07-27	07:00:00	2023-07-27	1		0		5	0	2023-07-27 12:12:20	2023-08-04 14:42:31	120	\N	0		0	0	169061701464c4c4b648d14_doc.pdf	\N	0		0	0	0	0	0	0	0
89	1	54	0	3	0	3	11:00:00	2023-08-08	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-05 10:47:00	2023-08-05 10:47:00	\N	\N	0	\N	0	0	\N	\N	0	11:00 AM - 12:00 PM	0	0	0	0	0	0	0
90	1	54	0	3	0	3	13:00:00	2023-08-08	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-05 11:00:31	2023-08-05 11:00:31	\N	\N	0	\N	0	0	\N	\N	0	01:00 PM - 02:00 PM	0	0	0	0	0	0	0
91	5	54	0	0	0	0	\N	2023-08-09	\N	\N	\N	\N	0	\N	0	\N	5	0	2023-08-05 12:34:32	2023-08-05 12:34:51	\N	\N	0	\N	0	0	\N	\N	0		0	2	240	240	0	0	240
92	5	54	0	0	0	0	\N	2023-08-09	\N	\N	\N	\N	0	\N	0	\N	5	0	2023-08-07 06:26:00	2023-08-07 06:26:25	\N	\N	0	\N	0	0	\N	\N	0		0	2	240	240	0	0	240
93	2	54	0	0	2	0	14:00:00	2023-08-07	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-07 07:47:31	2023-08-07 07:47:31	\N	\N	0	\N	0	2	\N	\N	0	02:00 PM - 02:30 PM	0	0	0	0	0	0	0
94	2	54	0	0	2	0	03:30:00	2023-08-08	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-07 16:57:44	2023-08-07 16:57:44	\N	\N	0	\N	0	1	\N	\N	0	03:30 AM - 04:00 AM	0	0	0	0	0	0	0
95	2	54	0	0	2	0	01:30:00	2023-08-07	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-07 17:00:09	2023-08-07 17:00:09	\N	\N	0	\N	0	2	\N	\N	0	01:30 AM - 02:00 AM	0	0	0	0	0	0	0
96	2	54	0	0	2	0	18:30:00	2023-08-07	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-07 17:26:19	2023-08-07 17:26:19	\N	\N	0	\N	0	2	\N	\N	0	06:30 PM - 07:00 PM	0	0	0	0	0	0	0
97	1	54	0	3	0	4	19:00:00	2023-08-08	\N	\N	\N	\N	0	\N	0	\N	0	0	2023-08-07 18:09:59	2023-08-07 18:09:59	\N	\N	0	\N	0	0	\N	\N	0	07:00 PM - 07:30 PM	0	0	0	0	0	0	0
98	5	54	0	0	0	0	\N	2023-08-09	\N	\N	\N	\N	0	\N	0	\N	5	0	2023-08-07 18:52:28	2023-08-07 18:53:19	\N	\N	0	\N	0	0	\N	\N	0		0	4	480	480	0	0	480
88	1	54	0	3	0	3	14:00:00	2023-08-08	\N	\N	\N	\N	0	\N	0	\N	5	0	2023-08-05 10:41:13	2023-08-07 18:59:40	99	\N	0	\N	0	0	169123213064ce27821cd31_doc.pdf	\N	0	02:00 PM - 03:00 PM	0	0	0	0	0	0	0
99	5	54	0	0	0	0	\N	2023-08-09	\N	\N	\N	\N	0	\N	0	\N	5	0	2023-08-07 21:21:05	2023-08-07 21:21:20	\N	\N	0	\N	0	0	\N	\N	0		0	4	480	480	0	0	480
100	5	54	0	0	0	0	\N	2023-08-09	\N	\N	\N	\N	0	\N	0	\N	5	0	2023-08-07 21:24:30	2023-08-07 21:24:46	\N	\N	0	\N	0	0	\N	\N	0		0	4	480	480	0	0	480
\.


--
-- Data for Name: service_request_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.service_request_images (id, service_request_id, image, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: service_request_status_descriptions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.service_request_status_descriptions (id, service_request_id, status, description, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: service_requests; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.service_requests (id, user_id, store_id, description, status, is_completed, accept_note, amount, service_charges, tax, total_amount, address, latitude, longitude, payment_method, payment_status, created_at, updated_at, service_date, service_time, location_name, service_invoice_id) FROM stdin;
\.


--
-- Data for Name: services; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.services (id, name, image, active, deleted, created_at, updated_at, background_image, slug, sort_order) FROM stdin;
1	Veterinary	1685794617647b2f393e200.png	1	0	2023-05-11 01:08:13	2023-07-21 05:00:49	1686015964647e8fdc67e18_background_.png	veterinary	1
2	Pets Grooming	1685794627647b2f436f2af.png	1	0	2023-05-11 01:08:36	2023-07-21 05:00:57	1686015996647e8ffc4c2c6_background_.png	pets-grooming	2
3	Boarding Services	1685794641647b2f510f507.png	1	0	2023-05-11 01:08:53	2023-07-21 05:01:05	1686016012647e900c8779c_background_.png	boarding-services	3
4	Day Care Reservations	1685794654647b2f5e7e7e8.png	1	0	2023-05-11 01:09:12	2023-07-21 05:01:13	1686016027647e901bb8a49_background_.png	day-care-reservations	4
5	Doggy Playtime	1685794682647b2f7a84d30.png	1	0	2023-05-11 01:09:37	2023-07-21 05:01:21	1686016045647e902dcf4ac_background_.png	doggy-playtime	5
6	Pet Products	1685930853647d4365ce91b.png	1	0	2023-06-05 02:07:33	2023-07-21 05:01:28	1686016066647e9042a1f08_background_.png	pet-products	6
\.


--
-- Data for Name: settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.settings (id, admin_commission, shipping_charge, created_at, updated_at, tax_percentage, moda_commission) FROM stdin;
1	0	0	\N	\N	0	0
\.


--
-- Data for Name: skin_colors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.skin_colors (id, name, color, active, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: species; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.species (id, name, active, deleted, created_at, updated_at) FROM stdin;
1	Dog	1	0	2023-05-10 12:49:12	2023-05-10 12:49:12
2	Cat	1	0	2023-05-16 11:37:16	2023-05-16 11:37:16
3	Bird	0	1	2023-05-16 11:37:26	2023-05-16 11:37:35
\.


--
-- Data for Name: states; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.states (id, name, active, country_id, created_uid, updated_uid, deleted, created_at, updated_at) FROM stdin;
1	Dubai	1	229	1	\N	0	2023-05-10 12:45:14	2023-05-10 12:45:14
2	Maharashtra	1	98	1	\N	0	2023-05-16 14:14:11	2023-05-16 14:14:11
\.


--
-- Data for Name: store_images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.store_images (id, image, store_id) FROM stdin;
\.


--
-- Data for Name: store_likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.store_likes (id, store_id, user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: store_managers_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.store_managers_types (id, name, created_at, updated_at, vendor_id) FROM stdin;
\.


--
-- Data for Name: store_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.store_type (id, name, banner_image, active, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: stores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.stores (id, vendor_id, industry_type, store_name, business_email, dial_code, mobile, description, location, latitude, longitude, address_line1, address_line2, country_id, state_id, city_id, zip, logo, cover_image, license_number, license_doc, vat_cert_number, vat_cert_doc, active, verified, deleted, created_uid, updated_uid, created_at, updated_at, commission, ret_policy_title, ret_policy_description, ret_policy_doc, sort_order) FROM stdin;
\.


--
-- Data for Name: stories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.stories (id, user_id, caption, path, status, is_blocked, created_at, updated_at, is_live, live_url, channel_id, zoom, width, height, channel_key) FROM stdin;
\.


--
-- Data for Name: story_likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.story_likes (id, story_id, user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: story_mentions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.story_mentions (id, user_id, story_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: story_reports; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.story_reports (id, user_id, story_id, reason, problem_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: story_views; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.story_views (id, user_id, story_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: temp_order_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.temp_order_products (id, order_id, product_id, product_attribute_id, product_type, quantity, price, discount, total, vendor_id, admin_commission, vendor_commission, shipping_charge, grand_total, admin_commission_percentage) FROM stdin;
95	43	3	3	1	1	160	0	160	3	0	0	0	160	0
96	43	13	13	1	1	10	0	10	3	0	0	0	10	0
97	43	5	5	1	1	120	0	120	3	0	0	0	120	0
101	46	5	5	1	1	120	0	120	3	0	0	0	120	0
104	48	7	7	1	1	650	0	650	3	0	0	0	650	0
105	48	8	8	1	1	280	0	280	3	0	0	0	280	0
106	48	10	10	1	1	145	0	145	3	0	0	0	145	0
107	49	7	7	1	1	650	0	650	3	0	0	0	650	0
21	14	13	13	1	1	10	0	10	3	0	0	0	10	0
110	52	10	10	1	6	145	0	870	3	0	0	0	870	0
113	55	5	5	1	2	120	0	240	3	0	0	0	240	0
114	56	10	10	1	1	145	0	145	3	0	0	0	145	0
115	56	13	13	1	3	10	0	30	3	0	0	0	30	0
116	57	10	10	1	1	145	0	145	3	0	0	0	145	0
117	57	5	5	1	2	120	0	240	3	0	0	0	240	0
118	57	12	14	2	2	19	0	38	3	0	0	0	38	0
119	57	4	4	1	1	179	0	179	3	0	0	0	179	0
120	58	10	10	1	2	145	0	290	3	0	0	0	290	0
121	59	8	8	1	1	280	0	280	3	0	0	0	280	0
122	60	10	10	1	1	145	0	145	3	0	0	0	145	0
123	61	7	7	1	2	650	0	1300	3	0	0	0	1300	0
124	61	8	8	1	1	280	0	280	3	0	0	0	280	0
38	22	3	3	1	1	160	0	160	3	0	0	0	160	0
39	22	7	7	1	1	650	0	650	3	0	0	0	650	0
41	22	4	4	1	2	179	0	358	3	0	0	0	358	0
42	22	5	5	1	6	120	0	720	3	0	0	0	720	0
127	63	6	6	1	2	450	0	900	3	0	0	0	900	0
128	63	7	7	1	3	650	0	1950	3	0	0	0	1950	0
130	65	12	14	2	2	19	0	38	3	0	0	0	38	0
131	66	10	10	1	4	145	0	580	3	0	0	0	580	0
51	28	10	10	1	1	145	0	145	3	0	0	0	145	0
53	28	5	5	1	3	120	0	360	3	0	0	0	360	0
54	29	5	5	1	3	120	0	360	3	0	0	0	360	0
62	33	7	7	1	1	650	0	650	3	0	0	0	650	0
64	35	5	5	1	1	120	0	120	3	0	0	0	120	0
132	66	13	13	1	4	10	0	40	3	0	0	0	40	0
133	67	10	10	1	5	145	0	725	3	0	0	0	725	0
134	68	13	13	1	3	10	0	30	3	0	0	0	30	0
135	68	12	14	2	3	19	0	57	3	0	0	0	57	0
136	69	13	13	1	3	10	0	30	3	0	0	0	30	0
137	70	8	8	1	2	280	0	560	3	0	0	0	560	0
138	71	8	8	1	1	280	0	280	3	0	0	0	280	0
139	72	7	7	1	2	650	0	1300	3	0	0	0	1300	0
140	73	12	14	2	1	19	0	19	3	0	0	0	19	0
141	74	10	10	1	1	145	0	145	3	0	0	0	145	0
142	74	12	14	2	1	19	0	19	3	0	0	0	19	0
143	75	13	13	1	5	10	0	50	3	0	0	0	50	0
144	76	7	7	1	2	650	0	1300	3	0	0	0	1300	0
145	77	13	13	1	2	10	0	20	3	0	0	0	20	0
146	78	10	10	1	1	145	0	145	3	0	0	0	145	0
147	79	12	14	2	1	19	0	19	3	0	0	0	19	0
148	80	10	10	1	1	145	0	145	3	0	0	0	145	0
149	81	10	10	1	1	145	0	145	3	0	0	0	145	0
150	82	13	13	1	1	10	0	10	3	0	0	0	10	0
151	83	12	14	2	1	19	0	19	3	0	0	0	19	0
152	84	8	8	1	1	280	0	280	3	0	0	0	280	0
153	85	12	14	2	1	19	0	19	3	0	0	0	19	0
154	86	8	8	1	1	280	0	280	3	0	0	0	280	0
155	87	12	14	2	1	19	0	19	3	0	0	0	19	0
156	88	12	14	2	1	19	0	19	3	0	0	0	19	0
157	89	13	13	1	5	10	0	50	3	0	0	0	50	0
158	90	12	14	2	1	19	0	19	3	0	0	0	19	0
159	91	13	13	1	1	10	0	10	3	0	0	0	10	0
160	92	13	13	1	1	10	0	10	3	0	0	0	10	0
161	93	13	13	1	1	10	0	10	3	0	0	0	10	0
162	94	13	13	1	1	10	0	10	3	0	0	0	10	0
163	94	12	14	2	2	19	0	38	3	0	0	0	38	0
164	94	3	3	1	4	160	0	640	3	0	0	0	640	0
165	94	6	6	1	8	450	0	3600	3	0	0	0	3600	0
166	94	8	8	1	1	280	0	280	3	0	0	0	280	0
167	94	13	13	1	3	10	0	30	3	0	0	0	30	0
168	95	13	13	1	1	10	0	10	3	0	0	0	10	0
171	98	13	13	1	2	10	0	20	3	0	0	0	20	0
172	99	10	10	1	1	145	0	145	3	0	0	0	145	0
173	100	13	13	1	1	10	0	10	3	0	0	0	10	0
174	101	6	6	1	1	450	0	450	3	0	0	0	450	0
175	101	10	10	1	1	145	0	145	3	0	0	0	145	0
176	101	12	12	2	1	30	0	30	3	0	0	0	30	0
177	102	13	13	1	1	10	0	10	3	0	0	0	10	0
\.


--
-- Data for Name: temp_orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.temp_orders (id, invoice_id, user_id, address_id, total, vat, discount, grand_total, payment_mode, admin_commission, vendor_commission, shipping_charge, temp_id, coupon_code, coupon_id, store_id, request_deligate) FROM stdin;
73	\N	59	16	19	0.95	0	29.95	2	0	0	10	596492f65f0e01d1687352927	\N	0	0	0
95	\N	69	32	10	0.5	0	20.5	2	0	0	10	6964cc2c458eedf1691102277	\N	0	0	0
46	\N	58	1	120	0	0	125	2	0	0	0	58647f1ff0d94f61686052848	\N	0	0	0
101	\N	89	42	625	0	0	625	3	0	0	0	8964ce9db8bdb0e1691262392	\N	0	0	0
\.


--
-- Data for Name: temp_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.temp_users (id, name, email, dial_code, phone, phone_verified, active, email_verified, password, email_verified_at, role, first_name, last_name, user_image, user_phone_otp, user_email_otp, user_device_token, user_device_type, user_access_token, firebase_user_key, device_cart_id, created_at, updated_at) FROM stdin;
1	Aamir .	aamir.dxbapps@gmail.com	92	3828066329	0	1	1	$2y$10$8AQujiSqMADSeA2Clq7jr.JYF1Ma9hkMOTuZPZs6xBetIQph2tKE6	2023-07-20 11:23:04	2	Aamir	.	\N	1111	1111	121212	postman	\N	\N	\N	2023-07-20 11:23:04	2023-07-20 11:23:04
2	Aamir .	aamir1@gmail.com	92	3028066320	0	1	1	$2y$10$ezd2DyY.w9UAnf2DBV2OiO6cZxXDNHGCqBFQ5mo9IY9xONPapJb/C	2023-07-20 11:35:06	2	Aamir	.	\N	1111	1111	121212	postman	\N	\N	\N	2023-07-20 11:35:06	2023-07-20 11:35:06
3	Sunil Kumar	sunil1234@gmail.com	971	72727272772	0	1	1	$2y$10$6YJ0uxCfH1wSPUewJQPer.UE4t01qffsPgQ2/l/ENNxrzY8BWaUh2	2023-07-21 06:37:05	2	Sunil	Kumar	\N	1111	1111	evq5GOmbRNG9ftT7GBhBgC:APA91bFw4D32Dq_FRNRmWt7mFxgBtNlklOxk8viiDmRnv9LqluJdEtm2xcViJt3s_u6Lw3vBapavQ0sGkYog-TSjzahRfs1fLzyNHv4XTq56k5_IhXH8Ob_ey6sHJv4L593qjKNnzemf	android	\N	\N	80b1c57550d10af2	2023-07-21 06:37:05	2023-07-21 06:37:05
4	test test17	test18@gmail.com	971	845454544	0	1	1	$2y$10$9e4JGLZZpLA7mczaRUFvoOEsPniSsWe7kSr5.lYJ2ADJpYpgRQJNK	2023-07-24 15:36:00	2	test	test17	\N	1111	1111	121212	ios	\N	\N	\N	2023-07-24 15:36:00	2023-07-24 15:36:00
5	test test	test20@gmail.com	971	848488	0	1	1	$2y$10$5Px5KubkcJJmSmQmhjK5Fuwr34Vo6AtUrzmC9YpTBAj5dyTMpfCVW	2023-07-24 16:01:06	2	test	test	\N	1111	1111	121212	ios	\N	\N	\N	2023-07-24 16:01:06	2023-07-24 16:01:06
6	sahla nissar	sahla1@gmail.com	971	979797979797	0	1	1	$2y$10$KLSrviYIwTFLSSGTX3DpCONthSxjMJnsM1mBxD9XeLLaUihMIEr8a	2023-07-29 10:51:53	2	sahla	nissar	\N	1111	1111	eb3LLHorS6K2BR2YExO71Z:APA91bEqDFWrmEgAUN5WzX34JMVlcCx26usktgJLHKv89Xji4HmFoD0iRciC60r4kxqwwQlNj3z12ZNtXNfnM-NqmsxEUnmBI0EBFn11DSR1dRWW_ZiUBmtp73M6hXyj9yqlmz5SCBcr	android	\N	\N	67eb682f83cfd7af	2023-07-29 10:51:53	2023-07-29 10:51:53
7	Jagdish Kumar	jagdish@gmail.com	971	949949494	0	1	1	$2y$10$JhhGGhTP.Lm17J9lreaGD.BcztP0L.8prCPDG8g7sD9zHKLhj.UDq	2023-07-31 07:23:25	2	Jagdish	Kumar	\N	1111	1111	eLgW0t69QBm6yByaaoCT4q:APA91bHeFnqjek72aau_iNEo0uY3UVO0ryQ7pLvzWEvBg6eWmF5dsMui_eoZJ4pVVxhYh4dxQ1hF7JEWl_-zS6vmKh1FGHtI_NP_I7AINSrJUnxXISrpE7B0IUtLOSkQokRg6JAAaHd8	android	\N	\N	80b1c57550d10af2	2023-07-31 07:23:25	2023-07-31 07:23:25
8	Aamir .	zain17@gmail.com	92	3028066388	0	1	1	$2y$10$UOHS9VIyUsjlA4bRAHE3LekhEN7axTO/ufnaL1PeOAiCVTPDMHGee	2023-07-31 16:02:28	2	Aamir	.	\N	1111	1111	121212	postman	\N	\N	\N	2023-07-31 16:02:28	2023-07-31 16:02:28
9	abc test	zain19@gmail.com	971	845454	0	1	1	$2y$10$0o0TkSuW.pj71ue/aUM9XOxsMpfCiL6MEPVcx/BsGdtaOO1oHigyG	2023-07-31 16:33:03	2	abc	test	\N	1111	1111	abdhjef ekef kjwf wedfw	iOS	\N	\N	0B00A27A-F857-41E5-B3BC-76756DD34C99	2023-07-31 16:33:03	2023-07-31 16:33:03
10	av twst	zain21@gmail.com	971	545454	0	1	1	$2y$10$ouxvFeWdbLNtNDZbX4Vn3um1ba3h5z9bYulvBsyEs0vXDlW/Qnsde	2023-07-31 16:35:49	2	av	twst	\N	1111	1111	abdhjef ekef kjwf wedfw	iOS	\N	\N	0B00A27A-F857-41E5-B3BC-76756DD34C99	2023-07-31 16:35:49	2023-07-31 16:35:49
11	abc test	zain22@gmail.com	971	5544554	0	1	1	$2y$10$7TIMsVLDEtfc3cEhrPk.WuULyrNmllOO2AHOcrjDcsTWHFG7OFo5O	2023-07-31 16:48:46	2	abc	test	\N	1111	1111	abdhjef ekef kjwf wedfw	iOS	\N	\N	0B00A27A-F857-41E5-B3BC-76756DD34C99	2023-07-31 16:48:46	2023-07-31 16:48:46
12	test ababa	zain31@gmail.com	971	5454545	0	1	1	$2y$10$Obto.8bM6lilzRR4gXygGe724XcRDnJJSfHuQmryGBgvx9KhOPOaC	2023-07-31 16:59:24	2	test	ababa	\N	1111	1111	abdhjef ekef kjwf wedfw	iOS	\N	\N	0B00A27A-F857-41E5-B3BC-76756DD34C99	2023-07-31 16:59:24	2023-07-31 16:59:24
13	Aamir .	aamir1121@gmail.com	92	302806623	0	1	1	$2y$10$49Xl7eFQ2Rux1Z5B8.fX8uy2WhThE7GNrqw743aJnJozRtgv/9XXS	2023-08-01 15:28:52	2	Aamir	.	\N	1111	1111	121212	postman	\N	\N	\N	2023-08-01 15:28:52	2023-08-01 15:28:52
14	hi abc	test97@gmail.com	971	84848484	0	1	1	$2y$10$fAthsYFVEBekJKt8lVjyke6gLZGQ6ppep2qEwp6yl2VlxjNIeNUjq	2023-08-01 15:34:23	2	hi	abc	\N	1111	1111	abdhjef ekef kjwf wedfw	iOS	\N	\N	0B00A27A-F857-41E5-B3BC-76756DD34C99	2023-08-01 15:34:23	2023-08-01 15:34:23
15	zain test	test98@gmail.com	971	42135454	0	1	1	$2y$10$EwwUcg5Y1tTB9dIivVgES.F/dbMY3Ws9o351i5xvBYfNC3/KFUCQi	2023-08-01 15:40:07	2	zain	test	\N	1111	1111	abdhjef ekef kjwf wedfw	iOS	\N	\N	0B00A27A-F857-41E5-B3BC-76756DD34C99	2023-08-01 15:40:07	2023-08-01 15:40:07
16	sahla nissar	sahla9@gmail.com	971	22334646464	0	1	1	$2y$10$ZnX0mc1ypu..1o9dNounx.C.zrSawrcLqunn/7HJz.vom0LXgcdQu	2023-08-02 12:33:59	2	sahla	nissar	\N	1111	1111	cY1FcgxTRICwPSg9-5ffur:APA91bFijn_x7smtO-xvOcvDt4-GIsrI8LUNHCSwwu6-DxMjxIvlknGFEIGmYT-yMI7-C_HXF2gZHbtWq6wIlJ9Q4JCGIxTKPkT27cLP0h2yQlWU6T_1xBiNICxs2yoxgdJCSkZyiBsF	android	\N	\N	67eb682f83cfd7af	2023-08-02 12:33:59	2023-08-02 12:33:59
17	Mohan Kumar	mohan123@gmail.com	971	828272727	0	1	1	$2y$10$jgpVMjYkCo3imqRsYeMopemXkOdiK0kWlDALi1/aOCGq7.wkwbVGC	2023-08-03 13:52:58	2	Mohan	Kumar	\N	1111	1111	eLgW0t69QBm6yByaaoCT4q:APA91bHeFnqjek72aau_iNEo0uY3UVO0ryQ7pLvzWEvBg6eWmF5dsMui_eoZJ4pVVxhYh4dxQ1hF7JEWl_-zS6vmKh1FGHtI_NP_I7AINSrJUnxXISrpE7B0IUtLOSkQokRg6JAAaHd8	android	\N	\N	80b1c57550d10af2	2023-08-03 13:52:58	2023-08-03 13:52:58
18	don k	don@gmail.com	971	2233445566	0	1	1	$2y$10$DOqd7yWoOZ8UB1yf.Ly0YOyY8jrtZUzasg0xrFbDrUU6OscMJvbDm	2023-08-04 08:34:41	2	don	k	\N	1111	1111	dPj2V24wSnmSvKpRrjPEj5:APA91bEUEMLI4bbl_zTNqJf3jhUMn3N9CdDlNxE4LKzrKZOJuif_h3FBjMsthF2YVbXsncyFphzZnew_wapKQkPbA9M8zElf_Al8J1wYAtqaKkfEzIsHmeIJv1LwXy9uwczI-eNr5E17	android	\N	\N	67eb682f83cfd7af	2023-08-04 08:34:41	2023-08-04 08:34:41
19	sahla nissar	sahla5@gmail.com	971	23246646464	0	1	1	$2y$10$4fj1eb6kuIPhx6szh8.Rxe0rdwV2Regnsnb3ZzME7vDDIhqL/j8UO	2023-08-04 08:46:33	2	sahla	nissar	\N	1111	1111	dPj2V24wSnmSvKpRrjPEj5:APA91bEUEMLI4bbl_zTNqJf3jhUMn3N9CdDlNxE4LKzrKZOJuif_h3FBjMsthF2YVbXsncyFphzZnew_wapKQkPbA9M8zElf_Al8J1wYAtqaKkfEzIsHmeIJv1LwXy9uwczI-eNr5E17	android	\N	\N	67eb682f83cfd7af	2023-08-04 08:46:33	2023-08-04 08:46:33
20	sahla nissar	sahla4@gmail.com	971	9898989898	0	1	1	$2y$10$wq8liEnZbYkQUQQpk1mXeO.1UwOrsgQXTlqcudY0xLA5cCNw8fqvS	2023-08-04 09:09:54	2	sahla	nissar	\N	1111	1111	dPj2V24wSnmSvKpRrjPEj5:APA91bEUEMLI4bbl_zTNqJf3jhUMn3N9CdDlNxE4LKzrKZOJuif_h3FBjMsthF2YVbXsncyFphzZnew_wapKQkPbA9M8zElf_Al8J1wYAtqaKkfEzIsHmeIJv1LwXy9uwczI-eNr5E17	android	\N	\N	67eb682f83cfd7af	2023-08-04 09:09:54	2023-08-04 09:09:54
21	Sam Mendes	sam123@gmail.com	971	9464646464	0	1	1	$2y$10$mgkAFpKD6O8gTBkMC8Q/1.hOEOWUKndV/TyfygY7TZaR3IRNzxrvm	2023-08-05 10:56:56	2	Sam	Mendes	\N	1111	1111	cTjE4IU2RIe4iVVw2DYPf3:APA91bEswMOCYwaT8ETH8EzbBoDp0AYXplxiNyWZve3Ea-a_h8tX0_H0VWDBDHwqQGdIQIKpe2lF9zV-FEj03Bq16cb7S2cIKDpGGtpTkyvHTkhkIUH_J9ml2gpZyAvRtFsIA_oulhwm	android	\N	\N	f95b7915cc34bc56	2023-08-05 10:56:56	2023-08-05 10:56:56
22	aamir anwar	aamir14@gmail.com	971	1231231	0	1	1	$2y$10$eFvAJf5IBXbUJ3c5phPDRe2PnYizPjVPDAHIoZ64ar7Qv3LFkNMZ.	2023-08-05 13:35:50	2	aamir	anwar	\N	1111	1111	website	website	\N	\N	\N	2023-08-05 13:35:50	2023-08-05 13:35:50
23	aamir anwar	aamir44@admin.com	971	05640050909	0	1	1	$2y$10$yUGKbrxU6ztNhSZbB8q8pujXF5FFRoY8tW0hIJ4UmvxQxOUC1KhQa	2023-08-08 04:31:19	2	aamir	anwar	\N	1111	1111	website	website	\N	\N	\N	2023-08-08 04:31:19	2023-08-08 04:31:19
\.


--
-- Data for Name: user_address; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_address (id, user_id, street, location, country_id, state_id, city_id, address_type, status, is_default, created_at, updated_at, land_mark, building, latitude, longitude, apartment) FROM stdin;
9	52	S1	1600 Amphitheatre Pkwy, Mountain View, CA 94043, USA,	0	0	0	Home	1	1	2023-06-03 11:56:27	2023-06-03 11:56:31	Near temple	B1			A1
26	75	test	22 60 Street - Al Quoz - Al Quoz 2 - Dubai - United Arab Emirates,	0	0	0	good	1	1	2023-07-28 20:24:45	2023-07-28 20:24:50	\N	test	25.151667113903844	55.26617143303156	test
19	71	hs	19 60 Street - Al Quoz - Al Quoz 2 - Dubai - United Arab Emirates,	0	0	0	hd	1	0	2023-07-21 13:41:51	2023-07-21 13:43:01	hd	sb	25.151631909380786	55.26625894010067	jd
20	71	vd	19 60 Street - Al Quoz - Al Quoz 2 - Dubai - United Arab Emirates,	0	0	0	vddv	1	1	2023-07-21 13:42:41	2023-07-21 13:43:01	\N	vdf	25.151627964045648	55.26625256985426	fbf
1	11	S14	Calicut Airport	0	0	0	Work	0	1	2023-06-01 05:40:11	2023-07-26 13:05:47	Calicut Airport Junction	B13			A12
10	53	S1	1600 Amphitheatre Pkwy, Mountain View, CA 94043, USA,	0	0	0	Home	1	0	2023-06-03 11:59:51	2023-06-03 12:00:42	near temple	B1			A1
11	53	S2	1600 Amphitheatre Pkwy, Mountain View, CA 94043, USA,	0	0	0	Work	1	1	2023-06-03 12:00:17	2023-06-03 12:00:42	near temple	B2			A2
3	2	S1	Calicut Airport	0	0	0	Home	0	0	2023-06-02 04:48:27	2023-06-06 06:26:10	\N	B1			A1
2	2	S14	Calicut Airport	0	0	0	Work	0	0	2023-06-02 04:48:16	2023-06-06 06:26:10	Calicut Airport Junction	B13			A12
4	2	S1	Calicut Airport	0	0	0	Home	0	0	2023-06-02 07:01:01	2023-06-06 06:26:10	\N	B1			A1
6	2	s2	1600 Amphitheatre Pkwy, Mountain View, CA 94043, USA,	0	0	0	Home	1	0	2023-06-02 07:26:14	2023-06-06 06:26:10	near temple	b2			a2
5	2	S1	1600 Amphitheatre Pkwy, Mountain View, CA 94043, USA,	0	0	0	Home	1	0	2023-06-02 07:01:09	2023-06-06 06:26:10	\N	B1			A1
13	2	S1	Calicut Airport	0	0	0	Home	1	1	2023-06-06 06:26:10	2023-06-06 06:26:10	\N	B1			A1
15	59	Basanti Road	5PM8+2HX, Kalidanga, West Bengal 743312, India,	0	0	0	Test	1	0	2023-06-12 09:22:34	2023-06-17 09:17:35	\N	Test	22.182740090096743	88.71653851121664	0125
16	59	test	5PW8+VW, Radhaballavpur, West Bengal 743312, India,	0	0	0	Home	1	1	2023-06-17 09:17:32	2023-06-17 09:17:35	\N	05	22.196662930487722	88.71657572686672	025n
12	54	S1	364, Sector 7 Rd, Urban Estate, Ratgal, Sector 7, Kurukshetra, Haryana 136118, India,	0	0	0	Home	0	0	2023-06-05 08:53:26	2023-07-26 13:15:58	near temple	B1			A1
21	54	s	CB 1/10, Desh Bandhu Nagar, Baguiati, Kolkata, West Bengal 700059, India,	0	0	0	Home	0	0	2023-07-26 13:13:31	2023-07-26 13:15:58	near temple	b	22.613632356781142	88.42678751796485	a
22	54	s	CB 1/10, Desh Bandhu Nagar, Baguiati, Kolkata, West Bengal 700059, India,	0	0	0	Home	0	0	2023-07-26 13:13:54	2023-07-26 13:15:58	near temple	b	22.613629880783684	88.42678651213646	a
14	54	S3	364, Sector 7 Rd, Urban Estate, Ratgal, Sector 7, Kurukshetra, Haryana 136118, India,	0	0	0	Work	0	0	2023-06-06 14:30:31	2023-07-26 13:15:58	near temple	B3	29.967595886039916	76.87320973724127	A3
17	64	S1	1197, Sector 7 Rd, Urban Estate, Ratgal, Sector 7, Kurukshetra, Haryana 136118, India,	0	0	0	Home	1	1	2023-06-21 10:46:13	2023-06-21 10:46:13	near temple	B1	29.96757206893978	76.87327310442924	A1
23	54	s3	CB 1/10, Desh Bandhu Nagar, Baguiati, Kolkata, West Bengal 700059, India,	0	0	0	Home	0	0	2023-07-26 13:14:35	2023-08-05 15:32:55	near temple	b2	22.613635451777924	88.4267895296216	a1
18	66	St4	M74F+R55 R-park, Nilore, Islamabad, Islamabad Capital Territory, Pakistan,	0	0	0	Home	1	1	2023-07-18 07:40:36	2023-07-18 07:40:36	\N	23	33.65783789022819	73.27312398701906	12
7	49	c1	402, Sector 7 Rd, Urban Estate, Ratgal, Sector 7, Kurukshetra, Haryana 136118, India,	0	0	0	Home	1	1	2023-06-02 08:07:30	2023-06-02 08:07:34	near temple	b1			a1
8	51	S1	1600 Amphitheatre Pkwy, Mountain View, CA 94043, USA,	0	0	0	Home	1	1	2023-06-03 11:48:58	2023-06-03 11:49:02	near temple	B1			A1
24	54	z	CB 1/10, Desh Bandhu Nagar, Baguiati, Kolkata, West Bengal 700059, India,	0	0	0	Work	0	1	2023-07-26 13:15:45	2023-07-26 13:16:05	near bazaar	y	22.61363607077727	88.42678885906935	x
25	54	s1	D-1/10A Budh Vihar Phase-1 delhi - 110086, Lodhi Colony, Sector 3, Rohini, New Delhi, Delhi, 110008, India,	0	0	0	Work	1	0	2023-07-28 08:05:04	2023-07-28 08:05:04	\N	b1	28.704059203840494	77.10249032825232	a1
28	76	test	Al Manara Tower, 1605, 16th Floor, Business Bay, Post Box 118587 - الخليج التجاري - دبي - United Arab Emirates,	0	0	0	test	0	0	2023-08-03 07:12:23	2023-08-03 07:14:32	test	test	25.184235138595636	55.259998328983784	test
27	76	cddc	Al Manara Tower, 1605, 16th Floor, Business Bay, Post Box 118587 - الخليج التجاري - دبي - United Arab Emirates,	0	0	0	feec	0	0	2023-08-03 07:05:56	2023-08-03 07:14:32	xxv	vddv	25.18423574540799	55.25999866425991	5555
30	76	heloo2	Al Manara Tower, 1605, 16th Floor, Business Bay, Post Box 118587 - الخليج التجاري - دبي - United Arab Emirates,	0	0	0	testing.	0	0	2023-08-03 07:13:41	2023-08-03 07:14:32	demo	hello	25.1842354420018	55.25999799370766	testing
42	89	ba	5 Japan Rd, Sector F DHA Phase 1, Rawalpindi, Islamabad Capital Territory 46000, Pakistan	0	0	0	c	1	0	2023-08-05 15:42:11	2023-08-05 15:56:13	\N	b	33.516050423588126	73.11080671888911	a
41	89	d	5 Japan Rd, Sector F DHA Phase 1, Rawalpindi, Islamabad Capital Territory 46000, Pakistan	0	0	0	cc	0	0	2023-08-05 15:39:40	2023-08-05 15:56:13	\N	r	33.516050423588126	73.11080671888911	r
40	89	c	5 Japan Rd, Sector F DHA Phase 1, Rawalpindi, Islamabad Capital Territory 46000, Pakistan	0	0	0	cc	0	0	2023-08-05 15:39:24	2023-08-05 15:56:13	\N	t	33.516050423588126	73.11080671888911	c
29	76	test	Al Manara Tower, 1605, 16th Floor, Business Bay, Post Box 118587 - الخليج التجاري - دبي - United Arab Emirates,	0	0	0	test	0	0	2023-08-03 07:13:12	2023-08-03 07:14:32	test	5700	25.184234228377093	55.259999334812164	demo
32	69	s	712 Street 32, Dhok Mai Nawab Phase 5 Bahria Town, Rawalpindi, Islamabad, Islamabad Capital Territory, Pakistan	0	0	0	office	1	1	2023-08-03 21:32:36	2023-08-07 04:21:18	l	b	33.516049302135514	73.11080753501768	a
34	82	test3	57M6+P6M - Marasi Dr - Business Bay - Dubai - United Arab Emirates	0	0	0	demo	0	0	2023-08-04 13:47:02	2023-08-04 13:52:13	\N	test1	25.18409559666888	55.260360330699505	test1
43	92	he	39695, Saudi Arabia	0	0	0	bzbz	1	0	2023-08-07 05:44:45	2023-08-07 05:44:45	he	he	25.15178242823602	55.26638287816773	ush
36	93	s	Bahria Heights 5, Expressway, Islamabad, Rawalpindi, Islamabad Capital Territory, Pakistan,	0	0	0	jaja	0	0	2023-08-05 15:34:54	2023-08-05 15:34:58	d	b	33.516397484355736	73.11084430664778	a
33	82	tesr	57M6+P6M - Marasi Dr - Business Bay - Dubai - United Arab Emirates	0	0	0	test	0	0	2023-08-04 12:32:28	2023-08-04 13:51:55	\N	tst	25.18398405835782	55.26031056795249	test
35	89	s	5 Japan Rd, Sector F DHA Phase 1, Rawalpindi, Islamabad Capital Territory 46000, Pakistan	0	0	0	home	0	0	2023-08-05 15:22:21	2023-08-05 15:56:13	\N	b	33.516050423588126	73.11080671888911	a
37	89	s	5 Japan Rd, Sector F DHA Phase 1, Rawalpindi, Islamabad Capital Territory 46000, Pakistan	0	0	0	home	0	0	2023-08-05 15:36:44	2023-08-05 15:56:13	\N	b	33.516050423588126	73.11080671888911	a
31	69	street	Bahria Heights 5, Expressway, Islamabad, Rawalpindi, Islamabad Capital Territory, Pakistan,	0	0	0	home	1	0	2023-08-03 20:31:35	2023-08-07 04:21:18	landmark	building	33.51639776388476	73.11084933578968	appartment
38	89	f	5 Japan Rd, Sector F DHA Phase 1, Rawalpindi, Islamabad Capital Territory 46000, Pakistan	0	0	0	v	0	0	2023-08-05 15:37:30	2023-08-05 15:56:13	gg	f	33.516050423588126	73.11080671888911	g
39	89	c	5 Japan Rd, Sector F DHA Phase 1, Rawalpindi, Islamabad Capital Territory 46000, Pakistan	0	0	0	cv	0	0	2023-08-05 15:37:53	2023-08-05 15:56:13	\N	r	33.516050423588126	73.11080671888911	f
\.


--
-- Data for Name: user_favorites; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_favorites (id, user_id, fav_user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: user_follows; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_follows (id, user_id, follow_user_id, created_at, updated_at, request_accept_status) FROM stdin;
\.


--
-- Data for Name: user_locations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_locations (id, user_id, lattitude, longitude, created_at, updated_at, location_name) FROM stdin;
\.


--
-- Data for Name: user_privileges; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_privileges (id, user_id, designation_id, privileges, status, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: user_profile_view_insights; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_profile_view_insights (id, viewed_user_id, viewed_profile_user_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: user_reports; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_reports (id, user_id, reported_user_id, reason, created_at, updated_at, problem_id) FROM stdin;
\.


--
-- Data for Name: user_vehicle; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_vehicle (id, vehicle_type, user_id, vehicle_front, vehicle_back, vehicle_registration, driving_license, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, dial_code, phone, phone_verified, password, email_verified_at, role, first_name, last_name, user_image, user_phone_otp, user_device_token, user_device_type, user_access_token, firebase_user_key, remember_token, created_at, updated_at, country_id, state_id, city_id, area, active, deleted, display_name, business_name, email_verified, user_email_otp, dob, vendor, store, previllege, about_me, verified, designation_id, is_private_profile, user_name, gender, website, wallet_amount, password_reset_code, password_reset_time, password_reset_otp, privacy_id, send_notification, mute_message, commission, public_business_info, facebook_url, instagram_url, linkedin_url, is_social, twitter_url, tiktok_url, user_type_id, activity_type_id, commercial_license, commercial_reg_no, associated_license, res_dial_code, res_phone, address, business_type_id, admin_commission_perc, residence_no, nationality, rating, rated_users, banner_image, hide_profile, temp_dial_code, temp_mobile) FROM stdin;
3	Hop	hope@admin.com	971	5474747455	1	$2y$10$MC5manwEKCB8u8z5UW9mvOUkfI9Jpt4361dNV7rzgXyiySs/OLNaK	\N	3			1683723426645b94a254a5e.jpg	\N	\N	\N	\N	\N	\N	2023-05-10 12:57:06	2023-08-07 07:51:28	229	1	1	0	1	0	\N	\N	1	\N	\N	0	0	0	\N	1	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
11	irfan p p	test@4.com	91	96330499574	1	$2y$10$weL0ZZLyC6QGVQGOo4griudS7KIND/cGYB4Llj4zW4HdCRKu0QaRu	2023-05-29 06:34:40	2	irfan	p p	\N	4665	fcm_token	android	90c30f3c83a9a2a11be864648407b67c531cdaf7a4ec0f3e12e1fa1b3e2a3de5	-NWaCoxyO4ya8a8Jd3v3	\N	2023-05-29 06:34:40	2023-06-03 05:52:01	0	0	0	0	1	0	\N	\N	1	8750	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
9	Test 1	test@2.com	91	9633049958	1	$2y$10$z1J2NznyjSK1j7/GX.dh7.O5g4hbfcrjJbkhfs2mZJUXX1lIme2G2	2023-05-29 04:47:43	2	Test	1	\N	7220	121212	ios	\N	-NW_pLO_Pn-s7hBMSwic	\N	2023-05-29 04:47:43	2023-05-29 04:47:44	0	0	0	0	1	0	\N	\N	1	7518	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
6	Irfan pkl	mippkl@gmail1.com__deleted_account6	\N	0__deleted_account6	0	$2y$10$1xtxNOm2pvJHcJezdXDFouJbgsOvsLAM7sivzPdfbKdw24he6P9j2	2023-05-27 08:27:28	2	Irfan pkl		\N	\N		android		-NWRJSrkXIgSwAleymov	\N	2023-05-27 08:27:28	2023-05-27 08:52:01	0	0	0	0	1	1	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
5	Test 1	test@1.com	91	9633049957	1	$2y$10$EtBo87g8Qc2Tlil2SiqeF.cVAMFUM5aT/OUYKrUz88NnAxkplYqg2	2023-05-27 08:22:58	2	\N	\N	16855838226477f7cede86c.png	1875	121212	android	\N	-NWRIQv0ynAw-GhYqbDI	\N	2023-05-27 08:22:58	2023-06-01 01:43:42	0	0	0	0	1	0	\N	\N	1	6609	\N	0	0	0	\N	0	\N	0	Test 1	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
19	Ajay Sharma	ajay@gmail.com	91	7445144541	1	$2y$10$qmHmSr9VhVEQ6C2NfnFlguRG2t.3t1sScefFhkx9ocD0ECXDBVIpC	2023-05-29 12:56:54	2	Ajay	Sharma	\N	6230	fcm_token	android	273dfbe7b18696c02e4f09c0fc27734f6af66c5a657e9d79d0c54d1d860c0966	-NWb_IzP_T-BskNS5uir	\N	2023-05-29 12:56:54	2023-05-31 11:47:33	0	0	0	0	1	0	\N	\N	1	7775	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	13baf15378299eb6079319ce4c763489422b3367850bf4e0171d36f5d2275959	2023-05-31 11:47:33	1339	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
13	hhgg ghfbb	gjhh@txg.com	91	+923126646515	1	$2y$10$pNds5Bf3RenrdtJmoNdxGOelqBmtVmPnOCjiarOy/ftdNHogSBoaa	2023-05-29 07:41:19	2	hhgg	ghfbb	\N	3087	121212	ios	0b0434528dc1cb18f201aa364a0bc1fc1b12e688655c59ca0301a7498dea1b4d	-NWaS4D9cOQ2j9K6Zz09	\N	2023-05-29 07:41:19	2023-05-29 07:41:19	0	0	0	0	1	0	\N	\N	1	8879	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
10	Test 1	test@3.com	91	96330499571	1	$2y$10$xBVY3hHpvQNr0Wwe.YF/IuaBiYGRmMFy4mDpj65dzAedXYAF7Ge1K	2023-05-29 06:32:48	2	Test	1	\N	8998	121212	android	4d1963ac30e82bad15a5b2c839e59a7018a91c42d96efedd7d07e10f06ed53fb	-NWaCOdbOlQrLVNXgG28	\N	2023-05-29 06:32:48	2023-05-29 06:32:49	0	0	0	0	1	0	\N	\N	1	7119	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
15	Sunil Sharma	sunil2@gmail.com	91	9633049888	1	$2y$10$yQKHoVPZZXa15arsmYZWL.kY/SS4oMy9hfGOwqmOdHE7mp4qyNxHW	2023-05-29 10:04:32	2	Sunil	Sharma	\N	5707	121212	android	601069990915966a3cf308e38910539d96c3a87a064f3eeff8af706dd9954cf6	-NWaxrHwNBvmKsTgyDcg	\N	2023-05-29 10:04:32	2023-05-29 10:04:33	0	0	0	0	1	0	\N	\N	1	2223	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
8	Mub Murtaza	mubashermurtaza@gmail.com__deleted_account8	91	923126646594__deleted_account8	1	$2y$10$uyFcqzJ6aVm3Izh1AmmCLuvwDEbP29zUSUG5UMaAQ98ai.UYFEo9e	2023-05-28 18:24:23	2	Mub	Murtaza	\N	2450		ios		-NWYafScGxm9FXCZT6of	\N	2023-05-28 18:24:23	2023-05-28 19:01:07	0	0	0	0	1	1	\N	\N	1	6110	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
18	Sunil Sharma	sunil4@gmail.com	91	9748451515	1	$2y$10$ikr2ShOVeEDIRSSX7xucqu4cBs8wuWUlijwyu3tIgsoYU8i9/U5x.	2023-05-29 12:54:25	2	Sunil	Sharma	\N	3142	fcm_token	android	0bfac7cd4604f0b8e476b3eaa8013ab0179ac611ead814e75db7cf1fd8c59931	-NWbZjepJgCUqZDhGOsg	\N	2023-05-29 12:54:25	2023-05-29 12:54:25	0	0	0	0	1	0	\N	\N	1	5301	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
1	Admin	admin@admin.com	971	112233445566778899	1	$2y$10$ebxVsVoI50ncAjuBWd.xkemjCy.lZIqcUlvb4DAbUHIXvzEnQRhnO	\N	1	\N	\N	\N	1182		\N	899779294ed27e280dee92be6c2c7ea218ec536c2e8ffe52edacc2858c80107d	-N_llphiQWFA-jtQhYak	\N	\N	2023-07-20 08:59:43	0	0	0	0	0	1	\N	\N	0	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
12	Test 1	test@dxb.com	91	9633049959	1	$2y$10$Dl.hKytNGAxdttCRY2kKB.tlhxyXNMQ0f1WksiH3rQEcpKkq/uc6S	2023-05-29 06:36:47	2	Test	1	\N	3551	121212	ios	8096d6cb04c106cdc906e9008b0362d5e5eb9df9c0d120f6c4f32c23d6afacb8	-NWaDJ-9taQnBQtzlCgL	\N	2023-05-29 06:36:47	2023-05-29 06:36:48	0	0	0	0	1	0	\N	\N	1	2095	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
2	Ryan J	ryan@test.com	1	-9595448	1	$2y$10$36O21NV56iBVYCTQfJwDiug9fPOxm1gCZXBZq26XqTZ9Thy5.dvR6	\N	2	Ryan	J	1685965896647dcc4871c49.png	\N	1111	\N	34d1070a8fee16b2b601e3552872fa5ae1a47cbce4f94a9809d49634fa15aa58	-NVr5h_HV5ED80dFg171	\N	2023-05-10 00:31:53	2023-06-22 10:55:08	0	0	0	0	1	0	\N	\N	0	\N	\N	0	0	0	\N	0	\N	0	Ryan	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
14	Irfan pkl	mippkl@gmail1.com	\N	0	0	$2y$10$hmsLqy.jEms8Hk3Zi1v8c.7nYn/SSuFEOsWdHM/KBWpGyz0D2Q8pG	2023-05-29 09:24:19	2	Irfan pkl		\N	\N	fE6cQAV9SneFIN7sfKNUQP:APA91bG2wQjtWJ6yooAnS04Ftsuq28Gfftsjn3FnaC0u7JeXC7ooFBVeDu9WzxKsio0U4LRqlHK4Hkn42gAiuptL8UkGo70Ale4eVLW_mQyUcyvyKJVlF89TMEwVuneZJJmzm0_0wdyD	ios	be50fa177edaa667473b96bb39dff940e22834a58abfaea44be4ebf703d0b934	-NWaoe8yxPW5bIvh-rdP	\N	2023-05-29 09:24:19	2023-05-29 11:05:36	0	0	0	0	1	0	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
4	Sady	sadiya@gmail.com	\N	123455	0	$2y$10$TJYeNh7k9SgaS/ceXwOBYuzBjapLS8Cm9tLGkghKiz6FOWususGNq	\N	1	Sadiya	Zehra	\N	\N	\N	\N	\N	\N	\N	2023-05-16 11:08:22	\N	0	0	0	0	0	1	\N	\N	0	\N	\N	0	0	0	\N	0	1	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
17	Sunil Sharma	sunil3@gmail.com	91	9633049881	1	$2y$10$ugSK.EDBoG/m5ApswN.mauGegwOuw8NozFKCq1eS24oRsGwhLuca2	2023-05-29 12:50:21	2	Sunil	Sharma	\N	6103	121212	android	c3bc2f86f58ef91d0d720fbddbf32d13ced1e1d4e242464e620634452b81bed0	-NWbYoERN-zGW8RaT68n	\N	2023-05-29 12:50:21	2023-05-29 12:50:22	0	0	0	0	1	0	\N	\N	1	3995	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
16	test	test@gmail.com	\N	0	0	$2y$10$0UoF.av60XojjEAwZfJVtejv9QXucV03WPLrnbhWZsZUypMqqOuBm	2023-05-29 11:47:39	2	test		\N	\N	54D74CFD-4E9E-4494-89BB-D7212B31A85F	ios	03170cbd3073e4458436caf5291fd643e5606706c8f615f900dfaf115557a966	-NWbKSjSnemZlUSaGvbk	\N	2023-05-29 11:47:39	2023-05-30 04:39:45	0	0	0	0	1	0	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
21	Sunil Sharma	sunil32@gmail.com	91	9633049883	1	$2y$10$coF9bdGGnP/FW/9b6AvGD.w8KjFO3.Cga3QB7/XrKhkp8BRtin4IK	2023-05-29 13:02:58	2	Sunil	Sharma	\N	2407	121212	android	b2c93025820d6bf9c0b7f17c843f3260b9c255783b7079aa7de9eac78e5829a6	-NWbagxLhdfu81S7Ac7F	\N	2023-05-29 13:02:58	2023-05-29 13:02:59	0	0	0	0	1	0	\N	\N	1	7874	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
22	Ajay Kumar	ajay21@gmail.com	971	74464949794	1	$2y$10$DtieWXPELEKKT9SWgQ2d9eoW0zFE2EkWbIFkMlU2UtsISulC/3fiC	2023-05-29 13:08:01	2	Ajay	Kumar	\N	9016	fcm_token	android	11ca8caca127bd863a369fe16a247eb427dd1d7b92881bc788a2ec9001435c81	-NWbbqwAzQgP7wdWVnU8	\N	2023-05-29 13:08:01	2023-05-29 13:08:02	0	0	0	0	1	0	\N	\N	1	8965	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
28	Test 1	test@16.com__deleted_account28	91	96330499594__deleted_account28	0	$2y$10$bwGZphokgUOlGGKG6lRv7OZyprNTY/VG5kGBAxFSOuahUEzKSY3bq	2023-05-31 05:56:20	2	Test	1	\N	6476		android		-NWkNDtVAto1aaHGLz35	\N	2023-05-31 05:56:20	2023-05-31 05:57:02	0	0	0	0	1	1	\N	\N	1	8880	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
26	Test 1	test@6.com	91	96330499545	1	$2y$10$wHRMlYbWgh/3rE7jiH64Te4DeIA3FqG.mp60et.NQhWQWmtioi7SS	2023-05-31 04:02:19	2	Test	1	\N	\N	121212	android	6661c1c47e2a915af732cfd2d265ba649190b94dec92b8a0fbcac94d682dfa0d	-NWjy7lBkvpbcco-xOI4	\N	2023-05-31 04:02:19	2023-05-31 04:05:13	0	0	0	0	1	0	\N	\N	1	4842	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
27	ss sss	anilnavis@gmail.com	91	+9715456449	0	$2y$10$We5kq1RplW/V0INgTghvz.Ku8J4.Lfa86172KnUHumq5r3J/3XBSa	2023-05-31 04:30:18	2	ss	sss	\N	1063	121212	ios	9bb4ac4c70129b860c85d103a801067d9297db71f7b096ea21be3202963981f1	-NWk3XdidDR4rQ9hX9lT	\N	2023-05-31 04:30:18	2023-05-31 04:30:18	0	0	0	0	1	0	\N	\N	1	6520	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
29	Test 1	test@16.com	91	96330499594	0	$2y$10$zAtqXYoGI5XDJrInHBsg1uPsvbnCFk8P9Buw5H31cOK1p9fhppt7O	2023-05-31 05:57:47	2	Test	1	\N	1520	121212	android	8326e03eb60b6155b65f7466b227bcf9ba0eb28cc7a5a3200c8fde605eac604c	-NWkNZ5zcMglQ7jKp1cH	\N	2023-05-31 05:57:47	2023-05-31 05:57:47	0	0	0	0	1	0	\N	\N	1	1412	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
25	Test 2	test@5.com	91	96330499575	1	$2y$10$uV7DSsXiE9lJpYKMn3MjWeuBBLX/A4OLOFusn83jTCCcS2DCXCcSS	2023-05-30 05:52:45	2	Test	2	\N	2846	121212	android	4619b2f87905036461b772b2cef39b5c78f5222dfc2b8aef9c8e4de5cfa398f0	-NWfCobJPtyCqRl4T4j_	\N	2023-05-30 05:52:45	2023-05-30 06:42:32	0	0	0	0	1	0	\N	\N	1	9302	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	0b8b69e05ef820f82864378f9bee314cbbf6d8fa4c298781bca6be7dcf0c76a4	2023-05-30 06:42:32	1252	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
34	Test 1	mubasherdxb@gmail.com__deleted_account34	91	923347947917__deleted_account34	0	$2y$10$nGfJE2AarlvSQiK5TqifUuMXczDyQIAfuOJIWgKUo7B78QnzoisHe	2023-05-31 07:22:33	2	Test	1	\N	2536		ios		-NWkfxu9wZVZg1UjgmAP	\N	2023-05-31 07:22:33	2023-05-31 07:22:53	0	0	0	0	1	1	\N	\N	1	3939	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
20	Sunil Sharma	sunil31@gmail.com	91	9633049882	1	$2y$10$DOcU4OYV5B2CtwTgoszaQ.bW7RT1YsB/hB0Oryi7MQUhg8IAbOoZm	2023-05-29 13:01:25	2	Sunil	Sharma	\N	\N	121212	android	9c0c0fb2cce7051e4d66071a7d29db4da6c9527091641c9e095929ea766a86f0	-NWbaLOc8CeVkn64kGiS	\N	2023-05-29 13:01:26	2023-05-31 11:10:48	0	0	0	0	1	0	\N	\N	1	1480	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
32	Test 1	mubasherdxb@gmail.com__deleted_account32	91	923347947917__deleted_account32	0	$2y$10$FjvfNtCCuemdXK9yZBpyvuETTLfh2HpA7.rdZ7AGNrXizUYgoHcVG	2023-05-31 06:19:56	2	Test	1	\N	8376		ios		-NWkScf49AX8bJSKmx0I	\N	2023-05-31 06:19:56	2023-05-31 06:20:16	0	0	0	0	1	1	\N	\N	1	1465	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
30	Test 1	mubasherdxb@gmail.com__deleted_account30	91	923347947917__deleted_account30	0	$2y$10$bYs3owKv805zlj4IQUjNZOsDGHu9LVw8Jesr5VPkTeIxcIMv3Ic3q	2023-05-31 06:05:37	2	Test	1	\N	1674		ios		-NWkPLpiUZFN9rwNqTnR	\N	2023-05-31 06:05:37	2023-05-31 06:05:55	0	0	0	0	1	1	\N	\N	1	4887	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
31	Test 1	mubasherdxb@gmail.com__deleted_account31	91	923347947917__deleted_account31	0	$2y$10$JmZGalRUmkLaszE1S60Ae.Iqq1YbxE5mx8i8MaNK8.X8gU/EQBV3u	2023-05-31 06:06:03	2	Test	1	\N	2342		ios		-NWkPSB_au6cGtJ23NWh	\N	2023-05-31 06:06:03	2023-05-31 06:08:17	0	0	0	0	1	1	\N	\N	1	2012	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
35	mihh bhv	mubasherdxb@hotmail.com__deleted_account35	91	+923347947917__deleted_account35	0	$2y$10$XTJ88sXytZpM129gq1sPN.QBsRpDPAYdKtMgiSzwhOMXIrsI4JuVq	2023-05-31 07:29:10	2	mihh	bhv	\N	1094		ios		-NWkhTocmVeEMPsDhiPX	\N	2023-05-31 07:29:10	2023-05-31 07:30:23	0	0	0	0	1	1	\N	\N	1	7087	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
33	mub mut	mubasherdxb@hotmail.com__deleted_account33	91	+923347947917__deleted_account33	0	$2y$10$lhyiwD1hNeYOqEJF80mPzOdAR7ABbQ/Bqi0R3tE0IDwogaeYyqYLG	2023-05-31 07:01:19	2	mub	mut	\N	1213		ios		-NWkb5l56F6WGbsPAzky	\N	2023-05-31 07:01:19	2023-05-31 07:28:58	0	0	0	0	1	1	\N	\N	1	2614	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
36	mug gvb	mubasherdxb@hotmail.com__deleted_account36	91	+923347947917__deleted_account36	0	$2y$10$.KoRe13CahH4gjl7qMMgvugqgL9Pl45KUqUmtr6Av5QDvEXEGQm6m	2023-05-31 07:34:10	2	mug	gvb	\N	9415		ios		-NWkic-tUgZCuImbJvgy	\N	2023-05-31 07:34:10	2023-05-31 07:36:36	0	0	0	0	1	1	\N	\N	1	8486	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
37	mub vhvh	mubasherdxb@hotmail.com__deleted_account37	91	+923347947917__deleted_account37	0	$2y$10$HT5UGKCcztGx4Q2aWabWau5hwCfPFMQwMASXvaLy7jsRoRmC2AS0C	2023-05-31 07:39:56	2	mub	vhvh	\N	9732		ios		-NWkjwbHwsFHM2RrS74L	\N	2023-05-31 07:39:56	2023-05-31 07:51:16	0	0	0	0	1	1	\N	\N	1	8072	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
38	Test 1	mubasherdxb@gmail.com__deleted_account38	91	923347947917__deleted_account38	1	$2y$10$XZOl.NARjRVzBKwFrXOzRO1e9586CS9qvUWOCwf4iqsG13Lt3PlRe	2023-05-31 07:51:29	2	Test	1	\N	\N		ios		-NWkm_jnoS7i1cGV4VcP	\N	2023-05-31 07:51:29	2023-05-31 07:53:05	0	0	0	0	1	1	\N	\N	1	4142	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
23	Irfan pkl	mippkl@gmail.com	\N	0	0	$2y$10$/W2j8TZzeKZe7a5bGrJmTOiSsbKXIdx.gb17fBG8Dr0ATBBLN.0wq	2023-05-30 01:40:29	2	Irfan pkl		\N	\N	1111	android	1fc26b67e605b37e1b6bb08d194db3cbbd3f35906e9027261ac094994b0cd8cb	-NWeJ4HZJN5uqVwEh9tl	\N	2023-05-30 01:40:29	2023-05-31 09:01:34	0	0	0	0	1	0	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	426308be8d228db67794394e4b8e597a166863847e4304c70c2fc1fa45cd9bc0	2023-05-31 09:01:34	5672	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
44	Sunil Sharma	sunil23@gmail.com	971	977874784	1	$2y$10$mcffC4Ow/O7rh7Firm22u.3C5NiOESQ888ZgsKKSVsNF/tojyeZpW	2023-05-31 11:29:43	2	Sunil	Sharma	\N	\N	fcm_token	android	2166ec9fac7b84b0d9c28f461df0cb87a00c4f02bb3e2b2d0b2190645d662080	-NWlZXTXX6dLNVAYXa4_	\N	2023-05-31 11:29:43	2023-05-31 11:29:51	0	0	0	0	0	1	\N	\N	1	7186	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
47	hhvh ghvb	mubashermurtaza@gmail.com	91	+923347947912	1	$2y$10$R0Z9H.nsYkc609C3/CFMbu4c.7UIEGa777ST43vP3abfP6PWe8gdC	2023-06-01 15:04:26	2	hhvh	ghvb	\N	\N	121212	ios	86d1809021726813f7408d6f9129ecbe2345c7f8ea81254c60d667a6d7a2bd0a	-NWrUGTNBhY7tX2N9us_	\N	2023-06-01 15:04:26	2023-06-01 15:04:35	0	0	0	0	1	0	\N	\N	1	2020	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
43	Sunil Sharma	sunil22@gmail.com	971	744848444	0	$2y$10$.fZ.0Fvt9eUvvIdbTzyyJuWHbAZUZsPbJqrxdHvk1WnARC10yry/C	2023-05-31 11:27:55	2	Sunil	Sharma	\N	3732	fcm_token	android	81ade3b5769428e5f2d3965f8b9d7ca55b0373ead720506f530ebcac9c238828	-NWlZ72n7H_5tc9nW3RQ	\N	2023-05-31 11:27:55	2023-05-31 11:27:55	0	0	0	0	0	0	\N	\N	1	2933	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
48	Ryan J	sunil33@gmail.com	971	754477777	1	$2y$10$mU5Na1GEqjJgkB5Jwo3v/..6Q6p1OOELXLSSpm6gUZb/hpd7v01bO	2023-06-02 07:32:53	2	Ryan	J	\N	\N		android	029b78c0b93c8d310282cbfc3b4b94a194a31d01ff0effe6bf8e4086476bdebe	-NWv0VfB7ELV5sU0AQ7m	\N	2023-06-02 07:32:53	2023-06-03 14:37:59	0	0	0	0	1	0	\N	\N	1	5048	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
39	Test 1	mubasherdxb@gmail.com	91	923347947917	1	$2y$10$r0ZqwEheElxPmOpXb0L7h.kDqibsHwb.iU1f5IVvX04gjgFXX69gu	2023-05-31 07:53:12	2	Test	1	\N	\N	1111	ios	c0f3657485794bee07d31ba0bdd602227600bad43076c5cbe5eb050c059869de	-NWkmypr4ppnl8iOnbBg	\N	2023-05-31 07:53:12	2023-05-31 09:46:34	0	0	0	0	1	0	\N	\N	1	6439	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	44bdf9cb9bff8b377b8907e847bc1a8fb751496d775e41546a2339c74b98b650	2023-05-31 09:46:34	9233	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
41	muhsingafoor	muhsindxba@hotmail.com	\N	123455	0	$2y$10$5kVCXFHJKc8.5Ff5y9CxauLbLVdAhkGHhyxdP98UUaAfjOkJ3klsG	\N	1	Muhsin	Gafoor	\N	\N	\N	\N	\N	\N	\N	2023-05-31 09:57:49	\N	0	0	0	0	1	0	\N	\N	0	\N	\N	0	0	0	\N	0	1	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
42	Sunil Sharma	aunil21@gmail.com	971	9484877444	0	$2y$10$qGWsE0JOD0t7wILChYew9.q4gb7eh1vmn89JbjVgYwqV32t.SCT.e	2023-05-31 11:08:25	2	Sunil	Sharma	\N	2479	fcm_token	android	a5ce0545fb6a5eddfbecbe3b6b45b25476da69b2891f542fc5c05f7002a9b552	-NWlUebYY6_KJOa3he0L	\N	2023-05-31 11:08:26	2023-05-31 11:08:26	0	0	0	0	1	0	\N	\N	1	5915	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
45	Ajay Sharma	ajay99@gmail.com	971	9484744444	1	$2y$10$Q1/xEvq0JE6gH2ANIb3hiu6T1sScBWdMllNi6j3b0aROyI0BgR6SS	2023-05-31 12:49:50	2	Ajay	Sharma	\N	\N	fcm_token	android	2888391c452b0fae48f08ba402e7facf2c69d9a84b9683c528decb3a6080bd24	-NWlqrymPfNc52sl0k1N	\N	2023-05-31 12:49:50	2023-05-31 12:50:05	0	0	0	0	1	0	\N	\N	1	6527	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
49	Sunil Sharma	sunil34@gmail.com	971	946464631	1	$2y$10$85EHuCcspWuwqaKQdSbfTu1SLDYTmoY32OqG8a/dIUrFTV5lxeUmy	2023-06-02 08:04:30	2	Sunil	Sharma	\N	\N	fcm_token	android	073889678804c5b5b84d17f60ff80ee22043b3812659f936d0b2184643c17f2a	-NWv7ju-VGMdegWRDVSB	\N	2023-06-02 08:04:30	2023-06-02 08:04:36	0	0	0	0	1	0	\N	\N	1	3015	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
53	Sunil Sharma	sunil333@gmail.com	971	987444441	1	$2y$10$ccMDC5QyLSiQm88O5uThd.sqd4Aq3sxPkMljEIJ4E/02eyyHeRvLK	2023-06-03 11:59:21	2	Sunil	Sharma	\N	\N	cjNrY-C4R92EKiYv8GKehp:APA91bGJXF33ln1OjziS8vZtkzwBvOMwJFm01NY2djNyCQBrpUA561kGmLYhbaEiFsicEcvu0I79iOIkalZKQr56JReDUSMFvDB2K5lWihOEdtKBRP_nOXfqM3Qkm5HbuOQw6Serjyqs	android	faee15b887054966e052f89a7c04f0d1fa0e1c836ccbe51fb2124453ee0ed596	-NX074iPsF07i75nkXLT	\N	2023-06-03 11:59:21	2023-06-05 08:09:53	0	0	0	0	1	0	\N	\N	1	4753	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
51	Sunil Sharma	sunil111@gmail.com	971	74484474	1	$2y$10$9GTh8TumVegvkZOoGaPd2OqxjxwUQhWdAmhq9vLokdxchKXk6N1PS	2023-06-03 11:43:19	2	Sunil	Sharma	\N	\N		android	7f61267a397a40e8cc9489336b3e6e33f2a87c27a88a9e86917644e2ba5265eb	-NX03Q0ePZx5vrKkrqqR	\N	2023-06-03 11:43:19	2023-06-03 11:52:16	0	0	0	0	1	0	\N	\N	1	8026	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
40	bbc chvv	mubasherdxb@hotmail.com	91	+923347947917	1	$2y$10$jD1980LK3M3XgVG8Zh6YSeWfmWaElMGT6SM841iE4tuth20sRJ56G	2023-05-31 08:54:59	2	bbc	chvv	\N	\N	1111	ios	30cd84d63d7315e9ee35f795a988900208a392aa680d6849506610bd0b5a328e	-NWl074mnK07HuMOyzEs	\N	2023-05-31 08:54:59	2023-06-02 12:42:49	0	0	0	0	1	0	\N	\N	1	5485	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	c3b9543337410377bc01a1af620ebca18001ff3ab633efdea6f450541cd1f2ef	2023-05-31 09:51:06	9441	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
52	Sunil Sharma	sunil222@gmail.com	971	977448744	1	$2y$10$uGudXoHRnCfNcjZuTqXqBeDD2o5JfmrJ7hm.WfM/rJWnRtQaGGPo6	2023-06-03 11:52:45	2	Sunil	Sharma	\N	\N		android	ba1bc2a82beb21354d3813d937b9f9bbad77cfa2b687be92057488b4160aa6ce	-NX05_9IkNbzSmVa3uKB	\N	2023-06-03 11:52:45	2023-06-03 11:57:44	0	0	0	0	1	0	\N	\N	1	5029	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
46	AB	ab@gmail.com	\N	0	0	$2y$10$qiWiGnyYninp3itZVaFGwON1BopRbG22DQgugxSzj/sUV1cWfjnPu	2023-06-01 01:56:59	2	AB		\N	\N	fE6cQAV9SneFIN7sfKNUQP:APA91bG2wQjtWJ6yooAnS04Ftsuq28Gfftsjn3FnaC0u7JeXC7ooFBVeDu9WzxKsio0U4LRqlHK4Hkn42gAiuptL8UkGo70Ale4eVLW_mQyUcyvyKJVlF89TMEwVuneZJJmzm0_0wdyD	android	9ac7f69a9a3c1e25750d693b4d721cf32dfd996482af335844955c8a47c19576	-NWof1XNbm2ynPMOc0aO	\N	2023-06-01 01:56:59	2023-07-26 07:34:39	0	0	0	0	1	0	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
50	Suraj Sharma	anil@dxbusinessgroup.com	971	9464664545	1	$2y$10$YinpyplrWnHgWD68PJUDJOt6CuA2JZ6qrzYMjIgldr5P3oM3MJt7K	2023-06-02 08:50:22	2	Suraj	Sharma	\N	\N	abdhjef ekef kjwf wedfw	android	9aa0bf63d11f01e16557e54a200382374e4cd2e307f076c01e55d4936f8a73b6	-NWvIEhrvzQHONz_JUmH	\N	2023-06-02 08:50:22	2023-08-05 12:13:08	0	0	0	0	1	0	\N	\N	1	5337	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
55	Ayush Katyal	katyalayush32@gmail.com	971	848484754	1	$2y$10$RT4vM1dlLKW7Qko7EWicfuocyDqpFzH2IW6BInUHRDxoftoO6rtQS	2023-06-05 12:55:51	2	Ayush Katyal		\N	\N		f95b7915cc34bc56	c3ab1ffd68843be9646ab87e6eca40d0b4ebf77686b1bf51244c8bbdd710ccaf	-NXAcBrrfosiLE7ebKBN	\N	2023-06-05 12:55:51	2023-08-04 10:27:17	0	0	0	0	1	0	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0	971	848484754
56	Test 1	test@61.com	91	963304995761	0	$2y$10$PxeJEELzRg8NzxgXJZsB0e6yv.9yv0yeierYOPrtDR.PvJkoezthm	2023-06-06 05:34:27	2	Test	1	\N	1872	121212	android	188edd224d7752919ba298762c2b764936e55994dda53af872731f6770f9bf01	-NXEBks-4o9t7vV2hWRR	\N	2023-06-06 05:34:27	2023-06-06 05:34:27	0	0	0	0	1	0	\N	\N	1	9184	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
57	Test 1	text2irfan@gmail.com	91	963304995763	0	$2y$10$fJ1t.yI2ANxQZn/UpqTbzOof1gc2rc.iHvoD35Ee0LfKmlATvzAaO	2023-06-06 05:34:52	2	Test	1	\N	2033	121212	android	e2543b44504828047493bd6c04551b1d8e9162767f248b6dcf9cb21cd1ba9732	-NXEBqwM1cwxmZv0mN4k	\N	2023-06-06 05:34:52	2023-06-06 05:34:52	0	0	0	0	1	0	\N	\N	1	4338	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
58	heud hehd	g@g.com	91	+971546464643	1	$2y$10$CbauEqoiH8ocz34zAwodsu1v0UNi4xXVYyhnY/.FO7i3EF7ucBZD2	2023-06-06 12:00:09	2	heud	hehd	\N	\N	121212	ios	ec7df4bf90fdb616b8a843f537e27ec62cbe39cdea9e4a110b4835ab1214b83e	-NXF_1rBtPzRozOLsj_r	\N	2023-06-06 12:00:09	2023-06-06 12:00:15	0	0	0	0	1	0	\N	\N	1	8620	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
60	Usman Ali	usmanali10455@gmail.com	91	+971123123	1	$2y$10$Rx3MhcdSDshp8I1bh/ujv.FFvttFjUD2j9vSEe0FpabvMZYaaZLJK	2023-06-14 13:28:32	2	Usman	Ali	\N	\N	121212	ios	ca7ee629522efa965e1f2299b71adacb85206d0d1e818d12590ad3a6a168fb1c	-NXu4zavs88pbg4zjmrI	\N	2023-06-14 13:28:33	2023-06-14 13:28:43	0	0	0	0	1	0	\N	\N	1	4782	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
66	Fahad Ahmed	fahada@gmail.com	971	123698745	1	$2y$10$xPEbbfk7/gJ9Llq2Nyt.duRRjzxzSJfGwcdRWzsMG/V0OkBiDyE6G	2023-07-18 07:30:55	2	Fahad	Ahmed	168966586964b6414d54367.jpg	\N	d-Qo9_heQtCZ1mdxCZZy5t:APA91bFVSYD7Wg9DEPefbwKoVyMjhXcmJNe66v9CWQA5YumL9GBXYPs0qxSviIqWwpEu2nfGvlbaEjiAL81u34yCk6xmLKPG5vYJZvjbBVubwhYXX1OnVMG-HGxPtEBg-VU6hur2x9pP	android	76620c1dec1e3c492d4681d6896b34529d0ffa32e540fd6cc4ea0cf00963fd19	-N_buBQuRFEANsmxf4ag	\N	2023-07-18 07:30:55	2023-07-18 07:37:49	0	0	0	0	1	0	\N	\N	1	5432	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
61	us us	us@u.co	91	+9711231234	1	$2y$10$.n3j3XywaiE/EZ3PYCcs5ukotpdSsOz6MquU2Z4jTYto2otGgJR8S	2023-06-14 14:24:21	2	us	us	\N	\N	1111	ios	f7ff65224cc8bdc3b34476ceb06da2ae4908dcd245a24dd2f6a9ac08db625a6a	-NXuHlDVgkGvc5uOxzyX	\N	2023-06-14 14:24:22	2023-06-15 10:36:58	0	0	0	0	1	0	\N	\N	1	8510	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
62	usman ali	usm@u.co	91	+97112312345	1	$2y$10$stKQxxuyt0jS8Rw3Q.tNeuh2X8ISsljk.NDxap2MyaSoZ5H6jdYIa	2023-06-15 08:52:02	2	usman	ali	\N	\N	1111	ios	61041e8392d514970c443fe3f5633068b301c3662329aaf9e947a6bd329f0007	-NXyFHqUYEjQBjtI8dBp	\N	2023-06-15 08:52:02	2023-06-15 10:38:22	0	0	0	0	1	0	\N	\N	1	5419	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
65	Samay Sharma	samay123@gmail.com	971	946464644	1	$2y$10$W0PX/zdAWimWkWfwEOGy7uD.f1FsLiwsEMOwx/5lrUj.2n5fRc60u	2023-06-22 09:39:22	2	Samay	Sharma	\N	\N		android	6525262ba1d0de8bc5ad287d98abb166702aed3207ecadfc80299d84f36dd497	-NYXTFS_2tP3ZzIZEedq	\N	2023-06-22 09:39:22	2023-06-22 09:39:50	0	0	0	0	1	0	\N	\N	1	7455	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
63	anil navis	a@a.com	91	+971243434864	1	$2y$10$miv9rl13Kw51OUu3Yj4llOK9CIlqZy77Ti.UA5I.Ap/ZmvF9BGSly	2023-06-16 08:04:24	2	anil	navis	\N	\N	121212	ios	20bc007235b2933f84c580d511d5d6c4c8db4170f314e2c01de6e54697fb6ed9	-NY2Dz3J7eUahV-HPYRa	\N	2023-06-16 08:04:25	2023-06-16 08:04:31	0	0	0	0	1	0	\N	\N	1	8676	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
59	Srijaul haque Gazi	srijaul1@gmail.com	971	6296323804	1	$2y$10$8WIOkDd/LDASC3aJ/R7Ps.s9rJFxLgE4nrcFOZIQiFdfnqwDM1r62	2023-06-12 09:20:44	2	Srijaul haque	Gazi	1687149369648fdb397cf0b.jpg	\N	cnX5a7pPTkik4qUiaxTAik:APA91bGOp_YBJLWneLHM7Ku328SOFVk4sQNRpkvZnQ5HRrnyNRTbFHtyPNXDx-7fyzp9y_kWBV9lHLsFfxmwe843Xmr8xsAL0YllS1gpf8ANJ3BBPQw6qpSiOoka2vOnhDHRpLTrOX6q	android	d6010fef7cfa9086fb60448323060c7b8b92539af5aa985d2ad8d7ac80bcc115	-NXiu59viAtjgfK4fk8Q	\N	2023-06-12 09:20:44	2023-06-21 13:05:22	0	0	0	0	1	0	\N	\N	1	5828	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	14b69dcd68816ec6afa9314007d1c56a9a27c4071e48967e547a0e6ec6451618	2023-06-21 02:19:06	4167	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
64	Sameer Sharma	sameer123@gmail.com	971	9464684478	1	$2y$10$0dNS3c8zsy5y2lnqnrUm9eNYZLUAp2077t3FYt7u7unuJot/a3WMW	2023-06-21 10:45:20	2	Sameer	Sharma	\N	\N		android	b9572fabe94bba2fb1f8c1b1653e3ec19010c21636d360bb29d2d3c95646a8b4	-NYSYl44KNUlY8l389j-	\N	2023-06-21 10:45:20	2023-06-22 09:09:02	0	0	0	0	1	0	\N	\N	1	2309	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
67	Aamir .	aamir.dxbapps@gmail.com__deleted_account67	92	3928066329__deleted_account67	0	$2y$10$0clgPppHjtJRJXml4DGG6eo9tewMzQmaSvjBPBLJk90cAxw423N7e	2023-07-19 07:24:33	2	Aamir	.	\N	3765		postman		-N_h1K15-LGsQ2RJpPsU	\N	2023-07-19 07:24:33	2023-07-20 11:22:38	0	0	0	0	1	1	\N	\N	1	9335	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
68	Aamir .	aamir@gmail.com	92	3028066329	0	$2y$10$0B0BxkZ4sCVRl6OOzbCYr.dgzf8USFkJAYTHW2UICMoGIivbIQ2Mu	2023-07-19 08:10:49	2	Aamir	.	\N	1359	121212	postman	b1e5cc32b621f7e46975afed070d7384e3ed376d99217598d01319a4a1cc70c9	-N_hBukG2VJ2GdiEvdKz	\N	2023-07-19 08:10:49	2023-07-19 08:10:50	0	0	0	0	0	1	\N	\N	1	7793	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
70	Sunil Kumar	sunil1234@gmail.com	971	72727272772	1	$2y$10$6YJ0uxCfH1wSPUewJQPer.UE4t01qffsPgQ2/l/ENNxrzY8BWaUh2	2023-07-21 06:37:11	2	Sunil	Kumar	\N			\N	42f44942cb15fcfea55969dc10e99d06663a00f18afbf855664abc1c0ec81bee	-N_r9eT7hY2L09tVkcJ3	\N	2023-07-21 06:37:11	2023-07-21 06:38:35	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	4a86e4ddbb3f095964703a2f435a51962366d87c2bed8ee9826c139f7566b5bc	2023-07-21 06:37:31	1111	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
79	Aamir .	aamir1121@gmail.com	92	302806623	1	$2y$10$49Xl7eFQ2Rux1Z5B8.fX8uy2WhThE7GNrqw743aJnJozRtgv/9XXS	2023-08-01 15:29:09	2	Aamir	.	\N		\N	\N	56edb4dc66ef9bfe3c45946ee7aa13e0dcce3e3a11b019d26c5572ff0c74969e	-NalhuQ0Lh1G_xxazTNB	\N	2023-08-01 15:29:09	2023-08-01 15:29:10	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
73	Ayush Katyal	katyalayush@gmail.com	\N	0	0	$2y$10$ssXtEeANKEimHrb1nmw.Wu6U/r9psAJkdm4rHDx0E96nWuoeyB9Je	2023-07-26 10:41:48	2	Ayush Katyal		\N	\N		android	a0b5a142ffbc0b45bbc2180ba300b76efdf9ff55de19e486865c04eb85d61642	-NaGmaYMhC-H2MOFO9K9	\N	2023-07-26 10:41:48	2023-07-26 10:41:53	0	0	0	0	0	1	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
78	test test17	test18@gmail.com	971	845454544	1	$2y$10$9e4JGLZZpLA7mczaRUFvoOEsPniSsWe7kSr5.lYJ2ADJpYpgRQJNK	2023-07-31 16:53:50	2	test	test17	\N		\N	\N	8edb43ae79d8b16f529e89701f0c2702c54a0ea4c30f0300db5a2cab31620954	-Nagrh8SRWpbtWT2Q64U	\N	2023-07-31 16:53:50	2023-07-31 16:53:51	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
72	test test	test20@gmail.com	971	848488	1	$2y$10$5Px5KubkcJJmSmQmhjK5Fuwr34Vo6AtUrzmC9YpTBAj5dyTMpfCVW	2023-07-24 16:01:16	2	test	test	\N		\N	\N	bba700d07db9ad1fb88acf3423fb3a30025e66a21822fe4ed8fbef66d5e74088	-Na7cXfOtNUk8dHt2XoA	\N	2023-07-24 16:01:16	2023-07-24 16:01:16	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
71	sahla nissar	sahlanissar41@gmail.com	\N	0	0	$2y$10$JWgkxSf96xe6h0vLF02WLOgsiPwKguRQIZ592ahxXsMCliCbWhepC	2023-07-21 12:10:40	2	sahla nissar		\N	\N	fXFo4qMLQnimZRhJOxP4z7:APA91bFEJOsuHuo04W5JrZjXrPrjzMy-JgwjfkS5kFLZPzu2HSaS1EKYBuYVYEGsjE97ToY1VjNDeMnsPF6bpKU5e-2Afh54GJ2zt4Y7D0TWNTSMIO2RRSnJz63paO3Vb8dBi875650H	android	e2392892ce94a9c0b07ec55bd0c0e643c9683eb5caab9ffd289ba3ed1af1a45e	-N_sLzWxx5tPWDTV8mhY	\N	2023-07-21 12:10:40	2023-07-25 13:05:27	0	0	0	0	0	1	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	b3feb155012bff6f3431d1dfaf87281e00910c84902a217b138a95dcbc539a60	2023-07-25 13:03:52	1111	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
83	test	test1@gmail.com	\N	123455	0	$2y$10$KQxK3RdciMxOwEzQarzBdeCPJNQ0jkIZNBjSm6RgydBVeDojMBpzq	\N	1	test	test	\N	\N	\N	\N	\N	\N	\N	2023-08-03 13:20:32	\N	0	0	0	0	1	0	\N	\N	0	\N	\N	0	0	0	\N	0	4	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
75	sahla nissar	sahlanissar41@gmail.com	\N	0	0	$2y$10$H34urSw3xXjObPQ3OxKSQ.uxtG594SS3J6QW8oa7gxTL6sI.G785y	2023-07-26 11:21:28	2	sahla nissar		\N	\N		android	1ac22a9bb9744e325df3180b887c701461709a7cc07bfe4155360a2d5071cbe8	-NaGvfeuy1-xpd0e23t8	\N	2023-07-26 11:21:28	2023-08-01 05:39:43	0	0	0	0	0	1	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
80	hi abc	test97@gmail.com	971	84848484	1	$2y$10$fAthsYFVEBekJKt8lVjyke6gLZGQ6ppep2qEwp6yl2VlxjNIeNUjq	2023-08-01 15:34:28	2	hi	abc	\N			\N	97e5afde354c6ee00272ad04132dca1f12b66f540d3a2ba837417f61eb74b202	-Nalj7Gh6M4XZAHFYx2a	\N	2023-08-01 15:34:28	2023-08-01 15:38:50	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
81	zain test	test98@gmail.com	971	42135454	1	$2y$10$EwwUcg5Y1tTB9dIivVgES.F/dbMY3Ws9o351i5xvBYfNC3/KFUCQi	2023-08-01 15:40:10	2	zain	test	\N			\N	5ced3000eb92769dcc12f57a926e6018c3d7ab07008444457390e0956ed2bf07	-NalkQmUop1QtKRMUZEx	\N	2023-08-01 15:40:10	2023-08-03 19:45:35	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
84	mahima1	mahima@gmail.com	971	1122334455	0	$2y$10$nJIZxWKHWuwmbLEYNIPQteJX3rRn2Jb29MWLclXhU3Siamghdh6Ki	\N	2	\N	\N	169106958464cbac905a497.jpg	\N	\N	\N	\N	\N	\N	2023-08-03 13:33:04	2023-08-03 13:35:56	0	0	0	0	0	0	\N	\N	0	\N	\N	0	0	0	\N	0	\N	0	mahima1	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
82	sahla nissar	sahla9@gmail.com	971	22334646464	1	$2y$10$ZnX0mc1ypu..1o9dNounx.C.zrSawrcLqunn/7HJz.vom0LXgcdQu	2023-08-02 12:34:06	2	sahla	nissar	169106733164cba3c3990ca.jpg		abdhjef ekef kjwf wedfw	\N	6b395b48482d6d43753ec651b5efe69f94ae34d89a4ed0ec74e79418d05ed16b	-NaqEQqqWEq4gsbYK_hQ	\N	2023-08-02 12:34:06	2023-08-04 08:10:33	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
77	Jagdish Kumar	jagdish@gmail.com	971	949949494	1	$2y$10$.oBooeuGqqyPho0lo/xJKuGMqHuQVDxNZ0Fcj9SziyDGZPlENfYR.	2023-07-31 07:23:31	2	Jagdish	Kumar	\N			\N	1af49741355d94258decefdebbc34326fec5bbbe90ea8c643a787152f6a60389	-Naep9uWw64TvTr57NPn	\N	2023-07-31 07:23:31	2023-08-07 09:49:56	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	919890292d1fde6e8fa15bc0a118f5fcdc4d597ec630af7b3a0e5f7798d1a6fa	2023-08-07 09:49:56	1111	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
74	Ayush Katyal	katyalayush@gmail.com	\N	0	0	$2y$10$clxIEciSB//bfOfXbB4Hd.SLe6bOy7tZk/Pc1tkdq5M9vK0byRs.e	2023-07-26 10:43:34	2	Ayush Katyal		\N	\N		android	e3d8f88e34c176ee7140d820378efa47086ec7a975188e0150dcb36de3f35df6	-NaGn-UCgpADxJjCyGKx	\N	2023-07-26 10:43:34	2023-08-04 08:35:28	0	0	0	0	1	0	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
85	Mohan Kumar	mohan123@gmail.com	971	828272727	1	$2y$10$jgpVMjYkCo3imqRsYeMopemXkOdiK0kWlDALi1/aOCGq7.wkwbVGC	2023-08-03 13:53:05	2	Mohan	Kumar	\N			\N	4503a723796850c0160a2586a90feba14d48b85a2c16d7883757418bd8f41964	-Navf5ecAGyXnwXafIu_	\N	2023-08-03 13:53:05	2023-08-04 08:26:23	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
86	airin	airin@gmail.com	971	22334456	0	$2y$10$6ml9.EU9ZN6PGbSegUtrw.PRIsk4qHK0RZRnEHacWJZQVUMCvuQja	\N	2	\N	\N	169113777664ccb6f00c91e.jpeg	\N	\N	\N	\N	\N	\N	2023-08-04 08:29:36	\N	0	0	0	0	1	0	\N	\N	0	\N	\N	0	0	0	\N	0	\N	0	airin	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
87	sahla nissar	sahla5@gmail.com	971	23246646464	1	$2y$10$4fj1eb6kuIPhx6szh8.Rxe0rdwV2Regnsnb3ZzME7vDDIhqL/j8UO	2023-08-04 08:46:40	2	sahla	nissar	\N			\N	0b2691e079ff88da33b362162a6652cedeff55f8acd2dfa602c0ec25a006ce17	-NaziYg5fAQsgNrsC-9z	\N	2023-08-04 08:46:40	2023-08-04 08:54:50	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
88	sahla nissar	sahla4@gmail.com	971	9898989898	1	$2y$10$wq8liEnZbYkQUQQpk1mXeO.1UwOrsgQXTlqcudY0xLA5cCNw8fqvS	2023-08-04 09:09:58	2	sahla	nissar	\N		\N	\N	0c8bce1efec96e0719db370d9d47f9556c8a30409854b29506f14c800bb10478	-Naznt6JYseT5vljXp_d	\N	2023-08-04 09:09:58	2023-08-04 09:09:58	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
54	Sunil Sharma	sunil123@gmail.com	92	3028066321	1	$2y$10$SWVPWo9Q1LhlzbpzD3cUfecKMN.KMfjiT.Og1UcPVgA0kyJ3aUIQS	2023-06-05 08:52:30	2	Sunil	Sharma	169121867364cdf2f11e3d8.jpg	\N	abdhjef ekef kjwf wedfw	android	612fd315768a587d680f147bfa4c764d9e0216d209b59210aa26178141accc43	-NX9kVMywR0jcbPowv99	\N	2023-06-05 08:52:30	2023-08-07 22:56:07	0	0	0	0	1	0	\N	\N	1	3265	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	ef6ec878b61b760a535c403ed1beacebed5676dde16d3e8628b4d1e0893e0931	2023-06-12 10:19:48	4958	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0	92	3028066321
91	Sam Mendes	sam123@gmail.com	971	9464646464	1	$2y$10$mgkAFpKD6O8gTBkMC8Q/1.hOEOWUKndV/TyfygY7TZaR3IRNzxrvm	2023-08-05 10:56:59	2	Sam	Mendes	\N		1111	\N	eb34ce1095aa9bce9a9f8197509bdc8b09f2119b076c2b13697069b6bc597116	-Nb4Kya1sCa1mPt38IXg	\N	2023-08-05 10:56:59	2023-08-05 12:36:11	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
76	sahla nissar	sahla1@gmail.com	971	979797979797	1	$2y$10$ygXB/jcmhoqVp4mh4WLHouGTGJXPLTxA81AS44BLiwPFqKutH4qW.	2023-07-29 10:51:59	2	sahla	nissar	169114822564ccdfc1177c9.jpg		cGQt-WVYQqu0l87BLuf9Zt:APA91bHvNGjFdb7hJr9nZjtv9yeGh0Zw_CssOpQqwZSWezfIMCjP4P0-DNz5qE3SACUAaaq7DObj-E4DjBU7zRPUNgYKpt1w1tGca8JRl-B_TwYRXzkQNd9sE14BQcojkeR-ZE5F3YMK	\N	8715ee41d8b11c7734813a1629770ccdb877ed1151c6641d54e99a45e505742c	-NaWGh-aJMnjqpLZLy-9	\N	2023-07-29 10:51:59	2023-08-04 11:23:45	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
93	Hunain Ahmad.	hunainahmad12345@gmail.com	\N	0	0	$2y$10$PcleMVRFFbvwZNUTRgGpX.ZoNXyc7FaHP1t6rpS29ZJ5.UlxoeDei	2023-08-05 15:34:30	2	Hunain Ahmad.		\N	\N	e2aArsNAT8KxPWygu7GHpD:APA91bFhD6v7Vhm_7AMJjQ-Mn1gGOjFz2xmkDv2ONFGWdtTOFsosd6oBvO8yQajaQ8HYB4w2Bg47-mWv4QQcIh3TGIKYSEwmtOS8Loj_hB8uMNfyEVo11GXXZ6o7air2IBRS8tiE8_F9	android	594a2eb234f258e71850453a62d664a19b5f805384c0969ae0c17b8c82039d0c	-Nb5KUZAIonKwLLQGjaM	\N	2023-08-05 15:34:30	2023-08-05 15:34:30	0	0	0	0	1	0	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
69	Aamir .	aamir1@gmail.com	92	3028066320	1	$2y$10$r7VjsqdqCzhWg71oYNB97uq4PuM8.tTwSWETClFZ/oLJ8Cq2jNqFS	2023-07-20 11:35:52	2	Aamir	.	\N		website	\N	5d455f766f0b9987c702331487db5dd25746d01a95fa63e10fd2ba8fc02f415c	-N_n4R1BXGv2rOVxtStD	\N	2023-07-20 11:35:52	2023-08-08 04:30:03	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0		2023-08-08 04:29:39	0	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
90	Anil Navis	navisanil@gmail.com	\N	0	0	$2y$10$iaS8iqfAJzZqma7AU80PP.W.if0Q8AMdVMQBTJk0/HrSwkPD2QC9y	2023-08-05 04:58:21	2	Anil Navis		\N	\N	abdhjef ekef kjwf wedfw	iOS	7805457f3b1a9b7149738558788b989bc400a5999dfd81729b8ccb3908b4d0fd	-Nb32t7ye_F1pepT79oB	\N	2023-08-05 04:58:21	2023-08-05 04:58:22	0	0	0	0	1	0	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
89	Zain Falak	z.falak777@gmail.com	971	8454554	1	$2y$10$Mctyia8x/ZBr0FHKfcv5VeFGCY0aTvCLAptgEIA4wNqvXnVQ.I9sC	2023-08-04 16:12:06	2	Zain Falak		\N	\N		iOS	5e6fb97b9195e9403e1bc98045e2450feff49447990fc0db14caea51d19f6845	-Nb0JVicIFPYPlnAIwnz	\N	2023-08-04 16:12:06	2023-08-07 15:36:10	0	0	0	0	1	0	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0	971	8454554
94	aamir anwar	aamir44@admin.com	971	05640050909	1	$2y$10$yUGKbrxU6ztNhSZbB8q8pujXF5FFRoY8tW0hIJ4UmvxQxOUC1KhQa	2023-08-08 04:31:51	2	aamir	anwar	\N		\N	\N	f09c308f8803c9810efa016635818225932ecacae7d46a0efdfe76044509f33c	-NbIPa96882UaATdwvlp	\N	2023-08-08 04:31:51	2023-08-08 04:31:52	0	0	0	0	1	0	\N	\N	1		\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0		
92	sahla nissar	sahlanissar41@gmail.com	971	505484635	1	$2y$10$1CShBF4l2dCAJvoEMKEEAOUfnhHxpRiPDT24NEIutNIpMcBICIWE6	2023-08-05 13:29:38	2	sahla nissar		\N	\N	abdhjef ekef kjwf wedfw	android	f94918fe061d46a55ef6d84bddab6f676291dd7717bece023019c64adbcc0687	-Nb4suYyLBZ__CdPQ1LV	\N	2023-08-05 13:29:38	2023-08-07 07:42:51	0	0	0	0	1	0	\N	\N	1	\N	\N	0	0	0	\N	0	\N	0	\N	1	\N	0	\N	\N	\N	999999	1	0	\N	0	\N	\N	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	0	0	\N	0	971	505484635
\.


--
-- Data for Name: users_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users_role (id, role_name, created_at, updated_at) FROM stdin;
1	admin	2023-05-06 08:26:34	2023-05-06 08:26:34
2	users	2023-05-06 08:26:34	2023-05-06 08:26:34
3	vendors	2023-05-06 08:26:34	2023-05-06 08:26:34
\.


--
-- Data for Name: vendor_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vendor_details (id, homedelivery, logo, key_control, branches, company_name, company_brand, legal_staus, reg_date, trade_license, trade_license_expiry, vat_reg_number, vat_reg_expiry, address1, address2, street, state, city, area, zip, trade_license_doc, chamber_of_commerce_doc, share_certificate_doc, power_attorny_doc, vat_reg_doc, signed_agreement_doc, identy1_type, identy1_doc, identy2_type, identy2_doc, company_identy1_type, company_identy1_doc, company_identy2_type, company_identy2_doc, created_at, updated_at, industry_type, user_id, store_type) FROM stdin;
1	1	/uploads/company/645b94a25668c_1683723426.jpg	0	0	Hop	Hop	\N	2023-12-27 00:00:00	352525gby	2023-12-19 00:00:00	3525v34353	2023-12-27 00:00:00	downtown	downtown	mohammad bin rashid	1	1	0	000000	\N	\N	\N	\N	\N	\N	1	\N	1	\N	1	\N	1	\N	2023-05-10 12:57:06	2023-08-07 07:23:23	1	3	0
\.


--
-- Data for Name: vendor_holiday_dates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vendor_holiday_dates (id, vendor_id, date, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: vendor_service_timings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vendor_service_timings (id, service_id, vendor, sunday, sun_from, sun_to, monday, mon_from, mon_to, tuesday, tues_from, tues_to, wednesday, wed_from, wed_to, thursday, thurs_from, thurs_to, friday, fri_from, fri_to, saturday, sat_from, sat_to, created_at, updated_at) FROM stdin;
166	1	3	0	00:00	00:00	1	06:00	18:00	1	01:00	19:30	0	00:00	00:00	1	09:00	18:00	0	00:00	00:00	0	00:00	00:00	2023-08-07 07:51:28	2023-08-07 07:51:28
167	2	3	0	00:00	00:00	1	02:00	23:00	1	01:00	22:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	2023-08-07 07:51:28	2023-08-07 07:51:28
168	3	3	0	00:00	00:00	1	06:00	18:00	0	00:00	00:00	1	06:00	18:00	1	01:30	14:00	1	02:00	17:00	1	00:30	00:30	2023-08-07 07:51:28	2023-08-07 07:51:28
169	4	3	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	1	10:00	12:00	0	00:00	00:00	0	00:00	00:00	2023-08-07 07:51:28	2023-08-07 07:51:28
170	5	3	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	0	00:00	00:00	1	01:30	22:30	0	00:00	00:00	0	00:00	00:00	2023-08-07 07:51:28	2023-08-07 07:51:28
\.


--
-- Data for Name: videos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.videos (id, vendor_id, video, active, deleted, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: wallet_histories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wallet_histories (id, user_id, wallet_amount, pay_type, description, created_at, updated_at, pay_method) FROM stdin;
\.


--
-- Data for Name: wallet_payment_report; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wallet_payment_report (id, transaction_id, payment_status, user_id, ref_id, amount, method_type, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: websockets_statistics_entries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.websockets_statistics_entries (id, app_id, peak_connection_count, websocket_message_count, api_message_count, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: wholesale_order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wholesale_order_items (id, wholesale_order_id, menu_item_id, quantity, price, total_amount, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: wholesale_orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wholesale_orders (id, user_id, vendor_id, status_id, approved, order_number, total_quantity, total_amount, shipping_address, delivery_option, payment_method, created_at, updated_at, admin_commission) FROM stdin;
\.


--
-- Name: account_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.account_type_id_seq', 1, false);


--
-- Name: activity_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.activity_type_id_seq', 1, false);


--
-- Name: admin_designation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admin_designation_id_seq', 6, true);


--
-- Name: amount_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.amount_type_id_seq', 2, true);


--
-- Name: app_banners_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.app_banners_id_seq', 5, true);


--
-- Name: appointment_times_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.appointment_times_id_seq', 2, true);


--
-- Name: appointment_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.appointment_types_id_seq', 4, true);


--
-- Name: articles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.articles_id_seq', 3, true);


--
-- Name: attribute_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attribute_type_id_seq', 4, true);


--
-- Name: attribute_values_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attribute_values_id_seq', 1, false);


--
-- Name: attributes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attributes_id_seq', 1, false);


--
-- Name: bad_words_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bad_words_id_seq', 1, false);


--
-- Name: bank_code_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bank_code_types_id_seq', 3, true);


--
-- Name: bank_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bank_details_id_seq', 1, true);


--
-- Name: bank_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bank_id_seq', 1, false);


--
-- Name: block_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.block_users_id_seq', 1, false);


--
-- Name: brand_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.brand_id_seq', 13, true);


--
-- Name: breeds_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.breeds_id_seq', 226, true);


--
-- Name: cart_food_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cart_food_id_seq', 1, false);


--
-- Name: cart_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cart_id_seq', 175, true);


--
-- Name: category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.category_id_seq', 5, true);


--
-- Name: cities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cities_id_seq', 3, true);


--
-- Name: comment_likes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comment_likes_id_seq', 1, false);


--
-- Name: comment_taged_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comment_taged_users_id_seq', 1, false);


--
-- Name: contact_us_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.contact_us_id_seq', 3, true);


--
-- Name: contact_us_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.contact_us_settings_id_seq', 1, true);


--
-- Name: country_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.country_id_seq', 243, true);


--
-- Name: coupon_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.coupon_category_id_seq', 1, false);


--
-- Name: coupon_coupon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.coupon_coupon_id_seq', 2, true);


--
-- Name: coupon_histories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.coupon_histories_id_seq', 2, true);


--
-- Name: coupon_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.coupon_products_id_seq', 1, false);


--
-- Name: deligates_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.deligates_id_seq', 1, false);


--
-- Name: designations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.designations_id_seq', 1, false);


--
-- Name: doctor_calender_temps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.doctor_calender_temps_id_seq', 36, true);


--
-- Name: doctor_calenders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.doctor_calenders_id_seq', 24, true);


--
-- Name: doctors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.doctors_id_seq', 3, true);


--
-- Name: doggy_play_time_dates_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.doggy_play_time_dates_id_seq', 26, true);


--
-- Name: doggy_play_time_temp_bookings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.doggy_play_time_temp_bookings_id_seq', 21, true);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- Name: faq_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.faq_id_seq', 1, true);


--
-- Name: favourite_moda_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.favourite_moda_items_id_seq', 1, false);


--
-- Name: favourite_modas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.favourite_modas_id_seq', 1, false);


--
-- Name: feeding_schedules_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feeding_schedules_id_seq', 2, true);


--
-- Name: food_categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.food_categories_id_seq', 1, false);


--
-- Name: food_category_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.food_category_products_id_seq', 1, false);


--
-- Name: food_headings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.food_headings_id_seq', 1, false);


--
-- Name: food_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.food_items_id_seq', 1, false);


--
-- Name: food_menu_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.food_menu_products_id_seq', 1, false);


--
-- Name: food_product_combo_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.food_product_combo_items_id_seq', 1, false);


--
-- Name: food_product_combos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.food_product_combos_id_seq', 1, false);


--
-- Name: food_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.food_products_id_seq', 1, false);


--
-- Name: foods_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.foods_id_seq', 6, true);


--
-- Name: groomer_calender_temps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.groomer_calender_temps_id_seq', 13, true);


--
-- Name: groomer_calenders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.groomer_calenders_id_seq', 10, true);


--
-- Name: groomers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.groomers_id_seq', 2, true);


--
-- Name: grooming_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.grooming_types_id_seq', 3, true);


--
-- Name: hair_colors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.hair_colors_id_seq', 1, false);


--
-- Name: hash_tags_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.hash_tags_id_seq', 1, false);


--
-- Name: help_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.help_id_seq', 5, true);


--
-- Name: hide_posts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.hide_posts_id_seq', 1, false);


--
-- Name: hide_stories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.hide_stories_id_seq', 1, false);


--
-- Name: industry_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.industry_types_id_seq', 3, true);


--
-- Name: insurance_providers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.insurance_providers_id_seq', 1, false);


--
-- Name: menu_item_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menu_item_types_id_seq', 1, false);


--
-- Name: menu_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menu_items_id_seq', 1, false);


--
-- Name: menus_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menus_id_seq', 1, false);


--
-- Name: message_privacies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.message_privacies_id_seq', 1, false);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 292, true);


--
-- Name: moda_main_categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.moda_main_categories_id_seq', 6, true);


--
-- Name: moda_sub_categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.moda_sub_categories_id_seq', 1, false);


--
-- Name: mute_stories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.mute_stories_id_seq', 1, false);


--
-- Name: my_moda_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.my_moda_id_seq', 1, false);


--
-- Name: my_moda_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.my_moda_items_id_seq', 1, false);


--
-- Name: my_pets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.my_pets_id_seq', 28, true);


--
-- Name: my_pets_sharers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.my_pets_sharers_id_seq', 3, true);


--
-- Name: notifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.notifications_id_seq', 5, true);


--
-- Name: nottification_tracks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.nottification_tracks_id_seq', 1, false);


--
-- Name: order_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_products_id_seq', 99, true);


--
-- Name: order_status_histroys_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_status_histroys_id_seq', 1, false);


--
-- Name: orders_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_order_id_seq', 61, true);


--
-- Name: payment_report_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_report_id_seq', 123, true);


--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personal_access_tokens_id_seq', 488, true);


--
-- Name: photos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.photos_id_seq', 1, false);


--
-- Name: playtime_staffs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.playtime_staffs_id_seq', 1, true);


--
-- Name: post_comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.post_comments_id_seq', 1, false);


--
-- Name: post_files_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.post_files_id_seq', 1, false);


--
-- Name: post_likes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.post_likes_id_seq', 1, false);


--
-- Name: post_reports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.post_reports_id_seq', 1, false);


--
-- Name: post_saves_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.post_saves_id_seq', 1, false);


--
-- Name: post_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.post_users_id_seq', 1, false);


--
-- Name: post_view_insights_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.post_view_insights_id_seq', 1, false);


--
-- Name: posts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.posts_id_seq', 1, false);


--
-- Name: product_attribute_attribute_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_attribute_attribute_id_seq', 2, true);


--
-- Name: product_attribute_values_attribute_values_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_attribute_values_attribute_values_id_seq', 7, true);


--
-- Name: product_category_product_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_category_product_category_id_seq', 25, true);


--
-- Name: product_docs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_docs_id_seq', 1, false);


--
-- Name: product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_id_seq', 15, true);


--
-- Name: product_images_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_images_id_seq', 1, false);


--
-- Name: product_likes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_likes_id_seq', 55, true);


--
-- Name: product_selected_attribute_list_product_attribute_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_selected_attribute_list_product_attribute_id_seq', 18, true);


--
-- Name: product_selected_attributes_product_selected_attributes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_selected_attributes_product_selected_attributes_id_seq', 6, true);


--
-- Name: product_specifications_prod_spec_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_specifications_prod_spec_id_seq', 1, false);


--
-- Name: product_temp_image_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_temp_image_id_seq', 1, false);


--
-- Name: product_variations_product_variations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_variations_product_variations_id_seq', 6, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 1, false);


--
-- Name: profile_bios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.profile_bios_id_seq', 1, false);


--
-- Name: public_business_infos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.public_business_infos_id_seq', 1, false);


--
-- Name: room_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.room_types_id_seq', 2, true);


--
-- Name: service_foods_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.service_foods_id_seq', 12, true);


--
-- Name: service_pets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.service_pets_id_seq', 89, true);


--
-- Name: service_quotes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.service_quotes_id_seq', 100, true);


--
-- Name: service_request_images_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.service_request_images_id_seq', 1, false);


--
-- Name: service_request_status_descriptions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.service_request_status_descriptions_id_seq', 1, false);


--
-- Name: service_requests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.service_requests_id_seq', 1, false);


--
-- Name: services_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.services_id_seq', 6, true);


--
-- Name: settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.settings_id_seq', 1, true);


--
-- Name: skin_colors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.skin_colors_id_seq', 1, false);


--
-- Name: species_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.species_id_seq', 3, true);


--
-- Name: states_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.states_id_seq', 2, true);


--
-- Name: store_images_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.store_images_id_seq', 1, false);


--
-- Name: store_likes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.store_likes_id_seq', 1, false);


--
-- Name: store_managers_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.store_managers_types_id_seq', 1, false);


--
-- Name: store_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.store_type_id_seq', 1, false);


--
-- Name: stores_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.stores_id_seq', 1, false);


--
-- Name: stories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.stories_id_seq', 1, false);


--
-- Name: story_likes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.story_likes_id_seq', 1, false);


--
-- Name: story_mentions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.story_mentions_id_seq', 1, false);


--
-- Name: story_reports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.story_reports_id_seq', 1, false);


--
-- Name: story_views_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.story_views_id_seq', 1, false);


--
-- Name: temp_order_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.temp_order_products_id_seq', 177, true);


--
-- Name: temp_orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.temp_orders_id_seq', 102, true);


--
-- Name: temp_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.temp_users_id_seq', 23, true);


--
-- Name: user_address_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_address_id_seq', 43, true);


--
-- Name: user_favorites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_favorites_id_seq', 1, false);


--
-- Name: user_follows_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_follows_id_seq', 1, false);


--
-- Name: user_locations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_locations_id_seq', 1, false);


--
-- Name: user_privileges_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_privileges_id_seq', 1, false);


--
-- Name: user_profile_view_insights_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_profile_view_insights_id_seq', 1, false);


--
-- Name: user_reports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_reports_id_seq', 1, false);


--
-- Name: user_vehicle_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_vehicle_id_seq', 1, false);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 94, true);


--
-- Name: users_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_role_id_seq', 3, true);


--
-- Name: vendor_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vendor_details_id_seq', 1, true);


--
-- Name: vendor_holiday_dates_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vendor_holiday_dates_id_seq', 66, true);


--
-- Name: vendor_service_timings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vendor_service_timings_id_seq', 170, true);


--
-- Name: videos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.videos_id_seq', 1, false);


--
-- Name: wallet_histories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wallet_histories_id_seq', 1, false);


--
-- Name: wallet_payment_report_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wallet_payment_report_id_seq', 1, false);


--
-- Name: websockets_statistics_entries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.websockets_statistics_entries_id_seq', 1, false);


--
-- Name: wholesale_order_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wholesale_order_items_id_seq', 1, false);


--
-- Name: wholesale_orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wholesale_orders_id_seq', 1, false);


--
-- Name: account_type account_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_type
    ADD CONSTRAINT account_type_pkey PRIMARY KEY (id);


--
-- Name: activity_type activity_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activity_type
    ADD CONSTRAINT activity_type_pkey PRIMARY KEY (id);


--
-- Name: admin_designation admin_designation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_designation
    ADD CONSTRAINT admin_designation_pkey PRIMARY KEY (id);


--
-- Name: amount_type amount_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.amount_type
    ADD CONSTRAINT amount_type_pkey PRIMARY KEY (id);


--
-- Name: app_banners app_banners_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.app_banners
    ADD CONSTRAINT app_banners_pkey PRIMARY KEY (id);


--
-- Name: appointment_times appointment_times_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointment_times
    ADD CONSTRAINT appointment_times_pkey PRIMARY KEY (id);


--
-- Name: appointment_types appointment_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointment_types
    ADD CONSTRAINT appointment_types_pkey PRIMARY KEY (id);


--
-- Name: articles articles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articles
    ADD CONSTRAINT articles_pkey PRIMARY KEY (id);


--
-- Name: attribute_type attribute_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attribute_type
    ADD CONSTRAINT attribute_type_pkey PRIMARY KEY (id);


--
-- Name: attribute_values attribute_values_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attribute_values
    ADD CONSTRAINT attribute_values_pkey PRIMARY KEY (id);


--
-- Name: attributes attributes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attributes
    ADD CONSTRAINT attributes_pkey PRIMARY KEY (id);


--
-- Name: bad_words bad_words_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bad_words
    ADD CONSTRAINT bad_words_pkey PRIMARY KEY (id);


--
-- Name: bank_code_types bank_code_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_code_types
    ADD CONSTRAINT bank_code_types_pkey PRIMARY KEY (id);


--
-- Name: bank_details bank_details_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_details
    ADD CONSTRAINT bank_details_pkey PRIMARY KEY (id);


--
-- Name: bank bank_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank
    ADD CONSTRAINT bank_pkey PRIMARY KEY (id);


--
-- Name: block_users block_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.block_users
    ADD CONSTRAINT block_users_pkey PRIMARY KEY (id);


--
-- Name: brand brand_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.brand
    ADD CONSTRAINT brand_pkey PRIMARY KEY (id);


--
-- Name: breeds breeds_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.breeds
    ADD CONSTRAINT breeds_pkey PRIMARY KEY (id);


--
-- Name: cart_food cart_food_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_food
    ADD CONSTRAINT cart_food_pkey PRIMARY KEY (id);


--
-- Name: cart cart_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart
    ADD CONSTRAINT cart_pkey PRIMARY KEY (id);


--
-- Name: category category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (id);


--
-- Name: cities cities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cities
    ADD CONSTRAINT cities_pkey PRIMARY KEY (id);


--
-- Name: comment_likes comment_likes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_likes
    ADD CONSTRAINT comment_likes_pkey PRIMARY KEY (id);


--
-- Name: comment_taged_users comment_taged_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_taged_users
    ADD CONSTRAINT comment_taged_users_pkey PRIMARY KEY (id);


--
-- Name: contact_us contact_us_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contact_us
    ADD CONSTRAINT contact_us_pkey PRIMARY KEY (id);


--
-- Name: contact_us_settings contact_us_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contact_us_settings
    ADD CONSTRAINT contact_us_settings_pkey PRIMARY KEY (id);


--
-- Name: country country_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.country
    ADD CONSTRAINT country_pkey PRIMARY KEY (id);


--
-- Name: coupon_category coupon_category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coupon_category
    ADD CONSTRAINT coupon_category_pkey PRIMARY KEY (id);


--
-- Name: coupon_histories coupon_histories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coupon_histories
    ADD CONSTRAINT coupon_histories_pkey PRIMARY KEY (id);


--
-- Name: coupon coupon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coupon
    ADD CONSTRAINT coupon_pkey PRIMARY KEY (coupon_id);


--
-- Name: coupon_products coupon_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coupon_products
    ADD CONSTRAINT coupon_products_pkey PRIMARY KEY (id);


--
-- Name: deligates deligates_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deligates
    ADD CONSTRAINT deligates_pkey PRIMARY KEY (id);


--
-- Name: designations designations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.designations
    ADD CONSTRAINT designations_pkey PRIMARY KEY (id);


--
-- Name: doctor_calender_temps doctor_calender_temps_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doctor_calender_temps
    ADD CONSTRAINT doctor_calender_temps_pkey PRIMARY KEY (id);


--
-- Name: doctor_calenders doctor_calenders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doctor_calenders
    ADD CONSTRAINT doctor_calenders_pkey PRIMARY KEY (id);


--
-- Name: doctors doctors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doctors
    ADD CONSTRAINT doctors_pkey PRIMARY KEY (id);


--
-- Name: doggy_play_time_dates doggy_play_time_dates_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doggy_play_time_dates
    ADD CONSTRAINT doggy_play_time_dates_pkey PRIMARY KEY (id);


--
-- Name: doggy_play_time_temp_bookings doggy_play_time_temp_bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doggy_play_time_temp_bookings
    ADD CONSTRAINT doggy_play_time_temp_bookings_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- Name: faq faq_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faq
    ADD CONSTRAINT faq_pkey PRIMARY KEY (id);


--
-- Name: favourite_moda_items favourite_moda_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.favourite_moda_items
    ADD CONSTRAINT favourite_moda_items_pkey PRIMARY KEY (id);


--
-- Name: favourite_modas favourite_modas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.favourite_modas
    ADD CONSTRAINT favourite_modas_pkey PRIMARY KEY (id);


--
-- Name: feeding_schedules feeding_schedules_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feeding_schedules
    ADD CONSTRAINT feeding_schedules_pkey PRIMARY KEY (id);


--
-- Name: food_categories food_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_categories
    ADD CONSTRAINT food_categories_pkey PRIMARY KEY (id);


--
-- Name: food_category_products food_category_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_category_products
    ADD CONSTRAINT food_category_products_pkey PRIMARY KEY (id);


--
-- Name: food_headings food_headings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_headings
    ADD CONSTRAINT food_headings_pkey PRIMARY KEY (id);


--
-- Name: food_items food_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_items
    ADD CONSTRAINT food_items_pkey PRIMARY KEY (id);


--
-- Name: food_menu_products food_menu_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_menu_products
    ADD CONSTRAINT food_menu_products_pkey PRIMARY KEY (id);


--
-- Name: food_product_combo_items food_product_combo_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_product_combo_items
    ADD CONSTRAINT food_product_combo_items_pkey PRIMARY KEY (id);


--
-- Name: food_product_combos food_product_combos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_product_combos
    ADD CONSTRAINT food_product_combos_pkey PRIMARY KEY (id);


--
-- Name: food_products food_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_products
    ADD CONSTRAINT food_products_pkey PRIMARY KEY (id);


--
-- Name: foods foods_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.foods
    ADD CONSTRAINT foods_pkey PRIMARY KEY (id);


--
-- Name: groomer_calender_temps groomer_calender_temps_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.groomer_calender_temps
    ADD CONSTRAINT groomer_calender_temps_pkey PRIMARY KEY (id);


--
-- Name: groomer_calenders groomer_calenders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.groomer_calenders
    ADD CONSTRAINT groomer_calenders_pkey PRIMARY KEY (id);


--
-- Name: groomers groomers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.groomers
    ADD CONSTRAINT groomers_pkey PRIMARY KEY (id);


--
-- Name: grooming_types grooming_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.grooming_types
    ADD CONSTRAINT grooming_types_pkey PRIMARY KEY (id);


--
-- Name: hair_colors hair_colors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hair_colors
    ADD CONSTRAINT hair_colors_pkey PRIMARY KEY (id);


--
-- Name: hash_tags hash_tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hash_tags
    ADD CONSTRAINT hash_tags_pkey PRIMARY KEY (id);


--
-- Name: help help_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.help
    ADD CONSTRAINT help_pkey PRIMARY KEY (id);


--
-- Name: hide_posts hide_posts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hide_posts
    ADD CONSTRAINT hide_posts_pkey PRIMARY KEY (id);


--
-- Name: hide_stories hide_stories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hide_stories
    ADD CONSTRAINT hide_stories_pkey PRIMARY KEY (id);


--
-- Name: industry_types industry_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.industry_types
    ADD CONSTRAINT industry_types_pkey PRIMARY KEY (id);


--
-- Name: insurance_providers insurance_providers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insurance_providers
    ADD CONSTRAINT insurance_providers_pkey PRIMARY KEY (id);


--
-- Name: menu_item_types menu_item_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_item_types
    ADD CONSTRAINT menu_item_types_pkey PRIMARY KEY (id);


--
-- Name: menu_items menu_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items
    ADD CONSTRAINT menu_items_pkey PRIMARY KEY (id);


--
-- Name: menus menus_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menus
    ADD CONSTRAINT menus_pkey PRIMARY KEY (id);


--
-- Name: message_privacies message_privacies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.message_privacies
    ADD CONSTRAINT message_privacies_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: moda_main_categories moda_main_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moda_main_categories
    ADD CONSTRAINT moda_main_categories_pkey PRIMARY KEY (id);


--
-- Name: moda_sub_categories moda_sub_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moda_sub_categories
    ADD CONSTRAINT moda_sub_categories_pkey PRIMARY KEY (id);


--
-- Name: mute_stories mute_stories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mute_stories
    ADD CONSTRAINT mute_stories_pkey PRIMARY KEY (id);


--
-- Name: my_moda_items my_moda_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.my_moda_items
    ADD CONSTRAINT my_moda_items_pkey PRIMARY KEY (id);


--
-- Name: my_moda my_moda_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.my_moda
    ADD CONSTRAINT my_moda_pkey PRIMARY KEY (id);


--
-- Name: my_pets my_pets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.my_pets
    ADD CONSTRAINT my_pets_pkey PRIMARY KEY (id);


--
-- Name: my_pets_sharers my_pets_sharers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.my_pets_sharers
    ADD CONSTRAINT my_pets_sharers_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: nottification_tracks nottification_tracks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nottification_tracks
    ADD CONSTRAINT nottification_tracks_pkey PRIMARY KEY (id);


--
-- Name: order_products order_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_products
    ADD CONSTRAINT order_products_pkey PRIMARY KEY (id);


--
-- Name: order_status_histroys order_status_histroys_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_status_histroys
    ADD CONSTRAINT order_status_histroys_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- Name: payment_report payment_report_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment_report
    ADD CONSTRAINT payment_report_pkey PRIMARY KEY (id);


--
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- Name: photos photos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.photos
    ADD CONSTRAINT photos_pkey PRIMARY KEY (id);


--
-- Name: playtime_staffs playtime_staffs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.playtime_staffs
    ADD CONSTRAINT playtime_staffs_pkey PRIMARY KEY (id);


--
-- Name: post_comments post_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_comments
    ADD CONSTRAINT post_comments_pkey PRIMARY KEY (id);


--
-- Name: post_files post_files_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_files
    ADD CONSTRAINT post_files_pkey PRIMARY KEY (id);


--
-- Name: post_likes post_likes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_likes
    ADD CONSTRAINT post_likes_pkey PRIMARY KEY (id);


--
-- Name: post_reports post_reports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_reports
    ADD CONSTRAINT post_reports_pkey PRIMARY KEY (id);


--
-- Name: post_saves post_saves_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_saves
    ADD CONSTRAINT post_saves_pkey PRIMARY KEY (id);


--
-- Name: post_users post_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_users
    ADD CONSTRAINT post_users_pkey PRIMARY KEY (id);


--
-- Name: post_view_insights post_view_insights_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_view_insights
    ADD CONSTRAINT post_view_insights_pkey PRIMARY KEY (id);


--
-- Name: posts posts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_pkey PRIMARY KEY (id);


--
-- Name: product_attribute product_attribute_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_attribute
    ADD CONSTRAINT product_attribute_pkey PRIMARY KEY (attribute_id);


--
-- Name: product_attribute_values product_attribute_values_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_attribute_values
    ADD CONSTRAINT product_attribute_values_pkey PRIMARY KEY (attribute_values_id);


--
-- Name: product_category product_category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_category
    ADD CONSTRAINT product_category_pkey PRIMARY KEY (product_category_id);


--
-- Name: product_docs product_docs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_docs
    ADD CONSTRAINT product_docs_pkey PRIMARY KEY (id);


--
-- Name: product_images product_images_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_images
    ADD CONSTRAINT product_images_pkey PRIMARY KEY (id);


--
-- Name: product_likes product_likes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_likes
    ADD CONSTRAINT product_likes_pkey PRIMARY KEY (id);


--
-- Name: product product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_pkey PRIMARY KEY (id);


--
-- Name: product_selected_attribute_list product_selected_attribute_list_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_selected_attribute_list
    ADD CONSTRAINT product_selected_attribute_list_pkey PRIMARY KEY (product_attribute_id);


--
-- Name: product_selected_attributes product_selected_attributes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_selected_attributes
    ADD CONSTRAINT product_selected_attributes_pkey PRIMARY KEY (product_selected_attributes_id);


--
-- Name: product_specifications product_specifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_specifications
    ADD CONSTRAINT product_specifications_pkey PRIMARY KEY (prod_spec_id);


--
-- Name: product_temp_image product_temp_image_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_temp_image
    ADD CONSTRAINT product_temp_image_pkey PRIMARY KEY (id);


--
-- Name: product_variations product_variations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_variations
    ADD CONSTRAINT product_variations_pkey PRIMARY KEY (product_variations_id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: profile_bios profile_bios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profile_bios
    ADD CONSTRAINT profile_bios_pkey PRIMARY KEY (id);


--
-- Name: public_business_infos public_business_infos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.public_business_infos
    ADD CONSTRAINT public_business_infos_pkey PRIMARY KEY (id);


--
-- Name: room_types room_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.room_types
    ADD CONSTRAINT room_types_pkey PRIMARY KEY (id);


--
-- Name: service_foods service_foods_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_foods
    ADD CONSTRAINT service_foods_pkey PRIMARY KEY (id);


--
-- Name: service_pets service_pets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_pets
    ADD CONSTRAINT service_pets_pkey PRIMARY KEY (id);


--
-- Name: service_quotes service_quotes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_quotes
    ADD CONSTRAINT service_quotes_pkey PRIMARY KEY (id);


--
-- Name: service_request_images service_request_images_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_request_images
    ADD CONSTRAINT service_request_images_pkey PRIMARY KEY (id);


--
-- Name: service_request_status_descriptions service_request_status_descriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_request_status_descriptions
    ADD CONSTRAINT service_request_status_descriptions_pkey PRIMARY KEY (id);


--
-- Name: service_requests service_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.service_requests
    ADD CONSTRAINT service_requests_pkey PRIMARY KEY (id);


--
-- Name: services services_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.services
    ADD CONSTRAINT services_pkey PRIMARY KEY (id);


--
-- Name: settings settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.settings
    ADD CONSTRAINT settings_pkey PRIMARY KEY (id);


--
-- Name: skin_colors skin_colors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skin_colors
    ADD CONSTRAINT skin_colors_pkey PRIMARY KEY (id);


--
-- Name: species species_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.species
    ADD CONSTRAINT species_pkey PRIMARY KEY (id);


--
-- Name: states states_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.states
    ADD CONSTRAINT states_pkey PRIMARY KEY (id);


--
-- Name: store_images store_images_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_images
    ADD CONSTRAINT store_images_pkey PRIMARY KEY (id);


--
-- Name: store_likes store_likes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_likes
    ADD CONSTRAINT store_likes_pkey PRIMARY KEY (id);


--
-- Name: store_managers_types store_managers_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_managers_types
    ADD CONSTRAINT store_managers_types_pkey PRIMARY KEY (id);


--
-- Name: store_type store_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_type
    ADD CONSTRAINT store_type_pkey PRIMARY KEY (id);


--
-- Name: stores stores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stores
    ADD CONSTRAINT stores_pkey PRIMARY KEY (id);


--
-- Name: stories stories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stories
    ADD CONSTRAINT stories_pkey PRIMARY KEY (id);


--
-- Name: story_likes story_likes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_likes
    ADD CONSTRAINT story_likes_pkey PRIMARY KEY (id);


--
-- Name: story_mentions story_mentions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_mentions
    ADD CONSTRAINT story_mentions_pkey PRIMARY KEY (id);


--
-- Name: story_reports story_reports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_reports
    ADD CONSTRAINT story_reports_pkey PRIMARY KEY (id);


--
-- Name: story_views story_views_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_views
    ADD CONSTRAINT story_views_pkey PRIMARY KEY (id);


--
-- Name: temp_order_products temp_order_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temp_order_products
    ADD CONSTRAINT temp_order_products_pkey PRIMARY KEY (id);


--
-- Name: temp_orders temp_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temp_orders
    ADD CONSTRAINT temp_orders_pkey PRIMARY KEY (id);


--
-- Name: temp_users temp_users_phone_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temp_users
    ADD CONSTRAINT temp_users_phone_unique UNIQUE (phone);


--
-- Name: temp_users temp_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temp_users
    ADD CONSTRAINT temp_users_pkey PRIMARY KEY (id);


--
-- Name: user_address user_address_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_address
    ADD CONSTRAINT user_address_pkey PRIMARY KEY (id);


--
-- Name: user_favorites user_favorites_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT user_favorites_pkey PRIMARY KEY (id);


--
-- Name: user_follows user_follows_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_follows
    ADD CONSTRAINT user_follows_pkey PRIMARY KEY (id);


--
-- Name: user_locations user_locations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_locations
    ADD CONSTRAINT user_locations_pkey PRIMARY KEY (id);


--
-- Name: user_privileges user_privileges_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_privileges
    ADD CONSTRAINT user_privileges_pkey PRIMARY KEY (id);


--
-- Name: user_profile_view_insights user_profile_view_insights_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profile_view_insights
    ADD CONSTRAINT user_profile_view_insights_pkey PRIMARY KEY (id);


--
-- Name: user_reports user_reports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_reports
    ADD CONSTRAINT user_reports_pkey PRIMARY KEY (id);


--
-- Name: user_vehicle user_vehicle_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_vehicle
    ADD CONSTRAINT user_vehicle_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users_role users_role_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users_role
    ADD CONSTRAINT users_role_pkey PRIMARY KEY (id);


--
-- Name: vendor_details vendor_details_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor_details
    ADD CONSTRAINT vendor_details_pkey PRIMARY KEY (id);


--
-- Name: vendor_holiday_dates vendor_holiday_dates_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor_holiday_dates
    ADD CONSTRAINT vendor_holiday_dates_pkey PRIMARY KEY (id);


--
-- Name: vendor_service_timings vendor_service_timings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor_service_timings
    ADD CONSTRAINT vendor_service_timings_pkey PRIMARY KEY (id);


--
-- Name: videos videos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.videos
    ADD CONSTRAINT videos_pkey PRIMARY KEY (id);


--
-- Name: wallet_histories wallet_histories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wallet_histories
    ADD CONSTRAINT wallet_histories_pkey PRIMARY KEY (id);


--
-- Name: wallet_payment_report wallet_payment_report_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wallet_payment_report
    ADD CONSTRAINT wallet_payment_report_pkey PRIMARY KEY (id);


--
-- Name: websockets_statistics_entries websockets_statistics_entries_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.websockets_statistics_entries
    ADD CONSTRAINT websockets_statistics_entries_pkey PRIMARY KEY (id);


--
-- Name: wholesale_order_items wholesale_order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wholesale_order_items
    ADD CONSTRAINT wholesale_order_items_pkey PRIMARY KEY (id);


--
-- Name: wholesale_orders wholesale_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wholesale_orders
    ADD CONSTRAINT wholesale_orders_pkey PRIMARY KEY (id);


--
-- Name: des_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX des_user_id ON public.designations USING btree (user_id);


--
-- Name: designation_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX designation_id ON public.users USING btree (designation_id);


--
-- Name: man_vendor_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX man_vendor_id ON public.store_managers_types USING btree (vendor_id);


--
-- Name: password_resets_email_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX password_resets_email_index ON public.password_resets USING btree (email);


--
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- Name: user_designation_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX user_designation_id ON public.user_privileges USING btree (designation_id);


--
-- Name: user_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX user_user_id ON public.user_privileges USING btree (user_id);


--
-- Name: bank_details bank_details_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank_details
    ADD CONSTRAINT bank_details_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: block_users block_users_blocked_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.block_users
    ADD CONSTRAINT block_users_blocked_user_id_foreign FOREIGN KEY (blocked_user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: block_users block_users_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.block_users
    ADD CONSTRAINT block_users_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: comment_likes comment_likes_comment_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_likes
    ADD CONSTRAINT comment_likes_comment_id_foreign FOREIGN KEY (comment_id) REFERENCES public.post_comments(id) ON DELETE CASCADE;


--
-- Name: comment_likes comment_likes_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_likes
    ADD CONSTRAINT comment_likes_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: comment_taged_users comment_taged_users_comment_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_taged_users
    ADD CONSTRAINT comment_taged_users_comment_id_foreign FOREIGN KEY (comment_id) REFERENCES public.post_comments(id) ON DELETE CASCADE;


--
-- Name: comment_taged_users comment_taged_users_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_taged_users
    ADD CONSTRAINT comment_taged_users_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: designations designations_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.designations
    ADD CONSTRAINT designations_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: food_category_products food_category_products_food_category_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_category_products
    ADD CONSTRAINT food_category_products_food_category_id_foreign FOREIGN KEY (food_category_id) REFERENCES public.food_categories(id) ON DELETE CASCADE;


--
-- Name: food_category_products food_category_products_food_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_category_products
    ADD CONSTRAINT food_category_products_food_product_id_foreign FOREIGN KEY (food_product_id) REFERENCES public.food_products(id) ON DELETE CASCADE;


--
-- Name: food_menu_products food_menu_products_food_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_menu_products
    ADD CONSTRAINT food_menu_products_food_product_id_foreign FOREIGN KEY (food_product_id) REFERENCES public.food_products(id) ON DELETE CASCADE;


--
-- Name: food_product_combo_items food_product_combo_items_food_item_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_product_combo_items
    ADD CONSTRAINT food_product_combo_items_food_item_id_foreign FOREIGN KEY (food_item_id) REFERENCES public.food_items(id) ON DELETE CASCADE;


--
-- Name: food_product_combo_items food_product_combo_items_food_product_combo_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_product_combo_items
    ADD CONSTRAINT food_product_combo_items_food_product_combo_id_foreign FOREIGN KEY (food_product_combo_id) REFERENCES public.food_product_combos(id) ON DELETE CASCADE;


--
-- Name: food_product_combos food_product_combos_food_heading_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_product_combos
    ADD CONSTRAINT food_product_combos_food_heading_id_foreign FOREIGN KEY (food_heading_id) REFERENCES public.food_headings(id);


--
-- Name: food_product_combos food_product_combos_food_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.food_product_combos
    ADD CONSTRAINT food_product_combos_food_product_id_foreign FOREIGN KEY (food_product_id) REFERENCES public.food_products(id) ON DELETE CASCADE;


--
-- Name: hide_posts hide_posts_post_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hide_posts
    ADD CONSTRAINT hide_posts_post_id_foreign FOREIGN KEY (post_id) REFERENCES public.posts(id) ON DELETE CASCADE;


--
-- Name: hide_posts hide_posts_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hide_posts
    ADD CONSTRAINT hide_posts_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: hide_stories hide_stories_hidden_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hide_stories
    ADD CONSTRAINT hide_stories_hidden_user_id_foreign FOREIGN KEY (hidden_user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: hide_stories hide_stories_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hide_stories
    ADD CONSTRAINT hide_stories_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: menu_items menu_items_menu_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items
    ADD CONSTRAINT menu_items_menu_id_foreign FOREIGN KEY (menu_id) REFERENCES public.menus(id) ON DELETE CASCADE;


--
-- Name: menu_items menu_items_menu_item_type_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_items
    ADD CONSTRAINT menu_items_menu_item_type_id_foreign FOREIGN KEY (menu_item_type_id) REFERENCES public.menu_item_types(id) ON DELETE CASCADE;


--
-- Name: message_privacies message_privacies_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.message_privacies
    ADD CONSTRAINT message_privacies_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: mute_stories mute_stories_mute_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mute_stories
    ADD CONSTRAINT mute_stories_mute_user_id_foreign FOREIGN KEY (mute_user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: mute_stories mute_stories_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mute_stories
    ADD CONSTRAINT mute_stories_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: order_products order_products_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_products
    ADD CONSTRAINT order_products_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.product(id) ON DELETE CASCADE;


--
-- Name: orders orders_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: post_comments post_comments_post_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_comments
    ADD CONSTRAINT post_comments_post_id_foreign FOREIGN KEY (post_id) REFERENCES public.posts(id) ON DELETE CASCADE;


--
-- Name: post_comments post_comments_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_comments
    ADD CONSTRAINT post_comments_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: post_reports post_reports_post_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_reports
    ADD CONSTRAINT post_reports_post_id_foreign FOREIGN KEY (post_id) REFERENCES public.posts(id) ON DELETE CASCADE;


--
-- Name: post_reports post_reports_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_reports
    ADD CONSTRAINT post_reports_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: post_saves post_saves_post_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_saves
    ADD CONSTRAINT post_saves_post_id_foreign FOREIGN KEY (post_id) REFERENCES public.posts(id) ON DELETE CASCADE;


--
-- Name: post_saves post_saves_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_saves
    ADD CONSTRAINT post_saves_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: post_users post_users_post_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_users
    ADD CONSTRAINT post_users_post_id_foreign FOREIGN KEY (post_id) REFERENCES public.posts(id) ON DELETE CASCADE;


--
-- Name: post_users post_users_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_users
    ADD CONSTRAINT post_users_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: product_docs product_docs_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_docs
    ADD CONSTRAINT product_docs_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.product(id) ON DELETE CASCADE;


--
-- Name: product_images product_images_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_images
    ADD CONSTRAINT product_images_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: product_selected_attributes product_selected_attributes_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_selected_attributes
    ADD CONSTRAINT product_selected_attributes_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.product(id) ON DELETE CASCADE;


--
-- Name: product_specifications product_specifications_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_specifications
    ADD CONSTRAINT product_specifications_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.product(id) ON DELETE CASCADE;


--
-- Name: product_variations product_variations_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_variations
    ADD CONSTRAINT product_variations_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.product(id) ON DELETE CASCADE;


--
-- Name: store_managers_types store_managers_types_vendor_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_managers_types
    ADD CONSTRAINT store_managers_types_vendor_id_foreign FOREIGN KEY (vendor_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: stories stories_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stories
    ADD CONSTRAINT stories_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: story_likes story_likes_story_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_likes
    ADD CONSTRAINT story_likes_story_id_foreign FOREIGN KEY (story_id) REFERENCES public.stories(id) ON DELETE CASCADE;


--
-- Name: story_likes story_likes_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_likes
    ADD CONSTRAINT story_likes_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: story_mentions story_mentions_story_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_mentions
    ADD CONSTRAINT story_mentions_story_id_foreign FOREIGN KEY (story_id) REFERENCES public.stories(id) ON DELETE CASCADE;


--
-- Name: story_mentions story_mentions_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_mentions
    ADD CONSTRAINT story_mentions_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: story_reports story_reports_story_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_reports
    ADD CONSTRAINT story_reports_story_id_foreign FOREIGN KEY (story_id) REFERENCES public.stories(id) ON DELETE CASCADE;


--
-- Name: story_reports story_reports_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_reports
    ADD CONSTRAINT story_reports_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: story_views story_views_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_views
    ADD CONSTRAINT story_views_id_foreign FOREIGN KEY (id) REFERENCES public.stories(id) ON DELETE CASCADE;


--
-- Name: story_views story_views_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.story_views
    ADD CONSTRAINT story_views_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: temp_order_products temp_order_products_product_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temp_order_products
    ADD CONSTRAINT temp_order_products_product_id_foreign FOREIGN KEY (product_id) REFERENCES public.product(id) ON DELETE CASCADE;


--
-- Name: temp_orders temp_orders_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temp_orders
    ADD CONSTRAINT temp_orders_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_address user_address_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_address
    ADD CONSTRAINT user_address_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_favorites user_favorites_fav_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT user_favorites_fav_user_id_foreign FOREIGN KEY (fav_user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_favorites user_favorites_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT user_favorites_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_follows user_follows_follow_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_follows
    ADD CONSTRAINT user_follows_follow_user_id_foreign FOREIGN KEY (follow_user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_follows user_follows_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_follows
    ADD CONSTRAINT user_follows_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_locations user_locations_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_locations
    ADD CONSTRAINT user_locations_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_reports user_reports_reported_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_reports
    ADD CONSTRAINT user_reports_reported_user_id_foreign FOREIGN KEY (reported_user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_reports user_reports_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_reports
    ADD CONSTRAINT user_reports_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: vendor_details vendor_details_industry_type_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor_details
    ADD CONSTRAINT vendor_details_industry_type_foreign FOREIGN KEY (industry_type) REFERENCES public.industry_types(id);


--
-- Name: vendor_details vendor_details_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendor_details
    ADD CONSTRAINT vendor_details_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: wallet_histories wallet_histories_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wallet_histories
    ADD CONSTRAINT wallet_histories_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO PUBLIC;


--
-- PostgreSQL database dump complete
--

