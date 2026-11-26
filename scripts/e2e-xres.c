#define _POSIX_C_SOURCE 200809L
#include <xcb/xcb.h>
#include <xcb/res.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char **argv) {
    int mask = argc == 3 && !strcmp(argv[2], "--all-event-masks");
    if ((argc != 2 && !mask) || !*argv[1] || strlen(argv[1]) > 10 ||
        strspn(argv[1], "0123456789") != strlen(argv[1])) return 64;
    unsigned long long id = strtoull(argv[1], NULL, 10);
    if (!id || id > UINT32_MAX) return 64;

    xcb_connection_t *connection = xcb_connect(NULL, NULL);
    if (xcb_connection_has_error(connection)) return 69;
    const xcb_query_extension_reply_t *extension = xcb_get_extension_data(connection, &xcb_res_id);
    if (!extension || !extension->present) return 69;
    xcb_res_query_version_reply_t *version =
        xcb_res_query_version_reply(connection, xcb_res_query_version(connection, 1, 2), NULL);
    int supported = version && (version->server_major > 1 ||
                                (version->server_major == 1 && version->server_minor >= 2));
    free(version);
    if (!supported) return 69;

    xcb_get_window_attributes_reply_t *attributes =
        xcb_get_window_attributes_reply(connection, xcb_get_window_attributes(connection, (xcb_window_t)id), NULL);
    if (!attributes) return 70;
    uint32_t all_event_masks = attributes->all_event_masks;
    free(attributes);
    if (!((uint32_t)id & ~xcb_get_setup(connection)->resource_id_mask)) return 70;

    xcb_res_client_id_spec_t spec = {.client = (uint32_t)id, .mask = XCB_RES_CLIENT_ID_MASK_LOCAL_CLIENT_PID};
    xcb_res_query_client_ids_reply_t *reply =
        xcb_res_query_client_ids_reply(connection, xcb_res_query_client_ids(connection, 1, &spec), NULL);
    if (!reply) return 70;
    uint32_t pid = 0;
    int count = 0;
    for (xcb_res_client_id_value_iterator_t it = xcb_res_query_client_ids_ids_iterator(reply);
         it.rem; xcb_res_client_id_value_next(&it)) {
        if (it.data->spec.mask == XCB_RES_CLIENT_ID_MASK_LOCAL_CLIENT_PID && it.data->length == 4) {
            pid = *xcb_res_client_id_value_value(it.data);
            count++;
        }
    }
    free(reply);
    xcb_disconnect(connection);
    if (count != 1 || pid == 0 || pid > INT32_MAX) return 70;
    return printf("%u\n", mask ? all_event_masks : pid) < 0 || fflush(stdout) ? 74 : 0;
}
