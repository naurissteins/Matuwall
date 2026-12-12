#include <errno.h>
#include <stdio.h>
#include <string.h>
#ifdef __GLIBC__
#include <malloc.h>
#endif

#include "app/app.h"
#include "app/pick.h"
#include "cli/options.h"
#include "config/config.h"
#include "diagnose/diagnose.h"
#include "state/selection.h"
#include "thumb/cache.h"
#include "util/log.h"

static int clear_cache(void) {
	size_t removed;
	char err[640];
	if (!matuwall_cache_clear(&removed, err, sizeof(err))) {
		fprintf(stderr, "matuwall: failed to clear cache: %s\n", err);
		return 1;
	}
	if (removed == 0) {
		puts("matuwall: thumbnail cache is already empty");
	} else {
		printf("matuwall: removed %zu cached thumbnail%s\n", removed,
			removed == 1 ? "" : "s");
	}
	return 0;
}

// the remembered path on stdout, for lock screens and scripts
static int print_current(const char *output) {
	char path[PATH_MAX];
	if (!matuwall_selection_load_for(output, path, sizeof(path))) {
		fprintf(stderr, "matuwall: no remembered wallpaper\n");
		return 1;
	}
	if (puts(path) < 0 || fflush(stdout) != 0) {
		fprintf(stderr, "matuwall: cannot write stdout: %s\n",
			strerror(errno));
		return 1;
	}
	return 0;
}

// Pin the glibc mmap threshold so freed image buffers go back to the kernel;
// the adaptive default parks them in per-worker arenas instead
#define IMAGE_MMAP_THRESHOLD (1024 * 1024)

static void tune_allocator(void) {
#ifdef __GLIBC__
	if (mallopt(M_MMAP_THRESHOLD, IMAGE_MMAP_THRESHOLD) != 1) {
		matuwall_log_warn("memory", "cannot pin the mmap threshold");
	}
#endif
}

static bool load_config(const struct matuwall_cli_options *options,
	struct matuwall_config *config, char *err, size_t err_size) {
	if (options->no_config) {
		matuwall_config_defaults(config);
		matuwall_log_info("config", "loading disabled; using defaults");
		return true;
	}
	if (options->config_path_set) {
		if (matuwall_config_load_path(
			    config, options->config_path, err, err_size)) {
			return true;
		}
		matuwall_log_error("config", "%s", err);
		return false;
	}
	if (!matuwall_config_load(config, err, err_size)) {
		// A bad config is a warning, not a crash: run with defaults
		matuwall_log_warn("config", "%s; using defaults", err);
	}
	return true;
}

int main(int argc, char *argv[]) {
	struct matuwall_cli_options options;
	char err[256];
	if (!matuwall_cli_parse(argc, argv, &options, err, sizeof(err))) {
		fprintf(stderr, "matuwall: %s\n", err);
		matuwall_cli_usage(stderr);
		return 2;
	}
	if (options.action == MATUWALL_CLI_HELP) {
		matuwall_cli_usage(stdout);
		return 0;
	}
	if (options.action == MATUWALL_CLI_VERSION) {
		puts("matuwall " MATUWALL_VERSION);
		return 0;
	}
	if (options.action == MATUWALL_CLI_CLEAR_CACHE) {
		return clear_cache();
	}
	if (options.action == MATUWALL_CLI_DIAGNOSE) {
		return matuwall_diagnose_run();
	}
	if (options.action == MATUWALL_CLI_CURRENT) {
		return print_current(options.output_name);
	}

	// a pure query leaves no state behind; warnings still reach stderr
	if (options.action != MATUWALL_CLI_PRINT_CONFIG) {
		matuwall_log_start(MATUWALL_VERSION);
	}
	tune_allocator();
	struct matuwall_config config;
	if (!load_config(&options, &config, err, sizeof(err))) {
		matuwall_log_finish();
		return 1;
	}
	matuwall_cli_apply(&options, &config);
	if (options.action == MATUWALL_CLI_PRINT_CONFIG) {
		bool printed = matuwall_config_print(stdout, &config) &&
			       fflush(stdout) == 0;
		if (!printed) {
			matuwall_log_error("config", "cannot write stdout: %s",
				strerror(errno));
		}
		matuwall_log_finish();
		return printed ? 0 : 1;
	}
	matuwall_cli_log_overrides(&options, &config);

	bool ok;
	if (options.action == MATUWALL_CLI_PICK) {
		ok = matuwall_pick_apply(
			&config, options.pick, options.output_name);
	} else {
		struct matuwall_app app;
		ok = matuwall_app_init(&app, &config, options.output_name) &&
		     matuwall_app_run(&app);
		matuwall_app_finish(&app);
	}
	matuwall_log_info("exit", "status %s", ok ? "success" : "failure");
	matuwall_log_finish();

	return ok ? 0 : 1;
}
