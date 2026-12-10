#include <stdio.h>
int main(int argc, char **argu){
    if(argc<2){
        printf("Error: Falta de argumentos \n");
        return 1;
    }
    for(i=0; i<argc; i++){
        printf("%s\n", argu[i]);
    }
    return 0;
}
