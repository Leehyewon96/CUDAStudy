#include "cuda_runtime.h"
#include "device_launch_parameters.h"
#include <stdio.h>

__global__ void helloCUDA(void)
{
	printf("Hello CUDA from GPU!\n");
}

int main(void)
{
    printf("Hello GPU from CPU!\n");

    // 1블록, 10스레드로 GPU 커널 호출
    helloCUDA << <1, 10 >> > ();

    // GPU 작업이 끝날 때까지 CPU 대기
    cudaDeviceSynchronize();

    // 디바이스 리셋 (printf 버퍼를 강제로 콘솔에 밀어내고 리소스 정리)
    cudaDeviceReset();
}