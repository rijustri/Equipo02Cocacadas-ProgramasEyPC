#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>
#include <string.h>

void contar(FILE *archivo, const char *nombre, long *total_lineas,
            long *total_palabras, long *total_bytes, int mostrar_nombre){

    long lineas=0;
    long palabras=0;
    long bytes=0;
    int en_palabra=0;
    int c;
    while((c=fgetc(archivo))!=EOF){
        bytes++;
        if (c=='\n'){
            lineas++;
        }
        if (isspace(c)){
            en_palabra=0;
        }else if(!en_palabra){
            en_palabra=1;
            palabras++;
        }
    }
    *total_lineas+=lineas;
    *total_palabras+=palabras;
    *total_bytes+=bytes;
    if(mostrar_nombre){
        printf("%7ld %7ld %7ld %s\n", lineas, palabras, bytes, nombre);
    } else {
        printf("%7ld %7ld %7ld\n", lineas, palabras, bytes);
    }
}

int main(int argc, char *argu[]){
    long total_lineas=0;
    long total_palabras=0;
    long total_bytes=0;
    int archivos_procesados=0;

    if(argc==1){
        contar(stdin, "", &total_lineas, &total_palabras, &total_bytes, 0);
        return 0;
    }

    for(int i=1; i<argc; i++){
        if(strcmp(argu[i], "-")==0){
            contar(stdin, "-", &total_lineas, &total_palabras, &total_bytes, 1);
            archivos_procesados++;
        } else {
            FILE *archivo=fopen(argu[i], "r");
            if(archivo==NULL){
                fprintf(stderr, "my_wc: No existe el archivo o el directorio\n", argu[i]);
                continue;
            }
            contar(archivo, argu[i], &total_lineas, &total_palabras, &total_bytes, 1);
            fclose(archivo);
            archivos_procesados++;
        }
    }
    if(archivos_procesados>1){
        printf("%7ld %7ld %7ld total\n", total_lineas, total_palabras, total_bytes);
    }
    return 0;
}
