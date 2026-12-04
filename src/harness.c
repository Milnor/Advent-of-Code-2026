#include <errno.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
// #include <sys/stat.h>
// #include <sys/types.h>
// #include <unistd.h>

#define MAX_LINE    16
#define MAX_VALUES  1024

/**
 *
 */
uint32_t * read_integers(const char * p_path, uint32_t * p_count)
{
    int         result;
    uint32_t    count = 0;
    //struct stat stats;
    FILE *      p_file;
    uint32_t *  p_data;
    char *      p_end = NULL;
    // result = stat(p_path, &stats);

    // if (0 != result)
    // {
    //     *p_count = count;
    //     return NULL;
    // }

    p_file = fopen(p_path, "r");
    if (NULL == p_file)
    {
        *p_count = count;
        return NULL;
    }

    p_data = calloc(MAX_VALUES, sizeof(uint32_t));
    if (NULL == p_data)
    {
        fclose(p_file);
        *p_count = count;
        return NULL;
    }

    char line[MAX_LINE];
    while (NULL != fgets(line, MAX_LINE, p_file))
    {
        errno = 0;
        p_data[count] = strtol(line, &p_end, 0);
        if (0 != errno)
        {
            break;
        }
        else
        {
            count++;
        }
    }
    fclose(p_file);

    *p_count = count;
    return p_data;
}
