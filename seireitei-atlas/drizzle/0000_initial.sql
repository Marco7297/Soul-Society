CREATE TABLE IF NOT EXISTS "field_notes" (
	"id" serial PRIMARY KEY NOT NULL,
	"user_uid" text NOT NULL,
	"location_id" text NOT NULL,
	"title" text NOT NULL,
	"content" text NOT NULL,
	"scene_preset" text DEFAULT 'seireitei' NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS "survey_bookmarks" (
	"id" serial PRIMARY KEY NOT NULL,
	"user_uid" text NOT NULL,
	"location_id" text NOT NULL,
	"location_name" text NOT NULL,
	"region" text NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS "users" (
	"id" serial PRIMARY KEY NOT NULL,
	"uid" text NOT NULL,
	"email" text NOT NULL,
	"display_name" text,
	"preferred_division" text DEFAULT '1st Division' NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	CONSTRAINT "users_uid_unique" UNIQUE("uid")
);
--> statement-breakpoint
DO $$ BEGIN
	IF NOT EXISTS (
		SELECT 1 FROM pg_constraint
		WHERE conname = 'field_notes_user_uid_users_uid_fk'
			AND conrelid = 'public.field_notes'::regclass
	) THEN
		ALTER TABLE "field_notes" ADD CONSTRAINT "field_notes_user_uid_users_uid_fk" FOREIGN KEY ("user_uid") REFERENCES "public"."users"("uid") ON DELETE cascade ON UPDATE no action;
	END IF;
END $$;--> statement-breakpoint
DO $$ BEGIN
	IF NOT EXISTS (
		SELECT 1 FROM pg_constraint
		WHERE conname = 'survey_bookmarks_user_uid_users_uid_fk'
			AND conrelid = 'public.survey_bookmarks'::regclass
	) THEN
		ALTER TABLE "survey_bookmarks" ADD CONSTRAINT "survey_bookmarks_user_uid_users_uid_fk" FOREIGN KEY ("user_uid") REFERENCES "public"."users"("uid") ON DELETE cascade ON UPDATE no action;
	END IF;
END $$;--> statement-breakpoint
CREATE UNIQUE INDEX IF NOT EXISTS "survey_bookmarks_user_location_idx" ON "survey_bookmarks" USING btree ("user_uid","location_id");