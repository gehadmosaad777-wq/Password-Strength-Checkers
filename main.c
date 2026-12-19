/* Reads a password and rates it as Weak, Moderate or Strong
 One point for each of : lowercase letter, uppercase letter, digit,
 special character, and a length of at least 8. Score goes from 0 to 5.
 */
#include <stdio.h>
// function counts the characters in a string (without '\0') and the output will be the length of the string (int).
int getLength(char password[]) {
    int length = 0;
// go on until we reach the end of the string
    while (password[length] != '\0')
        length++;
    return length;
}
// function gives the password a score and prints Weak, Moderate or Strong & it is a void so no return and the result is printed on the screen.
void checkPassword(char password[]) {
    int length = getLength(password);
// lower, upper, digit and special become 1 when that type is found
    int lower = 0, upper = 0, digit = 0, special = 0 , score, i;
    char c;
// look at every character
    for (i = 0; i < length; i++) {
        c = password[i];

        if (c >= 'a' && c <= 'z') lower = 1;
        else if (c >= 'A' && c <= 'Z') upper = 1;
        else if (c >= '0' && c <= '9') digit = 1;
        else if (c >= '!' && c <= '~') special = 1;   
// any other visible symbol
    }
// 1 point for each type found (0 to 4)
    score = lower + upper + digit + special;
// 1 more point for 8 characters or more, so the maximum is 5
    if (length >= 8) score++;
// 0-2 weak, 3-4 moderate, 5 strong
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
// in main we ask the user for a password and sends it to checkPassword and there is no input so the output is 0 when the program ends normally.
int main() {
    
    char password[65]; // 64 + '\0'

    printf("Enter a password: ");
    scanf("%64s", password);   
// one word, at most 64 characters
    checkPassword(password);
// the first getchar takes the Enter left by scanf,
// the second one waits for Enter so the window stays open
    getchar(); getchar();
    return 0;
}