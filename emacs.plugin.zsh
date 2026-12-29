# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name: emacs
# @brief: Set initial Emacs environment.
# @repository: https://github.com/johnstonskj/zsh-emacs-plugin
# @version: 0.1.1
# @license: MIT AND Apache-2.0
#
# Description:
#
# Set emacs `EMACS_CONF` environment variable, and common shell 
# variables `EDITOR`, `ALTERNATE_EDITOR`, and `VISUAL` appropriately
#

zplugins_declare_plugin_dependencies brew

typeset -g EMACS_CONF
typeset -g EDITOR
typeset -g ALTERNATE_EDITOR
typeset -g VISUAL

emacs_plugin_init() {
    builtin emulate -L zsh

    if [[ "${EMACS_CONF}" != "${HOME}/.emacs.d" ]]; then
        zplugins_envvar_save emacs EMACS_CONF
        EMACS_CONF="${HOME}/.emacs.d"
    fi

    zplugins_envvar_save emacs EDITOR
    if [[ -n "${SSH_CONNECTION}" ]]; then
        EDITOR=vim
    else
        EDITOR="${HOMEBREW_PREFIX}/bin/emacsclient -nw"
    fi

    if [[ -n "${ALTERNATE_EDITOR}" ]]; then
        zplugins_envvar_save emacs ALTERNATE_EDITOR
        ALTERNATE_EDITOR=''
    fi

    if [[ "${VISUAL}" != "emacs" ]]; then
        zplugins_envvar_save emacs VISUAL
        VISUAL=emacs
    fi

    zplugins_define_alias emacs emacs "${HOMEBREW_PREFIX}/bin/emacsclient -nw"
    zplugins_define_alias emacs gemacs "${HOMEBREW_PREFIX}/emacsclient -c"
    zplugins_define_alias emacs wemacs "${HOMEBREW_PREFIX}/bin/emacs"
}

# @internal
emacs_plugin_unload() {
    builtin emulate -L zsh

    zplugins_envvar_restore emacs EMACS_CONF
    zplugins_envvar_restore emacs EDITOR
    zplugins_envvar_restore emacs ALTERNATE_EDITOR
    zplugins_envvar_restore emacs VISUAL
}
