#include "xil_io.h"
#include "xil_printf.h"
#include "sleep.h"
#include "xparameters.h"
#include "xuartps_hw.h"

#define COUNTER_BASEADDR  0x43C00000U

#define REG_CONTROL       0x00U
#define REG_COUNT         0x04U
#define REG_PERIOD        0x08U
#define REG_STATUS        0x0CU
#define REG_ID            0x10U

#define CONTROL_ENABLE    0x01U
#define CONTROL_UP        0x02U
#define CONTROL_RESET     0x04U

static int counter_running = 1;
static int direction_up = 1;

static void write_control(void)
{
    u32 control = (counter_running ? CONTROL_ENABLE : 0U) |
                  (direction_up ? CONTROL_UP : 0U);
    Xil_Out32(COUNTER_BASEADDR + REG_CONTROL, control);
}

static void print_help(void)
{
    xil_printf("Comandos UART (una tecla):\r\n");
    xil_printf("  U = sentido ascendente\r\n");
    xil_printf("  D = sentido descendente\r\n");
    xil_printf("  S = iniciar/reanudar\r\n");
    xil_printf("  P = pausar\r\n");
    xil_printf("  R = reiniciar y pausar\r\n");
    xil_printf("  ? = mostrar esta ayuda\r\n\r\n");
}

static void handle_command(char command)
{
    if (command >= 'a' && command <= 'z') {
        command = (char)(command - 'a' + 'A');
    }

    switch (command) {
    case 'U':
        direction_up = 1;
        write_control();
        xil_printf("Direccion: ascendente\r\n");
        break;
    case 'D':
        direction_up = 0;
        write_control();
        xil_printf("Direccion: descendente\r\n");
        break;
    case 'S':
        counter_running = 1;
        write_control();
        xil_printf("Contador en marcha\r\n");
        break;
    case 'P':
        counter_running = 0;
        write_control();
        xil_printf("Contador pausado\r\n");
        break;
    case 'R':
        counter_running = 0;
        Xil_Out32(COUNTER_BASEADDR + REG_CONTROL,
                  CONTROL_RESET | (direction_up ? CONTROL_UP : 0U));
        write_control();
        xil_printf("Contador reiniciado y pausado\r\n");
        break;
    case '?':
        print_help();
        break;
    default:
        xil_printf("Comando no valido: %c (usa ? para ayuda)\r\n", command);
        break;
    }
}

int main(void)
{
    u32 count;
    u32 status;
    u32 id;
    char command;

    /* Verifica que estamos hablando con el IP esperado. */
    id = Xil_In32(COUNTER_BASEADDR + REG_ID);
    xil_printf("Counter IP ID: 0x%08x\r\n", (unsigned int)id);

    /* FCLK_CLK0 es de 100 MHz: 100 millones de ciclos equivalen a 1 s. */
    Xil_Out32(COUNTER_BASEADDR + REG_PERIOD, 100000000U);

    /* Reinicia el contador y comienza en sentido ascendente. */
    counter_running = 1;
    direction_up = 1;
    Xil_Out32(COUNTER_BASEADDR + REG_CONTROL, CONTROL_RESET | CONTROL_UP);
    write_control();

    print_help();

    while (1) {
        /* La comprobacion evita bloquear el monitoreo cuando no llegan bytes. */
        if (XUartPs_IsReceiveData(STDIN_BASEADDRESS)) {
            command = (char)XUartPs_RecvByte(STDIN_BASEADDRESS);
            if (command != '\r' && command != '\n') {
                xil_printf("\r\n> %c\r\n", command);
                handle_command(command);
            }
        }

        count = Xil_In32(COUNTER_BASEADDR + REG_COUNT);
        status = Xil_In32(COUNTER_BASEADDR + REG_STATUS);

        xil_printf("COUNT=%u STATUS=0x%08x\r\n",
                   (unsigned int)count,
                   (unsigned int)status);

        usleep(250000U);
    }

    return 0;
}
