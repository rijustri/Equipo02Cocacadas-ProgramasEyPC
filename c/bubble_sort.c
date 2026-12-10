void bubble_sort(int a[], int n){
    int i,j;
    i=0;
    while(i<n-1){
        j=0;
        while(j<n-1-i){
            if(a[j]>a[j+1]){
                tmp=a[j];
                a[j]=a[j+1];
                a[j+1]=tmp;
                j++;
            }
        }
        i++;
    }
}
