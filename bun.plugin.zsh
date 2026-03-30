# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name bun
# @brief Settings and aliases for the bun JavaScript runtime.
# @repository https://github.com/johnstonskj/zsh-bun-plugin
# @version 0.1.0
# @copyright Copyright (c) 2026 Simon Johnston <johnstonskj@gmail.com>
#
# @description
#
# Currently only manage the cache path.
#
# ### Public Variables
#
# * **BUN_INSTALL_CACHE_DIR**: Pre-pend the local cache.
#

typeset -gi EC_SUCCESS
typeset -g BUN_INSTALL_CACHE_DIR

#
# @description
#
# Called when the plugin is loaded, allows for additional actions beyond those performed by
# the plugin manager.
#
# @noargs
#
bun_plugin_init() {
    builtin emulate -L zsh

    local_cache_dir="${XDG_CACHE_HOME}/bun"

    if [[ ! -d "${local_cache_dir}" ]]; then
        mkdir -p "${local_cache_dir}" >/dev/null 2>&1
    fi

    @zplugins_envvar_save bun BUN_INSTALL_CACHE_DIR
    BUN_INSTALL_CACHE_DIR=${BUN_INSTALL_CACHE_DIR:-"${local_cache_dir}"}

    return ${EC_SUCCESS}
}

#
# @description
#
# Called when the plugin is unloaded to clean up after itself.
#
# @noargs
#
bun_plugin_unload() {
    builtin emulate -L zsh

    # Reset any public environment variables.
    @zplugins_envvar_restore bun BUN_INSTALL_CACHE_DIR

    return ${EC_SUCCESS}
}
