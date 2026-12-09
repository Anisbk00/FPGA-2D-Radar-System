#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>
#include <math.h>

#include "system.h"
#include "io.h"

#define SCREEN_W 320
#define SCREEN_H 240

#define CENTER_X 160
#define CENTER_Y 230
#define RADAR_RADIUS 150
#define MAX_DISTANCE 400

#define PI 3.14159265

/* RGB565 colors */
#define BLACK   0x0000
#define GREEN   0x07E0
#define RED     0xF800
#define YELLOW  0xFFE0


void put_pixel(int x, int y, unsigned short color)
{
    if (x >= 0 && x < SCREEN_W &&
        y >= 0 && y < SCREEN_H)
    {
        IOWR_16DIRECT(
            FRAMEBUFFER_BASE,
            (y << 10) + (x << 1),
            color
        );
    }
}


void clear_screen(void)
{
    int x;
    int y;

    for (y = 0; y < SCREEN_H; y++)
    {
        for (x = 0; x < SCREEN_W; x++)
        {
            put_pixel(x, y, BLACK);
        }
    }
}


void draw_line(int x0, int y0, int x1, int y1,
               unsigned short color)
{
    int dx = abs(x1 - x0);
    int sx = x0 < x1 ? 1 : -1;

    int dy = -abs(y1 - y0);
    int sy = y0 < y1 ? 1 : -1;

    int err = dx + dy;
    int e2;

    while (1)
    {
        put_pixel(x0, y0, color);

        if (x0 == x1 && y0 == y1)
            break;

        e2 = 2 * err;

        if (e2 >= dy)
        {
            err += dy;
            x0 += sx;
        }

        if (e2 <= dx)
        {
            err += dx;
            y0 += sy;
        }
    }
}


void draw_semicircle(int radius, unsigned short color)
{
    int x = 0;
    int y = radius;
    int d = 1 - radius;

    while (x <= y)
    {
        put_pixel(CENTER_X + x, CENTER_Y - y, color);
        put_pixel(CENTER_X - x, CENTER_Y - y, color);

        put_pixel(CENTER_X + y, CENTER_Y - x, color);
        put_pixel(CENTER_X - y, CENTER_Y - x, color);

        x++;

        if (d < 0)
        {
            d += 2 * x + 1;
        }
        else
        {
            y--;
            d += 2 * (x - y) + 1;
        }
    }
}


void draw_grid(void)
{
    /* Distance circles */
    draw_semicircle(50, GREEN);
    draw_semicircle(100, GREEN);
    draw_semicircle(150, GREEN);

    /* Horizontal baseline */
    draw_line(
        CENTER_X - RADAR_RADIUS,
        CENTER_Y,
        CENTER_X + RADAR_RADIUS,
        CENTER_Y,
        GREEN
    );

    /* 90 degree line */
    draw_line(
        CENTER_X,
        CENTER_Y,
        CENTER_X,
        CENTER_Y - RADAR_RADIUS,
        GREEN
    );

    /* Approximate 45 and 135 degree lines */
    draw_line(
        CENTER_X,
        CENTER_Y,
        CENTER_X - 106,
        CENTER_Y - 106,
        GREEN
    );

    draw_line(
        CENTER_X,
        CENTER_Y,
        CENTER_X + 106,
        CENTER_Y - 106,
        GREEN
    );
}


void draw_point(int x, int y, unsigned short color)
{
    int i;
    int j;

    for (i = -2; i <= 2; i++)
    {
        for (j = -2; j <= 2; j++)
        {
            put_pixel(x + i, y + j, color);
        }
    }
}


void display_measurement(unsigned int angle,
                         unsigned int distance)
{
    double rad;
    int radius;
    int x;
    int y;

    if (distance < 2 || distance > 400)
        return;

    /* Convert distance 0..400 cm into 0..150 pixels */
    radius = (distance * RADAR_RADIUS) / MAX_DISTANCE;

    rad = angle * PI / 180.0;

    /*
     * 0 degrees   = left
     * 90 degrees  = top
     * 180 degrees = right
     */
    x = CENTER_X - (int)(radius * cos(rad));
    y = CENTER_Y - (int)(radius * sin(rad));

    draw_point(x, y, RED);
}


int main(void)
{
    unsigned int angle;
    unsigned int distance;

    printf("Radar 2D - VGA mode\n");

    clear_screen();
    draw_grid();

    while (1)
    {
        /*
         * Start a fresh radar image
         * for each forward scan.
         */
        clear_screen();
        draw_grid();

        /* 0 -> 180 degrees */
        for (angle = 0; angle <= 180; angle++)
        {
            IOWR(IP_SERVO_AVALON_0_BASE, 0, angle);

            /* 60 ms */
            usleep(40000);

            distance = IORD(
                TELEMETRE_US_INST_BASE,
                0
            );

            if (distance >= 2 && distance <= 400)
            {
                printf(
                    "%u deg -> %u cm\n",
                    angle,
                    distance
                );

                display_measurement(
                    angle,
                    distance
                );
            }
            else
            {
                printf(
                    "%u deg -> out of range\n",
                    angle
                );
            }
        }

        /* 180 -> 0 degrees */
        for (angle = 179; angle > 0; angle--)
        {
            IOWR(
                IP_SERVO_AVALON_0_BASE,
                0,
                angle
            );

            usleep(40000);

            distance = IORD(
                TELEMETRE_US_INST_BASE,
                0
            );

            if (distance >= 2 && distance <= 400)
            {
                printf(
                    "%u deg -> %u cm\n",
                    angle,
                    distance
                );

                display_measurement(
                    angle,
                    distance
                );
            }
        }
    }

    return 0;
}
