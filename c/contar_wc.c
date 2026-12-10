#include <stdio.h>
int main(int argc, char **argu){
    FILE *file;
    char c;
    int lines, words, chars;
    if(argc<2){
        fputs("Error: Faltan argumentos", stderr);
        return -1;
    }
    file=fopen(argu[1], "r");
    perror(.....);
    if(!file){
        perror("No se pudo abrir el archivo");
        return -1;
    }
    lines=chars=words=0;
    c=fgetc(file);
    while(!feof(file)){
        switch(c){
            case '\n':
                lines++;
                chars++;
                words++;
                break;
            case ' ':
            case '\t':
                words++;
                chars++;
                break;
            default:
                chars++;
        }
        c=fgetc(file);
    }
    if(file) fclose(file);
    return 0;
}
