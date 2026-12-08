#ifndef SSCC_H
#define SSCC_H

#include "common.h"

#include "options.h"

enum sscc_exit_code {
    // Normal program termination
    SSCC_EXIT_SUCCESS,

    // No connection could be established
    SSCC_EXIT_FAILURE,

    // Device was disconnected while running
    SSCC_EXIT_DISCONNECTED,
};

enum sscc_exit_code
sscc(struct sscc_options *options);

#endif
