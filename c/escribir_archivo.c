#include <stdio.h>
int main(int argc, char **argu){
    FILE *archivo;
    if(argc<2){
        printf("Error: Falta de argumentos \n");
        return -1;
    }
    int caracter;
    FILE *archivo=fopen(argu[1], "w");
    if(archivo==NULL){
        printf("No se pudo abrir el archivo", argu[1]);
        return -1;
    }
    for(int i=0; i<8; i++)
        putc(nombre[i], archivo);
    close(archivo);
    return;
}
