void primos(int a[], int tam){
    int i=0;
    while(i<tam){
        if(es_primo(a[i])==1){
            print_int(a[i]);
            print_str("\n");
        }
        i++;
    }
}
