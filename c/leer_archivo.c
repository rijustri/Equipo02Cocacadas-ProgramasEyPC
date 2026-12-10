#include <stdio.h>
int main(int argc, char **argu){
    if(argc<2){
        printf("Error: Falta de argumentos \n");
        return -1;
    }
    int caracter;
    FILE *archivo=fopen(argu[1], "r");
    if(archivo==NULL){
        printf("No se pudo abrir el archivo", argu[1]);
        return -1;
    }
    while((caracter=fgetc(archivo)) != EOF){
        putchar(caracter);
    }
    fclose(archivo);
    return 0;
}
