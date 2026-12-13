CREATE TABLE `events` (
	`id` text PRIMARY KEY NOT NULL,
	`source` text NOT NULL,
	`external_id` text,
	`status` text NOT NULL,
	`cancel_display` text,
	`audience` text NOT NULL,
	`title` text NOT NULL,
	`start` text NOT NULL,
	`end` text,
	`get_ready_at` text,
	`leave_at` text,
	`expected_return_at` text,
	`driver_id` text,
	`attendee_ids` text DEFAULT '[]' NOT NULL,
	`place_id` text,
	`reason` text,
	`bring` text,
	`reassurance` text,
	`photo` text,
	`show_to_mom` text DEFAULT '{}' NOT NULL,
	`confirmed_by` text,
	`confirmed_at` text,
	`updated_at` text NOT NULL,
	FOREIGN KEY (`driver_id`) REFERENCES `people`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`place_id`) REFERENCES `places`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`confirmed_by`) REFERENCES `people`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE TABLE `nudges` (
	`id` text PRIMARY KEY NOT NULL,
	`target_person_id` text NOT NULL,
	`at` text NOT NULL,
	`text` text NOT NULL,
	`related_event_id` text,
	`status` text NOT NULL,
	FOREIGN KEY (`target_person_id`) REFERENCES `people`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`related_event_id`) REFERENCES `events`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE TABLE `people` (
	`id` text PRIMARY KEY NOT NULL,
	`display_name` text NOT NULL,
	`relation_to_mom` text,
	`photo` text,
	`role` text NOT NULL
);
--> statement-breakpoint
CREATE TABLE `places` (
	`id` text PRIMARY KEY NOT NULL,
	`name` text NOT NULL,
	`location_description` text,
	`photo` text,
	`photo_updated_at` text
);
