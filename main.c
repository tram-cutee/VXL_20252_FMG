#include <stdio.h>

// a. Khai bao bien hang dung const
const int MAX_VALUE = 100;

// b. Khai bao bien global co khoi tao gia tri
int global_uninitialized = 42;

// c. Khai bao bien global khong khoi tao gia tri
int global_initialized;

// f. Khai bao 1 mang nguyen va 1 bien tuong ung
int arr[5] = {1, 2, 3, 4, 5};
int arr_var;

// g. Khai bao 1 union va 1 bien tuong ung
union Data{
    int i;
    float f;
};

// h. Khai bao 1 structure va 1 bien tuong ung
struct Point {
    int x;
    int y;
};
struct Point pt = {3, 7};

// n. Goi 1 ham trong cung ham main
int add(int a, int b) {
    return a + b;
}

// o. Khai báo hàm từ file khác
extern int helper_function(int x);

int main(){
    // d. Khai bao bien local
    int local_var = 10;

    // e. Khai bao bien static co khoi tao gia tri
    static int static_local = 5;

    // i. Cau lenh if else
    if(local_var > 5) {
        local_var = local_var + 1;
    } else {
        local_var = local_var - 1;
    }

    // j. Cau lenh switch-case
    switch (local_var) {
        case 0:
            local_var = 100;
            break;
        case 1:
            local_var = 200;
            break;
        default:
            local_var = 300;
            break;
    }

    // k. Cau lenh for
    for (int i = 0; i < 5; i++) {
        arr_var = arr[i] + i;
    }

    // m. Bien dang volatile
    volatile int vol_var = 0;

    // l. Cau lenh while
    int count = 0;
    while (count < 3) {
        count = count + 1;
        vol_var = vol_var + count;
    }

    // n. Goi mot ham trong cung file 
    int result = add(local_var, static_local);

    // o. Goi 1 ham trong 1 file khac
    int ext_result = helper_function(result);

    return ext_result;

}
