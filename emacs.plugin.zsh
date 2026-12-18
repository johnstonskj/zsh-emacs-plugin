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
#   Simple environment setup for using `emacs` as primary editor.
#

############################################################################
# @section Public
#

emacs_plugin_init() {
    builtin emulate -L zsh

    if [[ "${EMACS_CONF}" != "${HOME}/.emacs.d" ]]; then
        @zplugins_envvar_save emacs EMACS_CONF
        typeset -g EMACS_CONF="${HOME}/.emacs.d"
    fi

    @zplugins_envvar_save emacs EDITOR
    if [[ -n "${SSH_CONNECTION}" ]]; then
        typeset -g EDITOR=vim
    else
        typeset -g EDITOR='/opt/homebrew/bin/emacsclient -nw'
    fi

    if [[ -n "${ALTERNATE_EDITOR}" ]]; then
        @zplugins_envvar_save emacs ALTERNATE_EDITOR
        typeset -g ALTERNATE_EDITOR=''
    fi

    if [[ "${VISUAL}" != "emacs" ]]; then
        @zplugins_envvar_save emacs VISUAL
        typeset -g VISUAL=emacs
    fi

    @zplugins_define_alias emacs emacs '/opt/homebrew/bin/emacsclient -nw'
    @zplugins_define_alias emacs gemacs '/opt/homebrew/bin/emacsclient -c'
    @zplugins_define_alias emacs wemacs '/opt/homebrew/bin/emacs'
}

# @internal
emacs_plugin_unload() {
    builtin emulate -L zsh

    @zplugins_envvar_restore emacs EMACS_CONF
    @zplugins_envvar_restore emacs EDITOR
    @zplugins_envvar_restore emacs ALTERNATE_EDITOR
    @zplugins_envvar_restore emacs VISUAL
}
