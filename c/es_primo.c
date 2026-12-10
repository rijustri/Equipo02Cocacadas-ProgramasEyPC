bool es_Primo(int n){
    if(n<=1) return false;
    int i=2;
    while(i<=n/2){
        bool t1=(n%i==0);
        if(t1) return false;
        i++;
    }
    return true;
}
