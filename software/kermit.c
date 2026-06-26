//#include <avr/io.h>
//#include <string.h>
// честно признаюсь, это навайбкодил, потому что лень

#define MARK 0x01       // Символ SOH (Ctrl+A) - начало пакета Kermit
#define MAX_RAM 4096    // Максимальный размер ОЗУ для файла
char *file_ram=(char*)ram_segment;
int file_len = 0;

// Ожидание байта с таймаутом (адаптируйте под ваш таймер/UART)
int uart_getc_timeout(void)
{
long timeout = 2000000; // Примерный программный таймаут
while (!(UCSR0A & (1 << RXC0)))
    {
    if (--timeout == 0) return -1; 
    }
return UDR0;
}


// Функция отправки правильного ACK-пакета с честной чексуммой
void send_kermit_ack(char seq)
{
char len_char = 3 + 32; // Длина = 3 (поля SEQ, TYPE, DATA) + смещение 32
char type = 'Y';           // 'Y' означает ACK
    
// Считаем чексумму по стандарту Kermit:
// Суммируются все символы от LEN до конца данных (в ACK данных нет, только LEN, SEQ, TYPE)
int sum = len_char + seq + type;
    
// Специфический алгоритм свертки Kermit для 1-байтовой чексуммы
int chk = (sum + ((sum & 0xC0) >> 6)) & 0x3F;
char chk_char = chk + 32;  // Переводим в печатный ASCII
    
// Отправляем пакет в линию
putchar(MARK);
putchar(len_char);
putchar(seq);
putchar(type);
putchar(chk_char);
}


// Ультра-компактный приемник Kermit с поддержкой TeraTerm
char kermit_receive(void) {
char pkt[100];
int ch=MARK;
int len_char;
int len;
char i;
char b;
char seq;
char type;
char d_len;
char byte;
char init=0;

file_len = 0;

while (1)
    {
    if(init) ch = uart_getc_timeout();
    else init=1;
    if (ch == -1) return 0; // Выход по таймауту
    if (ch != MARK) continue;

    len_char = uart_getc_timeout();
    if (len_char == -1) return 0;
    len = len_char - 32; 

    // Защита от переполнения локального буфера пакета
    if (len > 95) len = 95; 

    for (i = 0; i < len; i++)
        {
        b = uart_getc_timeout();
        if (b == -1) return 0;
        pkt[i] = b;
        };

    seq = pkt[0];      
    type = pkt[1];      
    d_len = len - 3;    

    if (type == 'S')
        {
        // Инициализация связи — отвечаем правильным ACK
        send_kermit_ack(seq);
        } 
    else if (type == 'D')
        {
        // Данные файла — разэкранируем и пишем в ОЗУ
        for (i = 2; i < 2 + d_len; i++)
            {
            byte = pkt[i];
            if (byte == '#')
                { 
                i++;
                byte = pkt[i];
                if (byte!='#') byte = byte ^ 0x40; // а тут нейронка сделала ошибку, исправил
                // в логику они пока умеют не настолько хорошо
                };
            if (file_len < MAX_RAM)
                {
                file_ram[(file_len++)^1] = byte;
                }
            else
                {
                return 0; // Переполнение RAM
                };
            };
        send_kermit_ack(seq); // Подтверждаем блок данных
        } 
    else if (type == 'Z')
        {
        // Конец файла (EOF) — TeraTerm ждет этот ACK больше всего!
        send_kermit_ack(seq);
        // Не выходим сразу, так как следом пойдет пакет 'B'
        }
    else if (type == 'B')
        {
        // Конец сессии передачи (Break)
        send_kermit_ack(seq); // Отвечаем ACK на 'B'
        return 1; // Все пакеты приняты, Tera Term успешно закроет окно!
        }
    else
        {
        // На любой другой неизвестный пакет (например, 'A' - атрибуты) тоже отвечаем ACK
        send_kermit_ack(seq);
        };
    };
}
