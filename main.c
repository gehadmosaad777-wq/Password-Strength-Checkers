#include <stdio.h>

int getLength(char password[]) {

    int length = 0;

    while (password[length] != '\0')
        length++;

    return length;
}

void checkPassword(char password[]) {

    int length = getLength(password);
    int lower = 0, upper = 0, digit = 0, special = 0;
    int score, i;
    char c;

    if (length > 64) {
        printf("Maximum password length is 64 characters.\n");
        return;
    }

    for (i = 0; i < length; i++) {
        c = password[i];

        if (c >= 'a' && c <= 'z') lower = 1;
        else if (c >= 'A' && c <= 'Z') upper = 1;
        else if (c >= '0' && c <= '9') digit = 1;
        else if (c >= '!' && c <= '~') special = 1;
    }

    score = lower + upper + digit + special;

    if (length >= 8)
        score++;

    switch (score) {
    case 0 ... 2:
        printf("Strength: Weak\n");
        break;
    case 3 ... 4:
        printf("Strength: Moderate\n");
        break;
    case 5:
        printf("Strength: Strong\n");
        break;
    }
}

int main(void) {
    
    char password[65]; // 64 + '\0'

    printf("Enter a password: ");

    scanf("%64s", password);

    checkPassword(password);

    getchar(); getchar();

    return 0;
}