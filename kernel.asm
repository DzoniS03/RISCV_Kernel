
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	0000c117          	auipc	sp,0xc
    80000004:	88813103          	ld	sp,-1912(sp) # 8000b888 <_GLOBAL_OFFSET_TABLE_+0x20>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	62c060ef          	jal	ra,80006648 <start>

0000000080000020 <spin>:
    80000020:	0000006f          	j	80000020 <spin>
	...

0000000080001000 <supervisorTrap>:
.extern handleSupervisorTrap
.global supervisorTrap
.align 4
supervisorTrap:
    addi sp, sp, -256
    80001000:	f0010113          	addi	sp,sp,-256
    .irp index, 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
    sd x\index, \index * 8(sp)
    .endr
    80001004:	00013023          	sd	zero,0(sp)
    80001008:	00113423          	sd	ra,8(sp)
    8000100c:	00213823          	sd	sp,16(sp)
    80001010:	00313c23          	sd	gp,24(sp)
    80001014:	02413023          	sd	tp,32(sp)
    80001018:	02513423          	sd	t0,40(sp)
    8000101c:	02613823          	sd	t1,48(sp)
    80001020:	02713c23          	sd	t2,56(sp)
    80001024:	04813023          	sd	s0,64(sp)
    80001028:	04913423          	sd	s1,72(sp)
    8000102c:	04a13823          	sd	a0,80(sp)
    80001030:	04b13c23          	sd	a1,88(sp)
    80001034:	06c13023          	sd	a2,96(sp)
    80001038:	06d13423          	sd	a3,104(sp)
    8000103c:	06e13823          	sd	a4,112(sp)
    80001040:	06f13c23          	sd	a5,120(sp)
    80001044:	09013023          	sd	a6,128(sp)
    80001048:	09113423          	sd	a7,136(sp)
    8000104c:	09213823          	sd	s2,144(sp)
    80001050:	09313c23          	sd	s3,152(sp)
    80001054:	0b413023          	sd	s4,160(sp)
    80001058:	0b513423          	sd	s5,168(sp)
    8000105c:	0b613823          	sd	s6,176(sp)
    80001060:	0b713c23          	sd	s7,184(sp)
    80001064:	0d813023          	sd	s8,192(sp)
    80001068:	0d913423          	sd	s9,200(sp)
    8000106c:	0da13823          	sd	s10,208(sp)
    80001070:	0db13c23          	sd	s11,216(sp)
    80001074:	0fc13023          	sd	t3,224(sp)
    80001078:	0fd13423          	sd	t4,232(sp)
    8000107c:	0fe13823          	sd	t5,240(sp)
    80001080:	0ff13c23          	sd	t6,248(sp)

    mv a0, sp
    80001084:	00010513          	mv	a0,sp
    call handleSupervisorTrap
    80001088:	25d010ef          	jal	ra,80002ae4 <handleSupervisorTrap>

    .irp index, 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
    ld x\index, \index * 8(sp)
    .endr
    8000108c:	00013003          	ld	zero,0(sp)
    80001090:	00813083          	ld	ra,8(sp)
    80001094:	01013103          	ld	sp,16(sp)
    80001098:	01813183          	ld	gp,24(sp)
    8000109c:	02013203          	ld	tp,32(sp)
    800010a0:	02813283          	ld	t0,40(sp)
    800010a4:	03013303          	ld	t1,48(sp)
    800010a8:	03813383          	ld	t2,56(sp)
    800010ac:	04013403          	ld	s0,64(sp)
    800010b0:	04813483          	ld	s1,72(sp)
    800010b4:	05013503          	ld	a0,80(sp)
    800010b8:	05813583          	ld	a1,88(sp)
    800010bc:	06013603          	ld	a2,96(sp)
    800010c0:	06813683          	ld	a3,104(sp)
    800010c4:	07013703          	ld	a4,112(sp)
    800010c8:	07813783          	ld	a5,120(sp)
    800010cc:	08013803          	ld	a6,128(sp)
    800010d0:	08813883          	ld	a7,136(sp)
    800010d4:	09013903          	ld	s2,144(sp)
    800010d8:	09813983          	ld	s3,152(sp)
    800010dc:	0a013a03          	ld	s4,160(sp)
    800010e0:	0a813a83          	ld	s5,168(sp)
    800010e4:	0b013b03          	ld	s6,176(sp)
    800010e8:	0b813b83          	ld	s7,184(sp)
    800010ec:	0c013c03          	ld	s8,192(sp)
    800010f0:	0c813c83          	ld	s9,200(sp)
    800010f4:	0d013d03          	ld	s10,208(sp)
    800010f8:	0d813d83          	ld	s11,216(sp)
    800010fc:	0e013e03          	ld	t3,224(sp)
    80001100:	0e813e83          	ld	t4,232(sp)
    80001104:	0f013f03          	ld	t5,240(sp)
    80001108:	0f813f83          	ld	t6,248(sp)
    addi sp, sp, 256
    8000110c:	10010113          	addi	sp,sp,256

    80001110:	10200073          	sret
	...

0000000080001120 <_ZN3TCB13contextSwitchEPNS_7ContextES1_>:
.global _ZN3TCB13contextSwitchEPNS_7ContextES1_
.type _ZN3TCB13contextSwitchEPNS_7ContextES1_, @function
_ZN3TCB13contextSwitchEPNS_7ContextES1_:
    # a0 = &old->context
    # a1 = &running->context
    sd ra, 0 * 8(a0)
    80001120:	00153023          	sd	ra,0(a0) # 1000 <_entry-0x7ffff000>
    sd sp, 1 * 8(a0)
    80001124:	00253423          	sd	sp,8(a0)

    ld ra, 0 * 8(a1)
    80001128:	0005b083          	ld	ra,0(a1)
    ld sp, 1 * 8(a1)
    8000112c:	0085b103          	ld	sp,8(a1)

    80001130:	00008067          	ret

0000000080001134 <copy_and_swap>:
# a1 holds expected value
# a2 holds desired value
# a0 holds return value, 0 if successful, !0 otherwise
.global copy_and_swap
copy_and_swap:
    lr.w t0, (a0)          # Load original value.
    80001134:	100522af          	lr.w	t0,(a0)
    bne t0, a1, fail       # Doesn’t match, so fail.
    80001138:	00b29a63          	bne	t0,a1,8000114c <fail>
    sc.w t0, a2, (a0)      # Try to update.
    8000113c:	18c522af          	sc.w	t0,a2,(a0)
    bnez t0, copy_and_swap # Retry if store-conditional failed.
    80001140:	fe029ae3          	bnez	t0,80001134 <copy_and_swap>
    li a0, 0               # Set return to success.
    80001144:	00000513          	li	a0,0
    jr ra                  # Return.
    80001148:	00008067          	ret

000000008000114c <fail>:
    fail:
    li a0, 1               # Set return to failure.
    8000114c:	00100513          	li	a0,1
    80001150:	00008067          	ret

0000000080001154 <_ZL7syscallmmmm>:
#include "../h/syscall_c.h"

#include "../h/print.hpp"
#include "../lib/console.h"

static uint64 syscall(uint64 op_code, uint64 arg1 = 0, uint64 arg2 = 0, uint64 arg3 = 0) {
    80001154:	ff010113          	addi	sp,sp,-16
    80001158:	00813423          	sd	s0,8(sp)
    8000115c:	01010413          	addi	s0,sp,16

    register uint64 r0 asm("a0") = op_code;
    register uint64 r1 asm("a1") = arg1;
    register uint64 r2 asm("a2") = arg2;
    register uint64 r3 asm("a3") = arg3;
    asm volatile ("ecall" : "+r"(r0) : "r"(r1), "r"(r2), "r"(r3) : "memory");
    80001160:	00000073          	ecall
    return r0;
}
    80001164:	00813403          	ld	s0,8(sp)
    80001168:	01010113          	addi	sp,sp,16
    8000116c:	00008067          	ret

0000000080001170 <_Z9mem_allocm>:

// 0x01
void* mem_alloc(size_t size) {
    80001170:	ff010113          	addi	sp,sp,-16
    80001174:	00113423          	sd	ra,8(sp)
    80001178:	00813023          	sd	s0,0(sp)
    8000117c:	01010413          	addi	s0,sp,16
    size_t num_of_blocks = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    80001180:	03f50593          	addi	a1,a0,63
    return (void*) syscall(MEM_ALLOC, num_of_blocks);
    80001184:	00000693          	li	a3,0
    80001188:	00000613          	li	a2,0
    8000118c:	0065d593          	srli	a1,a1,0x6
    80001190:	00100513          	li	a0,1
    80001194:	00000097          	auipc	ra,0x0
    80001198:	fc0080e7          	jalr	-64(ra) # 80001154 <_ZL7syscallmmmm>
}
    8000119c:	00813083          	ld	ra,8(sp)
    800011a0:	00013403          	ld	s0,0(sp)
    800011a4:	01010113          	addi	sp,sp,16
    800011a8:	00008067          	ret

00000000800011ac <_Z8mem_freePv>:

// 0x02
int mem_free(void* ptr) {
    if (ptr == nullptr) return -1;
    800011ac:	04050063          	beqz	a0,800011ec <_Z8mem_freePv+0x40>
int mem_free(void* ptr) {
    800011b0:	ff010113          	addi	sp,sp,-16
    800011b4:	00113423          	sd	ra,8(sp)
    800011b8:	00813023          	sd	s0,0(sp)
    800011bc:	01010413          	addi	s0,sp,16
    800011c0:	00050593          	mv	a1,a0
    return (int) syscall(MEM_FREE, (uint64) ptr);
    800011c4:	00000693          	li	a3,0
    800011c8:	00000613          	li	a2,0
    800011cc:	00200513          	li	a0,2
    800011d0:	00000097          	auipc	ra,0x0
    800011d4:	f84080e7          	jalr	-124(ra) # 80001154 <_ZL7syscallmmmm>
    800011d8:	0005051b          	sext.w	a0,a0
}
    800011dc:	00813083          	ld	ra,8(sp)
    800011e0:	00013403          	ld	s0,0(sp)
    800011e4:	01010113          	addi	sp,sp,16
    800011e8:	00008067          	ret
    if (ptr == nullptr) return -1;
    800011ec:	fff00513          	li	a0,-1
}
    800011f0:	00008067          	ret

00000000800011f4 <_Z13thread_createPP7_threadPFvPvES2_>:

// 0x11
int thread_create(thread_t* handle, void(start_routine)(void*), void* arg) {
    if (handle == nullptr) return -1;
    800011f4:	04050063          	beqz	a0,80001234 <_Z13thread_createPP7_threadPFvPvES2_+0x40>
int thread_create(thread_t* handle, void(start_routine)(void*), void* arg) {
    800011f8:	ff010113          	addi	sp,sp,-16
    800011fc:	00113423          	sd	ra,8(sp)
    80001200:	00813023          	sd	s0,0(sp)
    80001204:	01010413          	addi	s0,sp,16
    80001208:	00060693          	mv	a3,a2
    return (int) syscall(THREAD_CREATE, (uint64) handle, (uint64) start_routine, (uint64) arg);
    8000120c:	00058613          	mv	a2,a1
    80001210:	00050593          	mv	a1,a0
    80001214:	01100513          	li	a0,17
    80001218:	00000097          	auipc	ra,0x0
    8000121c:	f3c080e7          	jalr	-196(ra) # 80001154 <_ZL7syscallmmmm>
    80001220:	0005051b          	sext.w	a0,a0
}
    80001224:	00813083          	ld	ra,8(sp)
    80001228:	00013403          	ld	s0,0(sp)
    8000122c:	01010113          	addi	sp,sp,16
    80001230:	00008067          	ret
    if (handle == nullptr) return -1;
    80001234:	fff00513          	li	a0,-1
}
    80001238:	00008067          	ret

000000008000123c <_Z11thread_exitv>:

int thread_exit() {
    8000123c:	ff010113          	addi	sp,sp,-16
    80001240:	00113423          	sd	ra,8(sp)
    80001244:	00813023          	sd	s0,0(sp)
    80001248:	01010413          	addi	s0,sp,16
    return (int) syscall(THREAD_EXIT);
    8000124c:	00000693          	li	a3,0
    80001250:	00000613          	li	a2,0
    80001254:	00000593          	li	a1,0
    80001258:	01200513          	li	a0,18
    8000125c:	00000097          	auipc	ra,0x0
    80001260:	ef8080e7          	jalr	-264(ra) # 80001154 <_ZL7syscallmmmm>
}
    80001264:	0005051b          	sext.w	a0,a0
    80001268:	00813083          	ld	ra,8(sp)
    8000126c:	00013403          	ld	s0,0(sp)
    80001270:	01010113          	addi	sp,sp,16
    80001274:	00008067          	ret

0000000080001278 <_Z15thread_dispatchv>:

// 0x13
void thread_dispatch() {
    80001278:	ff010113          	addi	sp,sp,-16
    8000127c:	00113423          	sd	ra,8(sp)
    80001280:	00813023          	sd	s0,0(sp)
    80001284:	01010413          	addi	s0,sp,16
    syscall(THREAD_DISPATCH);
    80001288:	00000693          	li	a3,0
    8000128c:	00000613          	li	a2,0
    80001290:	00000593          	li	a1,0
    80001294:	01300513          	li	a0,19
    80001298:	00000097          	auipc	ra,0x0
    8000129c:	ebc080e7          	jalr	-324(ra) # 80001154 <_ZL7syscallmmmm>
}
    800012a0:	00813083          	ld	ra,8(sp)
    800012a4:	00013403          	ld	s0,0(sp)
    800012a8:	01010113          	addi	sp,sp,16
    800012ac:	00008067          	ret

00000000800012b0 <_Z8sem_openPP4_semj>:

// 0x21
int sem_open(sem_t* handle, unsigned init) {
    800012b0:	ff010113          	addi	sp,sp,-16
    800012b4:	00113423          	sd	ra,8(sp)
    800012b8:	00813023          	sd	s0,0(sp)
    800012bc:	01010413          	addi	s0,sp,16
    return (int) syscall(SEM_OPEN, (uint64) handle, (uint64) init);
    800012c0:	00000693          	li	a3,0
    800012c4:	02059613          	slli	a2,a1,0x20
    800012c8:	02065613          	srli	a2,a2,0x20
    800012cc:	00050593          	mv	a1,a0
    800012d0:	02100513          	li	a0,33
    800012d4:	00000097          	auipc	ra,0x0
    800012d8:	e80080e7          	jalr	-384(ra) # 80001154 <_ZL7syscallmmmm>
}
    800012dc:	0005051b          	sext.w	a0,a0
    800012e0:	00813083          	ld	ra,8(sp)
    800012e4:	00013403          	ld	s0,0(sp)
    800012e8:	01010113          	addi	sp,sp,16
    800012ec:	00008067          	ret

00000000800012f0 <_Z9sem_closeP4_sem>:

// 0x22
int sem_close(sem_t handle) {
    800012f0:	ff010113          	addi	sp,sp,-16
    800012f4:	00113423          	sd	ra,8(sp)
    800012f8:	00813023          	sd	s0,0(sp)
    800012fc:	01010413          	addi	s0,sp,16
    80001300:	00050593          	mv	a1,a0
    return (int) syscall(SEM_CLOSE, (uint64) handle);
    80001304:	00000693          	li	a3,0
    80001308:	00000613          	li	a2,0
    8000130c:	02200513          	li	a0,34
    80001310:	00000097          	auipc	ra,0x0
    80001314:	e44080e7          	jalr	-444(ra) # 80001154 <_ZL7syscallmmmm>
}
    80001318:	0005051b          	sext.w	a0,a0
    8000131c:	00813083          	ld	ra,8(sp)
    80001320:	00013403          	ld	s0,0(sp)
    80001324:	01010113          	addi	sp,sp,16
    80001328:	00008067          	ret

000000008000132c <_Z8sem_waitP4_sem>:

// 0x23
int sem_wait(sem_t id) {
    8000132c:	ff010113          	addi	sp,sp,-16
    80001330:	00113423          	sd	ra,8(sp)
    80001334:	00813023          	sd	s0,0(sp)
    80001338:	01010413          	addi	s0,sp,16
    8000133c:	00050593          	mv	a1,a0
    return (int) syscall(SEM_WAIT, (uint64) id);
    80001340:	00000693          	li	a3,0
    80001344:	00000613          	li	a2,0
    80001348:	02300513          	li	a0,35
    8000134c:	00000097          	auipc	ra,0x0
    80001350:	e08080e7          	jalr	-504(ra) # 80001154 <_ZL7syscallmmmm>
}
    80001354:	0005051b          	sext.w	a0,a0
    80001358:	00813083          	ld	ra,8(sp)
    8000135c:	00013403          	ld	s0,0(sp)
    80001360:	01010113          	addi	sp,sp,16
    80001364:	00008067          	ret

0000000080001368 <_Z10sem_signalP4_sem>:

// 0x24
int sem_signal(sem_t id) {
    80001368:	ff010113          	addi	sp,sp,-16
    8000136c:	00113423          	sd	ra,8(sp)
    80001370:	00813023          	sd	s0,0(sp)
    80001374:	01010413          	addi	s0,sp,16
    80001378:	00050593          	mv	a1,a0
    return (int) syscall(SEM_SIGNAL, (uint64) id);
    8000137c:	00000693          	li	a3,0
    80001380:	00000613          	li	a2,0
    80001384:	02400513          	li	a0,36
    80001388:	00000097          	auipc	ra,0x0
    8000138c:	dcc080e7          	jalr	-564(ra) # 80001154 <_ZL7syscallmmmm>
}
    80001390:	0005051b          	sext.w	a0,a0
    80001394:	00813083          	ld	ra,8(sp)
    80001398:	00013403          	ld	s0,0(sp)
    8000139c:	01010113          	addi	sp,sp,16
    800013a0:	00008067          	ret

00000000800013a4 <_Z10sem_wait_nP4_semj>:

// 0x25
int sem_wait_n(sem_t id, unsigned n) {
    800013a4:	ff010113          	addi	sp,sp,-16
    800013a8:	00113423          	sd	ra,8(sp)
    800013ac:	00813023          	sd	s0,0(sp)
    800013b0:	01010413          	addi	s0,sp,16
    return (int) syscall(SEM_WAIT_N, (uint64) id, (uint64) n);;
    800013b4:	00000693          	li	a3,0
    800013b8:	02059613          	slli	a2,a1,0x20
    800013bc:	02065613          	srli	a2,a2,0x20
    800013c0:	00050593          	mv	a1,a0
    800013c4:	02500513          	li	a0,37
    800013c8:	00000097          	auipc	ra,0x0
    800013cc:	d8c080e7          	jalr	-628(ra) # 80001154 <_ZL7syscallmmmm>
}
    800013d0:	0005051b          	sext.w	a0,a0
    800013d4:	00813083          	ld	ra,8(sp)
    800013d8:	00013403          	ld	s0,0(sp)
    800013dc:	01010113          	addi	sp,sp,16
    800013e0:	00008067          	ret

00000000800013e4 <_Z12sem_signal_nP4_semj>:

// 0x26
int sem_signal_n(sem_t id, unsigned n) {
    800013e4:	ff010113          	addi	sp,sp,-16
    800013e8:	00113423          	sd	ra,8(sp)
    800013ec:	00813023          	sd	s0,0(sp)
    800013f0:	01010413          	addi	s0,sp,16
    return (int) syscall(SEM_SIGNAL_N, (uint64) id, (uint64) n);
    800013f4:	00000693          	li	a3,0
    800013f8:	02059613          	slli	a2,a1,0x20
    800013fc:	02065613          	srli	a2,a2,0x20
    80001400:	00050593          	mv	a1,a0
    80001404:	02600513          	li	a0,38
    80001408:	00000097          	auipc	ra,0x0
    8000140c:	d4c080e7          	jalr	-692(ra) # 80001154 <_ZL7syscallmmmm>
}
    80001410:	0005051b          	sext.w	a0,a0
    80001414:	00813083          	ld	ra,8(sp)
    80001418:	00013403          	ld	s0,0(sp)
    8000141c:	01010113          	addi	sp,sp,16
    80001420:	00008067          	ret

0000000080001424 <_Z10time_sleepm>:

// 0x31
int time_sleep (time_t) {
    80001424:	ff010113          	addi	sp,sp,-16
    80001428:	00813423          	sd	s0,8(sp)
    8000142c:	01010413          	addi	s0,sp,16
    return 0;
}
    80001430:	00000513          	li	a0,0
    80001434:	00813403          	ld	s0,8(sp)
    80001438:	01010113          	addi	sp,sp,16
    8000143c:	00008067          	ret

0000000080001440 <_Z4getcv>:

// 0x41
char getc() {
    80001440:	ff010113          	addi	sp,sp,-16
    80001444:	00113423          	sd	ra,8(sp)
    80001448:	00813023          	sd	s0,0(sp)
    8000144c:	01010413          	addi	s0,sp,16
    return (char) syscall(GETC);
    80001450:	00000693          	li	a3,0
    80001454:	00000613          	li	a2,0
    80001458:	00000593          	li	a1,0
    8000145c:	04100513          	li	a0,65
    80001460:	00000097          	auipc	ra,0x0
    80001464:	cf4080e7          	jalr	-780(ra) # 80001154 <_ZL7syscallmmmm>
}
    80001468:	0ff57513          	andi	a0,a0,255
    8000146c:	00813083          	ld	ra,8(sp)
    80001470:	00013403          	ld	s0,0(sp)
    80001474:	01010113          	addi	sp,sp,16
    80001478:	00008067          	ret

000000008000147c <_Z4putcc>:

// 0x42
void putc(char c) {
    8000147c:	ff010113          	addi	sp,sp,-16
    80001480:	00113423          	sd	ra,8(sp)
    80001484:	00813023          	sd	s0,0(sp)
    80001488:	01010413          	addi	s0,sp,16
    8000148c:	00050593          	mv	a1,a0
    syscall(PUTC, (uint64) c);
    80001490:	00000693          	li	a3,0
    80001494:	00000613          	li	a2,0
    80001498:	04200513          	li	a0,66
    8000149c:	00000097          	auipc	ra,0x0
    800014a0:	cb8080e7          	jalr	-840(ra) # 80001154 <_ZL7syscallmmmm>
}
    800014a4:	00813083          	ld	ra,8(sp)
    800014a8:	00013403          	ld	s0,0(sp)
    800014ac:	01010113          	addi	sp,sp,16
    800014b0:	00008067          	ret

00000000800014b4 <_Z13get_thread_idv>:

// 0x50
int get_thread_id() {
    800014b4:	ff010113          	addi	sp,sp,-16
    800014b8:	00113423          	sd	ra,8(sp)
    800014bc:	00813023          	sd	s0,0(sp)
    800014c0:	01010413          	addi	s0,sp,16
    return (int) syscall(GET_THREAD_ID);
    800014c4:	00000693          	li	a3,0
    800014c8:	00000613          	li	a2,0
    800014cc:	00000593          	li	a1,0
    800014d0:	05000513          	li	a0,80
    800014d4:	00000097          	auipc	ra,0x0
    800014d8:	c80080e7          	jalr	-896(ra) # 80001154 <_ZL7syscallmmmm>
}
    800014dc:	0005051b          	sext.w	a0,a0
    800014e0:	00813083          	ld	ra,8(sp)
    800014e4:	00013403          	ld	s0,0(sp)
    800014e8:	01010113          	addi	sp,sp,16
    800014ec:	00008067          	ret

00000000800014f0 <_Z11thread_joinP7_thread>:

// 0x51
void thread_join(thread_t handle) {
    800014f0:	ff010113          	addi	sp,sp,-16
    800014f4:	00113423          	sd	ra,8(sp)
    800014f8:	00813023          	sd	s0,0(sp)
    800014fc:	01010413          	addi	s0,sp,16
    80001500:	00050593          	mv	a1,a0
    syscall(THREAD_JOIN, (uint64) handle);
    80001504:	00000693          	li	a3,0
    80001508:	00000613          	li	a2,0
    8000150c:	05100513          	li	a0,81
    80001510:	00000097          	auipc	ra,0x0
    80001514:	c44080e7          	jalr	-956(ra) # 80001154 <_ZL7syscallmmmm>
}
    80001518:	00813083          	ld	ra,8(sp)
    8000151c:	00013403          	ld	s0,0(sp)
    80001520:	01010113          	addi	sp,sp,16
    80001524:	00008067          	ret

0000000080001528 <_ZL9fibonaccim>:
        }
    }
}

static uint64 fibonacci(uint64 n)
{
    80001528:	fe010113          	addi	sp,sp,-32
    8000152c:	00113c23          	sd	ra,24(sp)
    80001530:	00813823          	sd	s0,16(sp)
    80001534:	00913423          	sd	s1,8(sp)
    80001538:	01213023          	sd	s2,0(sp)
    8000153c:	02010413          	addi	s0,sp,32
    80001540:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80001544:	00100793          	li	a5,1
    80001548:	02a7f863          	bgeu	a5,a0,80001578 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { TCB::yield(); }
    8000154c:	00a00793          	li	a5,10
    80001550:	02f577b3          	remu	a5,a0,a5
    80001554:	02078e63          	beqz	a5,80001590 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80001558:	fff48513          	addi	a0,s1,-1
    8000155c:	00000097          	auipc	ra,0x0
    80001560:	fcc080e7          	jalr	-52(ra) # 80001528 <_ZL9fibonaccim>
    80001564:	00050913          	mv	s2,a0
    80001568:	ffe48513          	addi	a0,s1,-2
    8000156c:	00000097          	auipc	ra,0x0
    80001570:	fbc080e7          	jalr	-68(ra) # 80001528 <_ZL9fibonaccim>
    80001574:	00a90533          	add	a0,s2,a0
}
    80001578:	01813083          	ld	ra,24(sp)
    8000157c:	01013403          	ld	s0,16(sp)
    80001580:	00813483          	ld	s1,8(sp)
    80001584:	00013903          	ld	s2,0(sp)
    80001588:	02010113          	addi	sp,sp,32
    8000158c:	00008067          	ret
    if (n % 10 == 0) { TCB::yield(); }
    80001590:	00000097          	auipc	ra,0x0
    80001594:	5ac080e7          	jalr	1452(ra) # 80001b3c <_ZN3TCB5yieldEv>
    80001598:	fc1ff06f          	j	80001558 <_ZL9fibonaccim+0x30>

000000008000159c <_Z11workerBodyAv>:
{
    8000159c:	fe010113          	addi	sp,sp,-32
    800015a0:	00113c23          	sd	ra,24(sp)
    800015a4:	00813823          	sd	s0,16(sp)
    800015a8:	00913423          	sd	s1,8(sp)
    800015ac:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++)
    800015b0:	00000493          	li	s1,0
    800015b4:	0300006f          	j	800015e4 <_Z11workerBodyAv+0x48>
        for (uint64 j = 0; j < 10000; j++)
    800015b8:	00168693          	addi	a3,a3,1
    800015bc:	000027b7          	lui	a5,0x2
    800015c0:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800015c4:	00d7ee63          	bltu	a5,a3,800015e0 <_Z11workerBodyAv+0x44>
            for (uint64 k = 0; k < 30000; k++)
    800015c8:	00000713          	li	a4,0
    800015cc:	000077b7          	lui	a5,0x7
    800015d0:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800015d4:	fee7e2e3          	bltu	a5,a4,800015b8 <_Z11workerBodyAv+0x1c>
    800015d8:	00170713          	addi	a4,a4,1
    800015dc:	ff1ff06f          	j	800015cc <_Z11workerBodyAv+0x30>
    for (uint64 i = 0; i < 10; i++)
    800015e0:	00148493          	addi	s1,s1,1
    800015e4:	00900793          	li	a5,9
    800015e8:	0297ec63          	bltu	a5,s1,80001620 <_Z11workerBodyAv+0x84>
        kprintString("A: i=");
    800015ec:	00008517          	auipc	a0,0x8
    800015f0:	a3450513          	addi	a0,a0,-1484 # 80009020 <CONSOLE_STATUS+0x10>
    800015f4:	00002097          	auipc	ra,0x2
    800015f8:	83c080e7          	jalr	-1988(ra) # 80002e30 <_Z12kprintStringPKc>
        kprintInteger(i);
    800015fc:	00048513          	mv	a0,s1
    80001600:	00002097          	auipc	ra,0x2
    80001604:	8a0080e7          	jalr	-1888(ra) # 80002ea0 <_Z13kprintIntegerm>
        kprintString("\n");
    80001608:	00008517          	auipc	a0,0x8
    8000160c:	f4050513          	addi	a0,a0,-192 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80001610:	00002097          	auipc	ra,0x2
    80001614:	820080e7          	jalr	-2016(ra) # 80002e30 <_Z12kprintStringPKc>
        for (uint64 j = 0; j < 10000; j++)
    80001618:	00000693          	li	a3,0
    8000161c:	fa1ff06f          	j	800015bc <_Z11workerBodyAv+0x20>
}
    80001620:	01813083          	ld	ra,24(sp)
    80001624:	01013403          	ld	s0,16(sp)
    80001628:	00813483          	ld	s1,8(sp)
    8000162c:	02010113          	addi	sp,sp,32
    80001630:	00008067          	ret

0000000080001634 <_Z11workerBodyBv>:
{
    80001634:	fe010113          	addi	sp,sp,-32
    80001638:	00113c23          	sd	ra,24(sp)
    8000163c:	00813823          	sd	s0,16(sp)
    80001640:	00913423          	sd	s1,8(sp)
    80001644:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++)
    80001648:	00000493          	li	s1,0
    8000164c:	0300006f          	j	8000167c <_Z11workerBodyBv+0x48>
        for (uint64 j = 0; j < 10000; j++)
    80001650:	00168693          	addi	a3,a3,1
    80001654:	000027b7          	lui	a5,0x2
    80001658:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    8000165c:	00d7ee63          	bltu	a5,a3,80001678 <_Z11workerBodyBv+0x44>
            for (uint64 k = 0; k < 30000; k++)
    80001660:	00000713          	li	a4,0
    80001664:	000077b7          	lui	a5,0x7
    80001668:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    8000166c:	fee7e2e3          	bltu	a5,a4,80001650 <_Z11workerBodyBv+0x1c>
    80001670:	00170713          	addi	a4,a4,1
    80001674:	ff1ff06f          	j	80001664 <_Z11workerBodyBv+0x30>
    for (uint64 i = 0; i < 16; i++)
    80001678:	00148493          	addi	s1,s1,1
    8000167c:	00f00793          	li	a5,15
    80001680:	0297ec63          	bltu	a5,s1,800016b8 <_Z11workerBodyBv+0x84>
        kprintString("B: i=");
    80001684:	00008517          	auipc	a0,0x8
    80001688:	9a450513          	addi	a0,a0,-1628 # 80009028 <CONSOLE_STATUS+0x18>
    8000168c:	00001097          	auipc	ra,0x1
    80001690:	7a4080e7          	jalr	1956(ra) # 80002e30 <_Z12kprintStringPKc>
        kprintInteger(i);
    80001694:	00048513          	mv	a0,s1
    80001698:	00002097          	auipc	ra,0x2
    8000169c:	808080e7          	jalr	-2040(ra) # 80002ea0 <_Z13kprintIntegerm>
        kprintString("\n");
    800016a0:	00008517          	auipc	a0,0x8
    800016a4:	ea850513          	addi	a0,a0,-344 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800016a8:	00001097          	auipc	ra,0x1
    800016ac:	788080e7          	jalr	1928(ra) # 80002e30 <_Z12kprintStringPKc>
        for (uint64 j = 0; j < 10000; j++)
    800016b0:	00000693          	li	a3,0
    800016b4:	fa1ff06f          	j	80001654 <_Z11workerBodyBv+0x20>
}
    800016b8:	01813083          	ld	ra,24(sp)
    800016bc:	01013403          	ld	s0,16(sp)
    800016c0:	00813483          	ld	s1,8(sp)
    800016c4:	02010113          	addi	sp,sp,32
    800016c8:	00008067          	ret

00000000800016cc <_Z11workerBodyCv>:

void workerBodyC()
{
    800016cc:	fe010113          	addi	sp,sp,-32
    800016d0:	00113c23          	sd	ra,24(sp)
    800016d4:	00813823          	sd	s0,16(sp)
    800016d8:	00913423          	sd	s1,8(sp)
    800016dc:	01213023          	sd	s2,0(sp)
    800016e0:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    800016e4:	00000493          	li	s1,0
    800016e8:	0380006f          	j	80001720 <_Z11workerBodyCv+0x54>
    for (; i < 3; i++)
    {
        kprintString("C: i=");
    800016ec:	00008517          	auipc	a0,0x8
    800016f0:	94450513          	addi	a0,a0,-1724 # 80009030 <CONSOLE_STATUS+0x20>
    800016f4:	00001097          	auipc	ra,0x1
    800016f8:	73c080e7          	jalr	1852(ra) # 80002e30 <_Z12kprintStringPKc>
        kprintInteger(i);
    800016fc:	00048513          	mv	a0,s1
    80001700:	00001097          	auipc	ra,0x1
    80001704:	7a0080e7          	jalr	1952(ra) # 80002ea0 <_Z13kprintIntegerm>
        kprintString("\n");
    80001708:	00008517          	auipc	a0,0x8
    8000170c:	e4050513          	addi	a0,a0,-448 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80001710:	00001097          	auipc	ra,0x1
    80001714:	720080e7          	jalr	1824(ra) # 80002e30 <_Z12kprintStringPKc>
    for (; i < 3; i++)
    80001718:	0014849b          	addiw	s1,s1,1
    8000171c:	0ff4f493          	andi	s1,s1,255
    80001720:	00200793          	li	a5,2
    80001724:	fc97f4e3          	bgeu	a5,s1,800016ec <_Z11workerBodyCv+0x20>
    }

    kprintString("C: yield\n");
    80001728:	00008517          	auipc	a0,0x8
    8000172c:	91050513          	addi	a0,a0,-1776 # 80009038 <CONSOLE_STATUS+0x28>
    80001730:	00001097          	auipc	ra,0x1
    80001734:	700080e7          	jalr	1792(ra) # 80002e30 <_Z12kprintStringPKc>
    __asm__ ("li t1, 7");
    80001738:	00700313          	li	t1,7
    TCB::yield();
    8000173c:	00000097          	auipc	ra,0x0
    80001740:	400080e7          	jalr	1024(ra) # 80001b3c <_ZN3TCB5yieldEv>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80001744:	00030913          	mv	s2,t1

    kprintString("C: t1=");
    80001748:	00008517          	auipc	a0,0x8
    8000174c:	90050513          	addi	a0,a0,-1792 # 80009048 <CONSOLE_STATUS+0x38>
    80001750:	00001097          	auipc	ra,0x1
    80001754:	6e0080e7          	jalr	1760(ra) # 80002e30 <_Z12kprintStringPKc>
    kprintInteger(t1);
    80001758:	00090513          	mv	a0,s2
    8000175c:	00001097          	auipc	ra,0x1
    80001760:	744080e7          	jalr	1860(ra) # 80002ea0 <_Z13kprintIntegerm>
    kprintString("\n");
    80001764:	00008517          	auipc	a0,0x8
    80001768:	de450513          	addi	a0,a0,-540 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    8000176c:	00001097          	auipc	ra,0x1
    80001770:	6c4080e7          	jalr	1732(ra) # 80002e30 <_Z12kprintStringPKc>

    uint64 result = fibonacci(12);
    80001774:	00c00513          	li	a0,12
    80001778:	00000097          	auipc	ra,0x0
    8000177c:	db0080e7          	jalr	-592(ra) # 80001528 <_ZL9fibonaccim>
    80001780:	00050913          	mv	s2,a0
    kprintString("C: fibonaci=");
    80001784:	00008517          	auipc	a0,0x8
    80001788:	8cc50513          	addi	a0,a0,-1844 # 80009050 <CONSOLE_STATUS+0x40>
    8000178c:	00001097          	auipc	ra,0x1
    80001790:	6a4080e7          	jalr	1700(ra) # 80002e30 <_Z12kprintStringPKc>
    kprintInteger(result);
    80001794:	00090513          	mv	a0,s2
    80001798:	00001097          	auipc	ra,0x1
    8000179c:	708080e7          	jalr	1800(ra) # 80002ea0 <_Z13kprintIntegerm>
    kprintString("\n");
    800017a0:	00008517          	auipc	a0,0x8
    800017a4:	da850513          	addi	a0,a0,-600 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800017a8:	00001097          	auipc	ra,0x1
    800017ac:	688080e7          	jalr	1672(ra) # 80002e30 <_Z12kprintStringPKc>
    800017b0:	0380006f          	j	800017e8 <_Z11workerBodyCv+0x11c>

    for (; i < 6; i++)
    {
        kprintString("C: i=");
    800017b4:	00008517          	auipc	a0,0x8
    800017b8:	87c50513          	addi	a0,a0,-1924 # 80009030 <CONSOLE_STATUS+0x20>
    800017bc:	00001097          	auipc	ra,0x1
    800017c0:	674080e7          	jalr	1652(ra) # 80002e30 <_Z12kprintStringPKc>
        kprintInteger(i);
    800017c4:	00048513          	mv	a0,s1
    800017c8:	00001097          	auipc	ra,0x1
    800017cc:	6d8080e7          	jalr	1752(ra) # 80002ea0 <_Z13kprintIntegerm>
        kprintString("\n");
    800017d0:	00008517          	auipc	a0,0x8
    800017d4:	d7850513          	addi	a0,a0,-648 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800017d8:	00001097          	auipc	ra,0x1
    800017dc:	658080e7          	jalr	1624(ra) # 80002e30 <_Z12kprintStringPKc>
    for (; i < 6; i++)
    800017e0:	0014849b          	addiw	s1,s1,1
    800017e4:	0ff4f493          	andi	s1,s1,255
    800017e8:	00500793          	li	a5,5
    800017ec:	fc97f4e3          	bgeu	a5,s1,800017b4 <_Z11workerBodyCv+0xe8>
    }
//    TCB::yield();
}
    800017f0:	01813083          	ld	ra,24(sp)
    800017f4:	01013403          	ld	s0,16(sp)
    800017f8:	00813483          	ld	s1,8(sp)
    800017fc:	00013903          	ld	s2,0(sp)
    80001800:	02010113          	addi	sp,sp,32
    80001804:	00008067          	ret

0000000080001808 <_Z11workerBodyDv>:

void workerBodyD()
{
    80001808:	fe010113          	addi	sp,sp,-32
    8000180c:	00113c23          	sd	ra,24(sp)
    80001810:	00813823          	sd	s0,16(sp)
    80001814:	00913423          	sd	s1,8(sp)
    80001818:	01213023          	sd	s2,0(sp)
    8000181c:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80001820:	00a00493          	li	s1,10
    80001824:	0380006f          	j	8000185c <_Z11workerBodyDv+0x54>
    for (; i < 13; i++)
    {
        kprintString("D: i=");
    80001828:	00008517          	auipc	a0,0x8
    8000182c:	83850513          	addi	a0,a0,-1992 # 80009060 <CONSOLE_STATUS+0x50>
    80001830:	00001097          	auipc	ra,0x1
    80001834:	600080e7          	jalr	1536(ra) # 80002e30 <_Z12kprintStringPKc>
        kprintInteger(i);
    80001838:	00048513          	mv	a0,s1
    8000183c:	00001097          	auipc	ra,0x1
    80001840:	664080e7          	jalr	1636(ra) # 80002ea0 <_Z13kprintIntegerm>
        kprintString("\n");
    80001844:	00008517          	auipc	a0,0x8
    80001848:	d0450513          	addi	a0,a0,-764 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    8000184c:	00001097          	auipc	ra,0x1
    80001850:	5e4080e7          	jalr	1508(ra) # 80002e30 <_Z12kprintStringPKc>
    for (; i < 13; i++)
    80001854:	0014849b          	addiw	s1,s1,1
    80001858:	0ff4f493          	andi	s1,s1,255
    8000185c:	00c00793          	li	a5,12
    80001860:	fc97f4e3          	bgeu	a5,s1,80001828 <_Z11workerBodyDv+0x20>
    }

    kprintString("D: yield\n");
    80001864:	00008517          	auipc	a0,0x8
    80001868:	80450513          	addi	a0,a0,-2044 # 80009068 <CONSOLE_STATUS+0x58>
    8000186c:	00001097          	auipc	ra,0x1
    80001870:	5c4080e7          	jalr	1476(ra) # 80002e30 <_Z12kprintStringPKc>
    __asm__ ("li t1, 5");
    80001874:	00500313          	li	t1,5
    TCB::yield();
    80001878:	00000097          	auipc	ra,0x0
    8000187c:	2c4080e7          	jalr	708(ra) # 80001b3c <_ZN3TCB5yieldEv>

    uint64 result = fibonacci(16);
    80001880:	01000513          	li	a0,16
    80001884:	00000097          	auipc	ra,0x0
    80001888:	ca4080e7          	jalr	-860(ra) # 80001528 <_ZL9fibonaccim>
    8000188c:	00050913          	mv	s2,a0
    kprintString("D: fibonaci=");
    80001890:	00007517          	auipc	a0,0x7
    80001894:	7e850513          	addi	a0,a0,2024 # 80009078 <CONSOLE_STATUS+0x68>
    80001898:	00001097          	auipc	ra,0x1
    8000189c:	598080e7          	jalr	1432(ra) # 80002e30 <_Z12kprintStringPKc>
    kprintInteger(result);
    800018a0:	00090513          	mv	a0,s2
    800018a4:	00001097          	auipc	ra,0x1
    800018a8:	5fc080e7          	jalr	1532(ra) # 80002ea0 <_Z13kprintIntegerm>
    kprintString("\n");
    800018ac:	00008517          	auipc	a0,0x8
    800018b0:	c9c50513          	addi	a0,a0,-868 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800018b4:	00001097          	auipc	ra,0x1
    800018b8:	57c080e7          	jalr	1404(ra) # 80002e30 <_Z12kprintStringPKc>
    800018bc:	0380006f          	j	800018f4 <_Z11workerBodyDv+0xec>

    for (; i < 16; i++)
    {
        kprintString("D: i=");
    800018c0:	00007517          	auipc	a0,0x7
    800018c4:	7a050513          	addi	a0,a0,1952 # 80009060 <CONSOLE_STATUS+0x50>
    800018c8:	00001097          	auipc	ra,0x1
    800018cc:	568080e7          	jalr	1384(ra) # 80002e30 <_Z12kprintStringPKc>
        kprintInteger(i);
    800018d0:	00048513          	mv	a0,s1
    800018d4:	00001097          	auipc	ra,0x1
    800018d8:	5cc080e7          	jalr	1484(ra) # 80002ea0 <_Z13kprintIntegerm>
        kprintString("\n");
    800018dc:	00008517          	auipc	a0,0x8
    800018e0:	c6c50513          	addi	a0,a0,-916 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800018e4:	00001097          	auipc	ra,0x1
    800018e8:	54c080e7          	jalr	1356(ra) # 80002e30 <_Z12kprintStringPKc>
    for (; i < 16; i++)
    800018ec:	0014849b          	addiw	s1,s1,1
    800018f0:	0ff4f493          	andi	s1,s1,255
    800018f4:	00f00793          	li	a5,15
    800018f8:	fc97f4e3          	bgeu	a5,s1,800018c0 <_Z11workerBodyDv+0xb8>
    }
//    TCB::yield();
    800018fc:	01813083          	ld	ra,24(sp)
    80001900:	01013403          	ld	s0,16(sp)
    80001904:	00813483          	ld	s1,8(sp)
    80001908:	00013903          	ld	s2,0(sp)
    8000190c:	02010113          	addi	sp,sp,32
    80001910:	00008067          	ret

0000000080001914 <_Z11mainWrapperPv>:
#include "../h/syscall_cpp.hpp"

extern "C" void supervisorTrap();
extern void userMain();

void mainWrapper(void* args) {
    80001914:	ff010113          	addi	sp,sp,-16
    80001918:	00113423          	sd	ra,8(sp)
    8000191c:	00813023          	sd	s0,0(sp)
    80001920:	01010413          	addi	s0,sp,16
    userMain();
    80001924:	00004097          	auipc	ra,0x4
    80001928:	19c080e7          	jalr	412(ra) # 80005ac0 <_Z8userMainv>
}
    8000192c:	00813083          	ld	ra,8(sp)
    80001930:	00013403          	ld	s0,0(sp)
    80001934:	01010113          	addi	sp,sp,16
    80001938:	00008067          	ret

000000008000193c <main>:
        printString(": END!\n");
    }
};


int main() {
    8000193c:	fc010113          	addi	sp,sp,-64
    80001940:	02113c23          	sd	ra,56(sp)
    80001944:	02813823          	sd	s0,48(sp)
    80001948:	02913423          	sd	s1,40(sp)
    8000194c:	03213023          	sd	s2,32(sp)
    80001950:	04010413          	addi	s0,sp,64

    Riscv::w_stvec((uint64) &supervisorTrap);
    80001954:	0000a797          	auipc	a5,0xa
    80001958:	f2c7b783          	ld	a5,-212(a5) # 8000b880 <_GLOBAL_OFFSET_TABLE_+0x18>
    return stvec;
}

inline void Riscv::w_stvec(uint64 stvec)
{
    __asm__ volatile ("csrw stvec, %[stvec]" : : [stvec] "r"(stvec));
    8000195c:	10579073          	csrw	stvec,a5
    MemoryAllocator::init();
    80001960:	00001097          	auipc	ra,0x1
    80001964:	e40080e7          	jalr	-448(ra) # 800027a0 <_ZN15MemoryAllocator4initEv>

    TCB* threads[3];
    threads[0] = TCB::createThread(nullptr, nullptr);
    80001968:	00000593          	li	a1,0
    8000196c:	00000513          	li	a0,0
    80001970:	00000097          	auipc	ra,0x0
    80001974:	0c8080e7          	jalr	200(ra) # 80001a38 <_ZN3TCB12createThreadEPFvPvES0_>
    80001978:	fca43423          	sd	a0,-56(s0)
    TCB::running = threads[0];
    8000197c:	0000a797          	auipc	a5,0xa
    80001980:	f147b783          	ld	a5,-236(a5) # 8000b890 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001984:	00a7b023          	sd	a0,0(a5)
    threads[1] = TCB::createThread(&mainWrapper, nullptr);
    80001988:	00000593          	li	a1,0
    8000198c:	00000517          	auipc	a0,0x0
    80001990:	f8850513          	addi	a0,a0,-120 # 80001914 <_Z11mainWrapperPv>
    80001994:	00000097          	auipc	ra,0x0
    80001998:	0a4080e7          	jalr	164(ra) # 80001a38 <_ZN3TCB12createThreadEPFvPvES0_>
    8000199c:	fca43823          	sd	a0,-48(s0)
    __asm__ volatile ("csrc sie, %[mask]" : : [mask] "r"(mask));
}

inline void Riscv::ms_sstatus(uint64 mask)
{
    __asm__ volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
    800019a0:	00200793          	li	a5,2
    800019a4:	1007a073          	csrs	sstatus,a5

    Riscv::ms_sstatus(Riscv::SSTATUS_SIE);

    while (!threads[1]->isFinished()) {
    800019a8:	fd043783          	ld	a5,-48(s0)
class TCB {
public:
    static TCB* running;
    using Body = void (*)(void*);

    bool isFinished() const { return finished; }
    800019ac:	0287c783          	lbu	a5,40(a5)
    800019b0:	00079863          	bnez	a5,800019c0 <main+0x84>
        TCB::yield();
    800019b4:	00000097          	auipc	ra,0x0
    800019b8:	188080e7          	jalr	392(ra) # 80001b3c <_ZN3TCB5yieldEv>
    800019bc:	fedff06f          	j	800019a8 <main+0x6c>
}

inline void Riscv::mc_sstatus(uint64 mask)
{
    __asm__ volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    800019c0:	00200793          	li	a5,2
    800019c4:	1007b073          	csrc	sstatus,a5
        //thread_dispatch();
    }

    Riscv::mc_sstatus(Riscv::SSTATUS_SIE);

    for (auto &thread : threads) {
    800019c8:	fc840493          	addi	s1,s0,-56
    800019cc:	0140006f          	j	800019e0 <main+0xa4>
        delete thread;
    800019d0:	00090513          	mv	a0,s2
    800019d4:	00000097          	auipc	ra,0x0
    800019d8:	478080e7          	jalr	1144(ra) # 80001e4c <_ZdlPv>
    for (auto &thread : threads) {
    800019dc:	00848493          	addi	s1,s1,8
    800019e0:	fe040793          	addi	a5,s0,-32
    800019e4:	02f48463          	beq	s1,a5,80001a0c <main+0xd0>
        delete thread;
    800019e8:	0004b903          	ld	s2,0(s1)
    800019ec:	fe0908e3          	beqz	s2,800019dc <main+0xa0>
    static TCB* createThread(Body body, void* args);
    static void yield();

    friend void handleSupervisorTrap(Registers* registersContext);

    ~TCB() { finished = true; delete[] stack; }
    800019f0:	00100793          	li	a5,1
    800019f4:	02f90423          	sb	a5,40(s2)
    800019f8:	01093503          	ld	a0,16(s2)
    800019fc:	fc050ae3          	beqz	a0,800019d0 <main+0x94>
    80001a00:	00000097          	auipc	ra,0x0
    80001a04:	4dc080e7          	jalr	1244(ra) # 80001edc <_ZdaPv>
    80001a08:	fc9ff06f          	j	800019d0 <main+0x94>
    }

    kprintString("\nProgram finished successfully!\n");
    80001a0c:	00007517          	auipc	a0,0x7
    80001a10:	67c50513          	addi	a0,a0,1660 # 80009088 <CONSOLE_STATUS+0x78>
    80001a14:	00001097          	auipc	ra,0x1
    80001a18:	41c080e7          	jalr	1052(ra) # 80002e30 <_Z12kprintStringPKc>
    //
    // kprintString("Main finished!\n");
    // Riscv::mc_sstatus(Riscv::SSTATUS_SIE);
    // return 0;

    80001a1c:	00000513          	li	a0,0
    80001a20:	03813083          	ld	ra,56(sp)
    80001a24:	03013403          	ld	s0,48(sp)
    80001a28:	02813483          	ld	s1,40(sp)
    80001a2c:	02013903          	ld	s2,32(sp)
    80001a30:	04010113          	addi	sp,sp,64
    80001a34:	00008067          	ret

0000000080001a38 <_ZN3TCB12createThreadEPFvPvES0_>:

TCB* TCB::running = nullptr;
uint64 TCB::timeSliceCounter = 0;
int TCB::ID = 0;

TCB* TCB::createThread(Body body, void* args) {
    80001a38:	fd010113          	addi	sp,sp,-48
    80001a3c:	02113423          	sd	ra,40(sp)
    80001a40:	02813023          	sd	s0,32(sp)
    80001a44:	00913c23          	sd	s1,24(sp)
    80001a48:	01213823          	sd	s2,16(sp)
    80001a4c:	01313423          	sd	s3,8(sp)
    80001a50:	03010413          	addi	s0,sp,48
    80001a54:	00050913          	mv	s2,a0
    80001a58:	00058993          	mv	s3,a1
    return new TCB(body, args, DEFAULT_TIME_SLICE);
    80001a5c:	06000513          	li	a0,96
    80001a60:	00000097          	auipc	ra,0x0
    80001a64:	39c080e7          	jalr	924(ra) # 80001dfc <_Znwm>
    80001a68:	00050493          	mv	s1,a0
        finished(false),
        timeSlice(timeSlice),
        sem(nullptr),
        sem_blocked(false),
        semWaitAmount(0),
        myID(ID++) {
    80001a6c:	01253023          	sd	s2,0(a0)
    80001a70:	01353423          	sd	s3,8(a0)
        stack(body != nullptr ? new uint64[DEFAULT_STACK_SIZE] : nullptr),
    80001a74:	00090a63          	beqz	s2,80001a88 <_ZN3TCB12createThreadEPFvPvES0_+0x50>
    80001a78:	00008537          	lui	a0,0x8
    80001a7c:	00000097          	auipc	ra,0x0
    80001a80:	3a8080e7          	jalr	936(ra) # 80001e24 <_Znam>
    80001a84:	0080006f          	j	80001a8c <_ZN3TCB12createThreadEPFvPvES0_+0x54>
    80001a88:	00000513          	li	a0,0
        myID(ID++) {
    80001a8c:	00a4b823          	sd	a0,16(s1)
    80001a90:	00000797          	auipc	a5,0x0
    80001a94:	23c78793          	addi	a5,a5,572 # 80001ccc <_ZN3TCB13threadWrapperEv>
    80001a98:	00f4bc23          	sd	a5,24(s1)
        context({ (uint64) &threadWrapper, stack != nullptr ? (uint64) &stack[DEFAULT_STACK_SIZE] : 0 }),
    80001a9c:	04050e63          	beqz	a0,80001af8 <_ZN3TCB12createThreadEPFvPvES0_+0xc0>
    80001aa0:	000087b7          	lui	a5,0x8
    80001aa4:	00f507b3          	add	a5,a0,a5
        myID(ID++) {
    80001aa8:	02f4b023          	sd	a5,32(s1)
    80001aac:	02048423          	sb	zero,40(s1)
    80001ab0:	00200793          	li	a5,2
    80001ab4:	02f4b823          	sd	a5,48(s1)
    80001ab8:	0204bc23          	sd	zero,56(s1)
    80001abc:	04048023          	sb	zero,64(s1)
    80001ac0:	0404a223          	sw	zero,68(s1)
    80001ac4:	0000a717          	auipc	a4,0xa
    80001ac8:	e2c70713          	addi	a4,a4,-468 # 8000b8f0 <_ZN3TCB2IDE>
    80001acc:	00072783          	lw	a5,0(a4)
    80001ad0:	0017869b          	addiw	a3,a5,1
    80001ad4:	00d72023          	sw	a3,0(a4)
    80001ad8:	04f4a423          	sw	a5,72(s1)
    };

    Elem *head, *tail;

public:
    List() : head(0), tail(0) {}
    80001adc:	0404b823          	sd	zero,80(s1)
    80001ae0:	0404bc23          	sd	zero,88(s1)
        if (body != nullptr) { Scheduler::put(this); }
    80001ae4:	02090c63          	beqz	s2,80001b1c <_ZN3TCB12createThreadEPFvPvES0_+0xe4>
    80001ae8:	00048513          	mv	a0,s1
    80001aec:	00001097          	auipc	ra,0x1
    80001af0:	c14080e7          	jalr	-1004(ra) # 80002700 <_ZN9Scheduler3putEP3TCB>
    80001af4:	0280006f          	j	80001b1c <_ZN3TCB12createThreadEPFvPvES0_+0xe4>
        context({ (uint64) &threadWrapper, stack != nullptr ? (uint64) &stack[DEFAULT_STACK_SIZE] : 0 }),
    80001af8:	00000793          	li	a5,0
    80001afc:	fadff06f          	j	80001aa8 <_ZN3TCB12createThreadEPFvPvES0_+0x70>
    80001b00:	00050913          	mv	s2,a0
    80001b04:	00048513          	mv	a0,s1
    80001b08:	00000097          	auipc	ra,0x0
    80001b0c:	344080e7          	jalr	836(ra) # 80001e4c <_ZdlPv>
    80001b10:	00090513          	mv	a0,s2
    80001b14:	0000b097          	auipc	ra,0xb
    80001b18:	f54080e7          	jalr	-172(ra) # 8000ca68 <_Unwind_Resume>
}
    80001b1c:	00048513          	mv	a0,s1
    80001b20:	02813083          	ld	ra,40(sp)
    80001b24:	02013403          	ld	s0,32(sp)
    80001b28:	01813483          	ld	s1,24(sp)
    80001b2c:	01013903          	ld	s2,16(sp)
    80001b30:	00813983          	ld	s3,8(sp)
    80001b34:	03010113          	addi	sp,sp,48
    80001b38:	00008067          	ret

0000000080001b3c <_ZN3TCB5yieldEv>:

void TCB::yield() {
    80001b3c:	ff010113          	addi	sp,sp,-16
    80001b40:	00813423          	sd	s0,8(sp)
    80001b44:	01010413          	addi	s0,sp,16
    __asm__ volatile ("li a0, 0x13");
    80001b48:	01300513          	li	a0,19
    __asm__ volatile ("ecall");
    80001b4c:	00000073          	ecall
}
    80001b50:	00813403          	ld	s0,8(sp)
    80001b54:	01010113          	addi	sp,sp,16
    80001b58:	00008067          	ret

0000000080001b5c <_ZN3TCB8dispatchEv>:

void TCB::dispatch() {
    80001b5c:	fe010113          	addi	sp,sp,-32
    80001b60:	00113c23          	sd	ra,24(sp)
    80001b64:	00813823          	sd	s0,16(sp)
    80001b68:	00913423          	sd	s1,8(sp)
    80001b6c:	02010413          	addi	s0,sp,32
    TCB* old = running;
    80001b70:	0000a497          	auipc	s1,0xa
    80001b74:	d884b483          	ld	s1,-632(s1) # 8000b8f8 <_ZN3TCB7runningE>
    bool isFinished() const { return finished; }
    80001b78:	0284c783          	lbu	a5,40(s1)
    if (!old->isFinished() && !old->isSemBlocked()) { Scheduler::put(old); }
    80001b7c:	00079663          	bnez	a5,80001b88 <_ZN3TCB8dispatchEv+0x2c>
    bool isSemBlocked() const { return sem_blocked; }
    80001b80:	0404c783          	lbu	a5,64(s1)
    80001b84:	02078c63          	beqz	a5,80001bbc <_ZN3TCB8dispatchEv+0x60>
    running = Scheduler::get();
    80001b88:	00001097          	auipc	ra,0x1
    80001b8c:	b10080e7          	jalr	-1264(ra) # 80002698 <_ZN9Scheduler3getEv>
    80001b90:	0000a797          	auipc	a5,0xa
    80001b94:	d6a7b423          	sd	a0,-664(a5) # 8000b8f8 <_ZN3TCB7runningE>

    TCB::contextSwitch(&old->context, &running->context);
    80001b98:	01850593          	addi	a1,a0,24 # 8018 <_entry-0x7fff7fe8>
    80001b9c:	01848513          	addi	a0,s1,24
    80001ba0:	fffff097          	auipc	ra,0xfffff
    80001ba4:	580080e7          	jalr	1408(ra) # 80001120 <_ZN3TCB13contextSwitchEPNS_7ContextES1_>
}
    80001ba8:	01813083          	ld	ra,24(sp)
    80001bac:	01013403          	ld	s0,16(sp)
    80001bb0:	00813483          	ld	s1,8(sp)
    80001bb4:	02010113          	addi	sp,sp,32
    80001bb8:	00008067          	ret
    if (!old->isFinished() && !old->isSemBlocked()) { Scheduler::put(old); }
    80001bbc:	00048513          	mv	a0,s1
    80001bc0:	00001097          	auipc	ra,0x1
    80001bc4:	b40080e7          	jalr	-1216(ra) # 80002700 <_ZN9Scheduler3putEP3TCB>
    80001bc8:	fc1ff06f          	j	80001b88 <_ZN3TCB8dispatchEv+0x2c>

0000000080001bcc <_ZN3TCB4joinEPS_>:
    bool isFinished() const { return finished; }
    80001bcc:	02854783          	lbu	a5,40(a0)
    Thread::startFromQueue();
    TCB::yield();
}

void TCB::join(TCB *handle) {
    if (!handle->isFinished()) {
    80001bd0:	00078463          	beqz	a5,80001bd8 <_ZN3TCB4joinEPS_+0xc>
    80001bd4:	00008067          	ret
void TCB::join(TCB *handle) {
    80001bd8:	fe010113          	addi	sp,sp,-32
    80001bdc:	00113c23          	sd	ra,24(sp)
    80001be0:	00813823          	sd	s0,16(sp)
    80001be4:	00913423          	sd	s1,8(sp)
    80001be8:	01213023          	sd	s2,0(sp)
    80001bec:	02010413          	addi	s0,sp,32
    80001bf0:	00050493          	mv	s1,a0
        running->block(1);
    80001bf4:	0000a917          	auipc	s2,0xa
    80001bf8:	d0493903          	ld	s2,-764(s2) # 8000b8f8 <_ZN3TCB7runningE>
    void block(int amount) { sem_blocked = true; semWaitAmount = amount; }
    80001bfc:	00100793          	li	a5,1
    80001c00:	04f90023          	sb	a5,64(s2)
    80001c04:	00100793          	li	a5,1
    80001c08:	04f92223          	sw	a5,68(s2)
        if (!tail) { tail = head; }
    }

    void addLast(T *data)
    {
        Elem *elem = new Elem(data, 0);
    80001c0c:	01000513          	li	a0,16
    80001c10:	00000097          	auipc	ra,0x0
    80001c14:	1ec080e7          	jalr	492(ra) # 80001dfc <_Znwm>
        Elem(T *data, Elem *next) : data(data), next(next) {}
    80001c18:	01253023          	sd	s2,0(a0)
    80001c1c:	00053423          	sd	zero,8(a0)
        if (tail)
    80001c20:	0584b783          	ld	a5,88(s1)
    80001c24:	02078263          	beqz	a5,80001c48 <_ZN3TCB4joinEPS_+0x7c>
        {
            tail->next = elem;
    80001c28:	00a7b423          	sd	a0,8(a5)
            tail = elem;
    80001c2c:	04a4bc23          	sd	a0,88(s1)
        handle->joined.addLast(running);
    }
}
    80001c30:	01813083          	ld	ra,24(sp)
    80001c34:	01013403          	ld	s0,16(sp)
    80001c38:	00813483          	ld	s1,8(sp)
    80001c3c:	00013903          	ld	s2,0(sp)
    80001c40:	02010113          	addi	sp,sp,32
    80001c44:	00008067          	ret
        } else
        {
            head = tail = elem;
    80001c48:	04a4bc23          	sd	a0,88(s1)
    80001c4c:	04a4b823          	sd	a0,80(s1)
    80001c50:	fe1ff06f          	j	80001c30 <_ZN3TCB4joinEPS_+0x64>

0000000080001c54 <_ZN3TCB10releaseAllEv>:

void TCB::releaseAll() {
    80001c54:	fe010113          	addi	sp,sp,-32
    80001c58:	00113c23          	sd	ra,24(sp)
    80001c5c:	00813823          	sd	s0,16(sp)
    80001c60:	00913423          	sd	s1,8(sp)
    80001c64:	01213023          	sd	s2,0(sp)
    80001c68:	02010413          	addi	s0,sp,32
    80001c6c:	00050913          	mv	s2,a0
    80001c70:	0240006f          	j	80001c94 <_ZN3TCB10releaseAllEv+0x40>
    {
        if (!head) { return 0; }

        Elem *elem = head;
        head = head->next;
        if (!head) { tail = 0; }
    80001c74:	04093c23          	sd	zero,88(s2)

        T *ret = elem->data;
    80001c78:	00053483          	ld	s1,0(a0)
        delete elem;
    80001c7c:	00000097          	auipc	ra,0x0
    80001c80:	1d0080e7          	jalr	464(ra) # 80001e4c <_ZdlPv>
    void unblock() { sem_blocked = false; }
    80001c84:	04048023          	sb	zero,64(s1)
    while (joined.peekFirst()) {
        TCB* thr = this->joined.removeFirst();
        thr->unblock();
        Scheduler::put(thr);
    80001c88:	00048513          	mv	a0,s1
    80001c8c:	00001097          	auipc	ra,0x1
    80001c90:	a74080e7          	jalr	-1420(ra) # 80002700 <_ZN9Scheduler3putEP3TCB>
        return ret;
    }

    T *peekFirst()
    {
        if (!head) { return 0; }
    80001c94:	05093503          	ld	a0,80(s2)
    80001c98:	00050e63          	beqz	a0,80001cb4 <_ZN3TCB10releaseAllEv+0x60>
        return head->data;
    80001c9c:	00053783          	ld	a5,0(a0)
    while (joined.peekFirst()) {
    80001ca0:	00078a63          	beqz	a5,80001cb4 <_ZN3TCB10releaseAllEv+0x60>
        head = head->next;
    80001ca4:	00853783          	ld	a5,8(a0)
    80001ca8:	04f93823          	sd	a5,80(s2)
        if (!head) { tail = 0; }
    80001cac:	fc0796e3          	bnez	a5,80001c78 <_ZN3TCB10releaseAllEv+0x24>
    80001cb0:	fc5ff06f          	j	80001c74 <_ZN3TCB10releaseAllEv+0x20>
    }
}
    80001cb4:	01813083          	ld	ra,24(sp)
    80001cb8:	01013403          	ld	s0,16(sp)
    80001cbc:	00813483          	ld	s1,8(sp)
    80001cc0:	00013903          	ld	s2,0(sp)
    80001cc4:	02010113          	addi	sp,sp,32
    80001cc8:	00008067          	ret

0000000080001ccc <_ZN3TCB13threadWrapperEv>:
void TCB::threadWrapper() {
    80001ccc:	fe010113          	addi	sp,sp,-32
    80001cd0:	00113c23          	sd	ra,24(sp)
    80001cd4:	00813823          	sd	s0,16(sp)
    80001cd8:	00913423          	sd	s1,8(sp)
    80001cdc:	02010413          	addi	s0,sp,32
    Riscv::popSppSpie();
    80001ce0:	00000097          	auipc	ra,0x0
    80001ce4:	644080e7          	jalr	1604(ra) # 80002324 <_ZN5Riscv10popSppSpieEv>
    running->body(running->args);
    80001ce8:	0000a497          	auipc	s1,0xa
    80001cec:	c0848493          	addi	s1,s1,-1016 # 8000b8f0 <_ZN3TCB2IDE>
    80001cf0:	0084b783          	ld	a5,8(s1)
    80001cf4:	0007b703          	ld	a4,0(a5)
    80001cf8:	0087b503          	ld	a0,8(a5)
    80001cfc:	000700e7          	jalr	a4
    running->setFinished(true);
    80001d00:	0084b503          	ld	a0,8(s1)
    void setFinished(bool finished) { TCB::finished = finished; }
    80001d04:	00100793          	li	a5,1
    80001d08:	02f50423          	sb	a5,40(a0)
    running->releaseAll();
    80001d0c:	00000097          	auipc	ra,0x0
    80001d10:	f48080e7          	jalr	-184(ra) # 80001c54 <_ZN3TCB10releaseAllEv>
    Thread::startFromQueue();
    80001d14:	00000097          	auipc	ra,0x0
    80001d18:	238080e7          	jalr	568(ra) # 80001f4c <_ZN6Thread14startFromQueueEv>
    TCB::yield();
    80001d1c:	00000097          	auipc	ra,0x0
    80001d20:	e20080e7          	jalr	-480(ra) # 80001b3c <_ZN3TCB5yieldEv>
}
    80001d24:	01813083          	ld	ra,24(sp)
    80001d28:	01013403          	ld	s0,16(sp)
    80001d2c:	00813483          	ld	s1,8(sp)
    80001d30:	02010113          	addi	sp,sp,32
    80001d34:	00008067          	ret

0000000080001d38 <_ZN6ThreadD1Ev>:
    this->myHandle = nullptr;
    this->body = &Thread::runWrapper;
    this->arg = this;
}

Thread::~Thread() { }
    80001d38:	ff010113          	addi	sp,sp,-16
    80001d3c:	00813423          	sd	s0,8(sp)
    80001d40:	01010413          	addi	s0,sp,16
    80001d44:	00813403          	ld	s0,8(sp)
    80001d48:	01010113          	addi	sp,sp,16
    80001d4c:	00008067          	ret

0000000080001d50 <_ZN6Thread10runWrapperEPv>:
int Thread::sleep(time_t period) {
    return time_sleep(period);
}

void Thread::runWrapper(void* arg) {
    if (arg == nullptr) return;
    80001d50:	02050863          	beqz	a0,80001d80 <_ZN6Thread10runWrapperEPv+0x30>
void Thread::runWrapper(void* arg) {
    80001d54:	ff010113          	addi	sp,sp,-16
    80001d58:	00113423          	sd	ra,8(sp)
    80001d5c:	00813023          	sd	s0,0(sp)
    80001d60:	01010413          	addi	s0,sp,16
    Thread* thread = (Thread*) arg;
    thread->run();
    80001d64:	00053783          	ld	a5,0(a0)
    80001d68:	0107b783          	ld	a5,16(a5)
    80001d6c:	000780e7          	jalr	a5
}
    80001d70:	00813083          	ld	ra,8(sp)
    80001d74:	00013403          	ld	s0,0(sp)
    80001d78:	01010113          	addi	sp,sp,16
    80001d7c:	00008067          	ret
    80001d80:	00008067          	ret

0000000080001d84 <_Z41__static_initialization_and_destruction_0ii>:
    return ::getc();
}

void Console::putc(char c) {
    ::putc(c);
    80001d84:	ff010113          	addi	sp,sp,-16
    80001d88:	00813423          	sd	s0,8(sp)
    80001d8c:	01010413          	addi	s0,sp,16
    80001d90:	00100793          	li	a5,1
    80001d94:	00f50863          	beq	a0,a5,80001da4 <_Z41__static_initialization_and_destruction_0ii+0x20>
    80001d98:	00813403          	ld	s0,8(sp)
    80001d9c:	01010113          	addi	sp,sp,16
    80001da0:	00008067          	ret
    80001da4:	000107b7          	lui	a5,0x10
    80001da8:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80001dac:	fef596e3          	bne	a1,a5,80001d98 <_Z41__static_initialization_and_destruction_0ii+0x14>
    };

    Elem *head, *tail;

public:
    List() : head(0), tail(0) {}
    80001db0:	0000a797          	auipc	a5,0xa
    80001db4:	b5878793          	addi	a5,a5,-1192 # 8000b908 <_ZN6Thread15waiting_threadsE>
    80001db8:	0007b023          	sd	zero,0(a5)
    80001dbc:	0007b423          	sd	zero,8(a5)
    80001dc0:	fd9ff06f          	j	80001d98 <_Z41__static_initialization_and_destruction_0ii+0x14>

0000000080001dc4 <_ZN9SemaphoreD1Ev>:
Semaphore::~Semaphore() {
    80001dc4:	ff010113          	addi	sp,sp,-16
    80001dc8:	00113423          	sd	ra,8(sp)
    80001dcc:	00813023          	sd	s0,0(sp)
    80001dd0:	01010413          	addi	s0,sp,16
    80001dd4:	0000a797          	auipc	a5,0xa
    80001dd8:	8dc78793          	addi	a5,a5,-1828 # 8000b6b0 <_ZTV9Semaphore+0x10>
    80001ddc:	00f53023          	sd	a5,0(a0)
    sem_close(myHandle);
    80001de0:	00853503          	ld	a0,8(a0)
    80001de4:	fffff097          	auipc	ra,0xfffff
    80001de8:	50c080e7          	jalr	1292(ra) # 800012f0 <_Z9sem_closeP4_sem>
}
    80001dec:	00813083          	ld	ra,8(sp)
    80001df0:	00013403          	ld	s0,0(sp)
    80001df4:	01010113          	addi	sp,sp,16
    80001df8:	00008067          	ret

0000000080001dfc <_Znwm>:
void* operator new(size_t n) {
    80001dfc:	ff010113          	addi	sp,sp,-16
    80001e00:	00113423          	sd	ra,8(sp)
    80001e04:	00813023          	sd	s0,0(sp)
    80001e08:	01010413          	addi	s0,sp,16
    return mem_alloc(n);
    80001e0c:	fffff097          	auipc	ra,0xfffff
    80001e10:	364080e7          	jalr	868(ra) # 80001170 <_Z9mem_allocm>
}
    80001e14:	00813083          	ld	ra,8(sp)
    80001e18:	00013403          	ld	s0,0(sp)
    80001e1c:	01010113          	addi	sp,sp,16
    80001e20:	00008067          	ret

0000000080001e24 <_Znam>:
void* operator new[](size_t n) {
    80001e24:	ff010113          	addi	sp,sp,-16
    80001e28:	00113423          	sd	ra,8(sp)
    80001e2c:	00813023          	sd	s0,0(sp)
    80001e30:	01010413          	addi	s0,sp,16
    return mem_alloc(n);
    80001e34:	fffff097          	auipc	ra,0xfffff
    80001e38:	33c080e7          	jalr	828(ra) # 80001170 <_Z9mem_allocm>
}
    80001e3c:	00813083          	ld	ra,8(sp)
    80001e40:	00013403          	ld	s0,0(sp)
    80001e44:	01010113          	addi	sp,sp,16
    80001e48:	00008067          	ret

0000000080001e4c <_ZdlPv>:
void operator delete(void* p) noexcept {
    80001e4c:	ff010113          	addi	sp,sp,-16
    80001e50:	00113423          	sd	ra,8(sp)
    80001e54:	00813023          	sd	s0,0(sp)
    80001e58:	01010413          	addi	s0,sp,16
    mem_free(p);
    80001e5c:	fffff097          	auipc	ra,0xfffff
    80001e60:	350080e7          	jalr	848(ra) # 800011ac <_Z8mem_freePv>
}
    80001e64:	00813083          	ld	ra,8(sp)
    80001e68:	00013403          	ld	s0,0(sp)
    80001e6c:	01010113          	addi	sp,sp,16
    80001e70:	00008067          	ret

0000000080001e74 <_ZN6ThreadD0Ev>:
Thread::~Thread() { }
    80001e74:	ff010113          	addi	sp,sp,-16
    80001e78:	00113423          	sd	ra,8(sp)
    80001e7c:	00813023          	sd	s0,0(sp)
    80001e80:	01010413          	addi	s0,sp,16
    80001e84:	00000097          	auipc	ra,0x0
    80001e88:	fc8080e7          	jalr	-56(ra) # 80001e4c <_ZdlPv>
    80001e8c:	00813083          	ld	ra,8(sp)
    80001e90:	00013403          	ld	s0,0(sp)
    80001e94:	01010113          	addi	sp,sp,16
    80001e98:	00008067          	ret

0000000080001e9c <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore() {
    80001e9c:	fe010113          	addi	sp,sp,-32
    80001ea0:	00113c23          	sd	ra,24(sp)
    80001ea4:	00813823          	sd	s0,16(sp)
    80001ea8:	00913423          	sd	s1,8(sp)
    80001eac:	02010413          	addi	s0,sp,32
    80001eb0:	00050493          	mv	s1,a0
}
    80001eb4:	00000097          	auipc	ra,0x0
    80001eb8:	f10080e7          	jalr	-240(ra) # 80001dc4 <_ZN9SemaphoreD1Ev>
    80001ebc:	00048513          	mv	a0,s1
    80001ec0:	00000097          	auipc	ra,0x0
    80001ec4:	f8c080e7          	jalr	-116(ra) # 80001e4c <_ZdlPv>
    80001ec8:	01813083          	ld	ra,24(sp)
    80001ecc:	01013403          	ld	s0,16(sp)
    80001ed0:	00813483          	ld	s1,8(sp)
    80001ed4:	02010113          	addi	sp,sp,32
    80001ed8:	00008067          	ret

0000000080001edc <_ZdaPv>:
void operator delete[](void* p) noexcept {
    80001edc:	ff010113          	addi	sp,sp,-16
    80001ee0:	00113423          	sd	ra,8(sp)
    80001ee4:	00813023          	sd	s0,0(sp)
    80001ee8:	01010413          	addi	s0,sp,16
    mem_free(p);
    80001eec:	fffff097          	auipc	ra,0xfffff
    80001ef0:	2c0080e7          	jalr	704(ra) # 800011ac <_Z8mem_freePv>
}
    80001ef4:	00813083          	ld	ra,8(sp)
    80001ef8:	00013403          	ld	s0,0(sp)
    80001efc:	01010113          	addi	sp,sp,16
    80001f00:	00008067          	ret

0000000080001f04 <_ZN6Thread10setRunningEPS_>:
void Thread::setRunning(Thread *thread) {
    80001f04:	ff010113          	addi	sp,sp,-16
    80001f08:	00813423          	sd	s0,8(sp)
    80001f0c:	01010413          	addi	s0,sp,16
    TCB::running = (TCB*) thread->myHandle;
    80001f10:	00853703          	ld	a4,8(a0)
    80001f14:	0000a797          	auipc	a5,0xa
    80001f18:	97c7b783          	ld	a5,-1668(a5) # 8000b890 <_GLOBAL_OFFSET_TABLE_+0x28>
    80001f1c:	00e7b023          	sd	a4,0(a5)
}
    80001f20:	00813403          	ld	s0,8(sp)
    80001f24:	01010113          	addi	sp,sp,16
    80001f28:	00008067          	ret

0000000080001f2c <_ZN6Thread17setMaximumThreadsEi>:
void Thread::setMaximumThreads(int num_of_threads) {
    80001f2c:	ff010113          	addi	sp,sp,-16
    80001f30:	00813423          	sd	s0,8(sp)
    80001f34:	01010413          	addi	s0,sp,16
    max_number = num_of_threads;
    80001f38:	0000a797          	auipc	a5,0xa
    80001f3c:	9ea7a023          	sw	a0,-1568(a5) # 8000b918 <_ZN6Thread10max_numberE>
}
    80001f40:	00813403          	ld	s0,8(sp)
    80001f44:	01010113          	addi	sp,sp,16
    80001f48:	00008067          	ret

0000000080001f4c <_ZN6Thread14startFromQueueEv>:
        return ret;
    }

    T *peekFirst()
    {
        if (!head) { return 0; }
    80001f4c:	0000a517          	auipc	a0,0xa
    80001f50:	9bc53503          	ld	a0,-1604(a0) # 8000b908 <_ZN6Thread15waiting_threadsE>
    80001f54:	06050863          	beqz	a0,80001fc4 <_ZN6Thread14startFromQueueEv+0x78>
        return head->data;
    80001f58:	00053783          	ld	a5,0(a0)
    if (waiting_threads.peekFirst()) {
    80001f5c:	06078463          	beqz	a5,80001fc4 <_ZN6Thread14startFromQueueEv+0x78>
void Thread::startFromQueue() {
    80001f60:	fe010113          	addi	sp,sp,-32
    80001f64:	00113c23          	sd	ra,24(sp)
    80001f68:	00813823          	sd	s0,16(sp)
    80001f6c:	00913423          	sd	s1,8(sp)
    80001f70:	02010413          	addi	s0,sp,32
        head = head->next;
    80001f74:	00853783          	ld	a5,8(a0)
    80001f78:	0000a717          	auipc	a4,0xa
    80001f7c:	98f73823          	sd	a5,-1648(a4) # 8000b908 <_ZN6Thread15waiting_threadsE>
        if (!head) { tail = 0; }
    80001f80:	02078c63          	beqz	a5,80001fb8 <_ZN6Thread14startFromQueueEv+0x6c>
        T *ret = elem->data;
    80001f84:	00053483          	ld	s1,0(a0)
        delete elem;
    80001f88:	00000097          	auipc	ra,0x0
    80001f8c:	ec4080e7          	jalr	-316(ra) # 80001e4c <_ZdlPv>
        thread_create(&thread->myHandle, thread->body, thread->arg);
    80001f90:	0184b603          	ld	a2,24(s1)
    80001f94:	0104b583          	ld	a1,16(s1)
    80001f98:	00848513          	addi	a0,s1,8
    80001f9c:	fffff097          	auipc	ra,0xfffff
    80001fa0:	258080e7          	jalr	600(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
}
    80001fa4:	01813083          	ld	ra,24(sp)
    80001fa8:	01013403          	ld	s0,16(sp)
    80001fac:	00813483          	ld	s1,8(sp)
    80001fb0:	02010113          	addi	sp,sp,32
    80001fb4:	00008067          	ret
        if (!head) { tail = 0; }
    80001fb8:	0000a797          	auipc	a5,0xa
    80001fbc:	9407bc23          	sd	zero,-1704(a5) # 8000b910 <_ZN6Thread15waiting_threadsE+0x8>
    80001fc0:	fc5ff06f          	j	80001f84 <_ZN6Thread14startFromQueueEv+0x38>
    } else currently_running--;
    80001fc4:	0000a717          	auipc	a4,0xa
    80001fc8:	94470713          	addi	a4,a4,-1724 # 8000b908 <_ZN6Thread15waiting_threadsE>
    80001fcc:	01472783          	lw	a5,20(a4)
    80001fd0:	fff7879b          	addiw	a5,a5,-1
    80001fd4:	00f72a23          	sw	a5,20(a4)
    80001fd8:	00008067          	ret

0000000080001fdc <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (*body)(void*), void* arg) {
    80001fdc:	ff010113          	addi	sp,sp,-16
    80001fe0:	00813423          	sd	s0,8(sp)
    80001fe4:	01010413          	addi	s0,sp,16
    80001fe8:	00009797          	auipc	a5,0x9
    80001fec:	6a078793          	addi	a5,a5,1696 # 8000b688 <_ZTV6Thread+0x10>
    80001ff0:	00f53023          	sd	a5,0(a0)
    this->myHandle = nullptr;
    80001ff4:	00053423          	sd	zero,8(a0)
    this->body = body;
    80001ff8:	00b53823          	sd	a1,16(a0)
    this->arg = arg;
    80001ffc:	00c53c23          	sd	a2,24(a0)
}
    80002000:	00813403          	ld	s0,8(sp)
    80002004:	01010113          	addi	sp,sp,16
    80002008:	00008067          	ret

000000008000200c <_ZN6ThreadC1Ev>:
Thread::Thread() {
    8000200c:	ff010113          	addi	sp,sp,-16
    80002010:	00813423          	sd	s0,8(sp)
    80002014:	01010413          	addi	s0,sp,16
    80002018:	00009797          	auipc	a5,0x9
    8000201c:	67078793          	addi	a5,a5,1648 # 8000b688 <_ZTV6Thread+0x10>
    80002020:	00f53023          	sd	a5,0(a0)
    this->myHandle = nullptr;
    80002024:	00053423          	sd	zero,8(a0)
    this->body = &Thread::runWrapper;
    80002028:	00000797          	auipc	a5,0x0
    8000202c:	d2878793          	addi	a5,a5,-728 # 80001d50 <_ZN6Thread10runWrapperEPv>
    80002030:	00f53823          	sd	a5,16(a0)
    this->arg = this;
    80002034:	00a53c23          	sd	a0,24(a0)
}
    80002038:	00813403          	ld	s0,8(sp)
    8000203c:	01010113          	addi	sp,sp,16
    80002040:	00008067          	ret

0000000080002044 <_ZN6Thread5startEv>:
int Thread::start() {
    80002044:	fe010113          	addi	sp,sp,-32
    80002048:	00113c23          	sd	ra,24(sp)
    8000204c:	00813823          	sd	s0,16(sp)
    80002050:	00913423          	sd	s1,8(sp)
    80002054:	02010413          	addi	s0,sp,32
    80002058:	00050493          	mv	s1,a0
    if (currently_running >= max_number) {
    8000205c:	0000a717          	auipc	a4,0xa
    80002060:	8ac70713          	addi	a4,a4,-1876 # 8000b908 <_ZN6Thread15waiting_threadsE>
    80002064:	01472783          	lw	a5,20(a4)
    80002068:	01072703          	lw	a4,16(a4)
    8000206c:	06e7c663          	blt	a5,a4,800020d8 <_ZN6Thread5startEv+0x94>
        Elem *elem = new Elem(data, 0);
    80002070:	01000513          	li	a0,16
    80002074:	00000097          	auipc	ra,0x0
    80002078:	d88080e7          	jalr	-632(ra) # 80001dfc <_Znwm>
        Elem(T *data, Elem *next) : data(data), next(next) {}
    8000207c:	00953023          	sd	s1,0(a0)
    80002080:	00053423          	sd	zero,8(a0)
        if (tail)
    80002084:	0000a797          	auipc	a5,0xa
    80002088:	88c7b783          	ld	a5,-1908(a5) # 8000b910 <_ZN6Thread15waiting_threadsE+0x8>
    8000208c:	02078c63          	beqz	a5,800020c4 <_ZN6Thread5startEv+0x80>
            tail->next = elem;
    80002090:	00a7b423          	sd	a0,8(a5)
            tail = elem;
    80002094:	0000a797          	auipc	a5,0xa
    80002098:	86a7be23          	sd	a0,-1924(a5) # 8000b910 <_ZN6Thread15waiting_threadsE+0x8>
        kprintString("Added");
    8000209c:	00007517          	auipc	a0,0x7
    800020a0:	01450513          	addi	a0,a0,20 # 800090b0 <CONSOLE_STATUS+0xa0>
    800020a4:	00001097          	auipc	ra,0x1
    800020a8:	d8c080e7          	jalr	-628(ra) # 80002e30 <_Z12kprintStringPKc>
}
    800020ac:	00000513          	li	a0,0
    800020b0:	01813083          	ld	ra,24(sp)
    800020b4:	01013403          	ld	s0,16(sp)
    800020b8:	00813483          	ld	s1,8(sp)
    800020bc:	02010113          	addi	sp,sp,32
    800020c0:	00008067          	ret
            head = tail = elem;
    800020c4:	0000a797          	auipc	a5,0xa
    800020c8:	84478793          	addi	a5,a5,-1980 # 8000b908 <_ZN6Thread15waiting_threadsE>
    800020cc:	00a7b423          	sd	a0,8(a5)
    800020d0:	00a7b023          	sd	a0,0(a5)
    800020d4:	fc9ff06f          	j	8000209c <_ZN6Thread5startEv+0x58>
        currently_running++;
    800020d8:	0017879b          	addiw	a5,a5,1
    800020dc:	0000a717          	auipc	a4,0xa
    800020e0:	84f72023          	sw	a5,-1984(a4) # 8000b91c <_ZN6Thread17currently_runningE>
        thread_create(&myHandle, body, arg);
    800020e4:	01853603          	ld	a2,24(a0)
    800020e8:	01053583          	ld	a1,16(a0)
    800020ec:	00850513          	addi	a0,a0,8
    800020f0:	fffff097          	auipc	ra,0xfffff
    800020f4:	104080e7          	jalr	260(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
        kprintString("Created");
    800020f8:	00007517          	auipc	a0,0x7
    800020fc:	fc050513          	addi	a0,a0,-64 # 800090b8 <CONSOLE_STATUS+0xa8>
    80002100:	00001097          	auipc	ra,0x1
    80002104:	d30080e7          	jalr	-720(ra) # 80002e30 <_Z12kprintStringPKc>
    80002108:	fa5ff06f          	j	800020ac <_ZN6Thread5startEv+0x68>

000000008000210c <_ZN6Thread8dispatchEv>:
void Thread::dispatch() {
    8000210c:	ff010113          	addi	sp,sp,-16
    80002110:	00113423          	sd	ra,8(sp)
    80002114:	00813023          	sd	s0,0(sp)
    80002118:	01010413          	addi	s0,sp,16
    thread_dispatch();
    8000211c:	fffff097          	auipc	ra,0xfffff
    80002120:	15c080e7          	jalr	348(ra) # 80001278 <_Z15thread_dispatchv>
}
    80002124:	00813083          	ld	ra,8(sp)
    80002128:	00013403          	ld	s0,0(sp)
    8000212c:	01010113          	addi	sp,sp,16
    80002130:	00008067          	ret

0000000080002134 <_ZN6Thread4joinEv>:
void Thread::join() {
    80002134:	ff010113          	addi	sp,sp,-16
    80002138:	00113423          	sd	ra,8(sp)
    8000213c:	00813023          	sd	s0,0(sp)
    80002140:	01010413          	addi	s0,sp,16
    thread_join(myHandle);
    80002144:	00853503          	ld	a0,8(a0)
    80002148:	fffff097          	auipc	ra,0xfffff
    8000214c:	3a8080e7          	jalr	936(ra) # 800014f0 <_Z11thread_joinP7_thread>
}
    80002150:	00813083          	ld	ra,8(sp)
    80002154:	00013403          	ld	s0,0(sp)
    80002158:	01010113          	addi	sp,sp,16
    8000215c:	00008067          	ret

0000000080002160 <_ZN6Thread5sleepEm>:
int Thread::sleep(time_t period) {
    80002160:	ff010113          	addi	sp,sp,-16
    80002164:	00113423          	sd	ra,8(sp)
    80002168:	00813023          	sd	s0,0(sp)
    8000216c:	01010413          	addi	s0,sp,16
    return time_sleep(period);
    80002170:	fffff097          	auipc	ra,0xfffff
    80002174:	2b4080e7          	jalr	692(ra) # 80001424 <_Z10time_sleepm>
}
    80002178:	00813083          	ld	ra,8(sp)
    8000217c:	00013403          	ld	s0,0(sp)
    80002180:	01010113          	addi	sp,sp,16
    80002184:	00008067          	ret

0000000080002188 <_ZN9SemaphoreC1Ej>:
Semaphore::Semaphore(unsigned int init) {
    80002188:	ff010113          	addi	sp,sp,-16
    8000218c:	00113423          	sd	ra,8(sp)
    80002190:	00813023          	sd	s0,0(sp)
    80002194:	01010413          	addi	s0,sp,16
    80002198:	00009797          	auipc	a5,0x9
    8000219c:	51878793          	addi	a5,a5,1304 # 8000b6b0 <_ZTV9Semaphore+0x10>
    800021a0:	00f53023          	sd	a5,0(a0)
    sem_open(&myHandle, init);
    800021a4:	00850513          	addi	a0,a0,8
    800021a8:	fffff097          	auipc	ra,0xfffff
    800021ac:	108080e7          	jalr	264(ra) # 800012b0 <_Z8sem_openPP4_semj>
}
    800021b0:	00813083          	ld	ra,8(sp)
    800021b4:	00013403          	ld	s0,0(sp)
    800021b8:	01010113          	addi	sp,sp,16
    800021bc:	00008067          	ret

00000000800021c0 <_ZN9Semaphore4waitEv>:
int Semaphore::wait() {
    800021c0:	ff010113          	addi	sp,sp,-16
    800021c4:	00113423          	sd	ra,8(sp)
    800021c8:	00813023          	sd	s0,0(sp)
    800021cc:	01010413          	addi	s0,sp,16
    return sem_wait(myHandle);
    800021d0:	00853503          	ld	a0,8(a0)
    800021d4:	fffff097          	auipc	ra,0xfffff
    800021d8:	158080e7          	jalr	344(ra) # 8000132c <_Z8sem_waitP4_sem>
}
    800021dc:	00813083          	ld	ra,8(sp)
    800021e0:	00013403          	ld	s0,0(sp)
    800021e4:	01010113          	addi	sp,sp,16
    800021e8:	00008067          	ret

00000000800021ec <_ZN9Semaphore6signalEv>:
int Semaphore::signal() {
    800021ec:	ff010113          	addi	sp,sp,-16
    800021f0:	00113423          	sd	ra,8(sp)
    800021f4:	00813023          	sd	s0,0(sp)
    800021f8:	01010413          	addi	s0,sp,16
    return sem_signal(myHandle);
    800021fc:	00853503          	ld	a0,8(a0)
    80002200:	fffff097          	auipc	ra,0xfffff
    80002204:	168080e7          	jalr	360(ra) # 80001368 <_Z10sem_signalP4_sem>
}
    80002208:	00813083          	ld	ra,8(sp)
    8000220c:	00013403          	ld	s0,0(sp)
    80002210:	01010113          	addi	sp,sp,16
    80002214:	00008067          	ret

0000000080002218 <_ZN9Semaphore6wait_nEi>:
    if (n <= 0) return -1;
    80002218:	02b05863          	blez	a1,80002248 <_ZN9Semaphore6wait_nEi+0x30>
int Semaphore::wait_n(int n) {
    8000221c:	ff010113          	addi	sp,sp,-16
    80002220:	00113423          	sd	ra,8(sp)
    80002224:	00813023          	sd	s0,0(sp)
    80002228:	01010413          	addi	s0,sp,16
    return sem_wait_n(myHandle, n);
    8000222c:	00853503          	ld	a0,8(a0)
    80002230:	fffff097          	auipc	ra,0xfffff
    80002234:	174080e7          	jalr	372(ra) # 800013a4 <_Z10sem_wait_nP4_semj>
}
    80002238:	00813083          	ld	ra,8(sp)
    8000223c:	00013403          	ld	s0,0(sp)
    80002240:	01010113          	addi	sp,sp,16
    80002244:	00008067          	ret
    if (n <= 0) return -1;
    80002248:	fff00513          	li	a0,-1
}
    8000224c:	00008067          	ret

0000000080002250 <_ZN9Semaphore8signal_nEi>:
    if (n <= 0) return -1;
    80002250:	02b05863          	blez	a1,80002280 <_ZN9Semaphore8signal_nEi+0x30>
int Semaphore::signal_n(int n) {
    80002254:	ff010113          	addi	sp,sp,-16
    80002258:	00113423          	sd	ra,8(sp)
    8000225c:	00813023          	sd	s0,0(sp)
    80002260:	01010413          	addi	s0,sp,16
    return sem_signal_n(myHandle, n);
    80002264:	00853503          	ld	a0,8(a0)
    80002268:	fffff097          	auipc	ra,0xfffff
    8000226c:	17c080e7          	jalr	380(ra) # 800013e4 <_Z12sem_signal_nP4_semj>
}
    80002270:	00813083          	ld	ra,8(sp)
    80002274:	00013403          	ld	s0,0(sp)
    80002278:	01010113          	addi	sp,sp,16
    8000227c:	00008067          	ret
    if (n <= 0) return -1;
    80002280:	fff00513          	li	a0,-1
}
    80002284:	00008067          	ret

0000000080002288 <_ZN7Console4getcEv>:
char Console::getc() {
    80002288:	ff010113          	addi	sp,sp,-16
    8000228c:	00113423          	sd	ra,8(sp)
    80002290:	00813023          	sd	s0,0(sp)
    80002294:	01010413          	addi	s0,sp,16
    return ::getc();
    80002298:	fffff097          	auipc	ra,0xfffff
    8000229c:	1a8080e7          	jalr	424(ra) # 80001440 <_Z4getcv>
}
    800022a0:	00813083          	ld	ra,8(sp)
    800022a4:	00013403          	ld	s0,0(sp)
    800022a8:	01010113          	addi	sp,sp,16
    800022ac:	00008067          	ret

00000000800022b0 <_ZN7Console4putcEc>:
void Console::putc(char c) {
    800022b0:	ff010113          	addi	sp,sp,-16
    800022b4:	00113423          	sd	ra,8(sp)
    800022b8:	00813023          	sd	s0,0(sp)
    800022bc:	01010413          	addi	s0,sp,16
    ::putc(c);
    800022c0:	fffff097          	auipc	ra,0xfffff
    800022c4:	1bc080e7          	jalr	444(ra) # 8000147c <_Z4putcc>
    800022c8:	00813083          	ld	ra,8(sp)
    800022cc:	00013403          	ld	s0,0(sp)
    800022d0:	01010113          	addi	sp,sp,16
    800022d4:	00008067          	ret

00000000800022d8 <_GLOBAL__sub_I__Znwm>:
    800022d8:	ff010113          	addi	sp,sp,-16
    800022dc:	00113423          	sd	ra,8(sp)
    800022e0:	00813023          	sd	s0,0(sp)
    800022e4:	01010413          	addi	s0,sp,16
    800022e8:	000105b7          	lui	a1,0x10
    800022ec:	fff58593          	addi	a1,a1,-1 # ffff <_entry-0x7fff0001>
    800022f0:	00100513          	li	a0,1
    800022f4:	00000097          	auipc	ra,0x0
    800022f8:	a90080e7          	jalr	-1392(ra) # 80001d84 <_Z41__static_initialization_and_destruction_0ii>
    800022fc:	00813083          	ld	ra,8(sp)
    80002300:	00013403          	ld	s0,0(sp)
    80002304:	01010113          	addi	sp,sp,16
    80002308:	00008067          	ret

000000008000230c <_ZN6Thread3runEv>:

    void join();

protected:
    Thread ();
    virtual void run () {}
    8000230c:	ff010113          	addi	sp,sp,-16
    80002310:	00813423          	sd	s0,8(sp)
    80002314:	01010413          	addi	s0,sp,16
    80002318:	00813403          	ld	s0,8(sp)
    8000231c:	01010113          	addi	sp,sp,16
    80002320:	00008067          	ret

0000000080002324 <_ZN5Riscv10popSppSpieEv>:
// Created by marko on 20.4.22..
//

#include "../h/riscv.hpp"

void Riscv::popSppSpie() {
    80002324:	ff010113          	addi	sp,sp,-16
    80002328:	00813423          	sd	s0,8(sp)
    8000232c:	01010413          	addi	s0,sp,16
   __asm__ volatile ("csrw sepc, ra");
    80002330:	14109073          	csrw	sepc,ra
    __asm__ volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
}

inline void Riscv::mc_sstatus(uint64 mask)
{
    __asm__ volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    80002334:	10000793          	li	a5,256
    80002338:	1007b073          	csrc	sstatus,a5
   mc_sstatus(SSTATUS_SPP);
   __asm__ volatile ("sret");
    8000233c:	10200073          	sret
}
    80002340:	00813403          	ld	s0,8(sp)
    80002344:	01010113          	addi	sp,sp,16
    80002348:	00008067          	ret

000000008000234c <_ZN3Sem4openEj>:
//

#include "../h/sem.hpp"
#include "../h/tcb.hpp"

Sem* Sem::open(unsigned n) {
    8000234c:	fe010113          	addi	sp,sp,-32
    80002350:	00113c23          	sd	ra,24(sp)
    80002354:	00813823          	sd	s0,16(sp)
    80002358:	00913423          	sd	s1,8(sp)
    8000235c:	02010413          	addi	s0,sp,32
    80002360:	00050493          	mv	s1,a0
    return new Sem(n);
    80002364:	01800513          	li	a0,24
    80002368:	00000097          	auipc	ra,0x0
    8000236c:	a94080e7          	jalr	-1388(ra) # 80001dfc <_Znwm>
    // void removeBlockedThread(TCB* thread);

    ~Sem() { close(); };

private:
    Sem(unsigned init = 1) : val(init), status(SEM_ACTIVE) { }
    80002370:	00952023          	sw	s1,0(a0)
    80002374:	00052223          	sw	zero,4(a0)
    List() : head(0), tail(0) {}
    80002378:	00053423          	sd	zero,8(a0)
    8000237c:	00053823          	sd	zero,16(a0)
}
    80002380:	01813083          	ld	ra,24(sp)
    80002384:	01013403          	ld	s0,16(sp)
    80002388:	00813483          	ld	s1,8(sp)
    8000238c:	02010113          	addi	sp,sp,32
    80002390:	00008067          	ret

0000000080002394 <_ZN3Sem5closeEv>:

int Sem::close() {
    if (status == SEM_INACTIVE) return -1;
    80002394:	00452703          	lw	a4,4(a0)
    80002398:	00100793          	li	a5,1
    8000239c:	08f70a63          	beq	a4,a5,80002430 <_ZN3Sem5closeEv+0x9c>
int Sem::close() {
    800023a0:	fe010113          	addi	sp,sp,-32
    800023a4:	00113c23          	sd	ra,24(sp)
    800023a8:	00813823          	sd	s0,16(sp)
    800023ac:	00913423          	sd	s1,8(sp)
    800023b0:	01213023          	sd	s2,0(sp)
    800023b4:	02010413          	addi	s0,sp,32
    800023b8:	00050913          	mv	s2,a0
    status = SEM_INACTIVE;
    800023bc:	00f52223          	sw	a5,4(a0)
        if (!head) { return 0; }
    800023c0:	00853503          	ld	a0,8(a0)
    800023c4:	02050463          	beqz	a0,800023ec <_ZN3Sem5closeEv+0x58>
        head = head->next;
    800023c8:	00853783          	ld	a5,8(a0)
    800023cc:	00f93423          	sd	a5,8(s2)
        if (!head) { tail = 0; }
    800023d0:	00078a63          	beqz	a5,800023e4 <_ZN3Sem5closeEv+0x50>
        T *ret = elem->data;
    800023d4:	00053483          	ld	s1,0(a0)
        delete elem;
    800023d8:	00000097          	auipc	ra,0x0
    800023dc:	a74080e7          	jalr	-1420(ra) # 80001e4c <_ZdlPv>
        return ret;
    800023e0:	0240006f          	j	80002404 <_ZN3Sem5closeEv+0x70>
        if (!head) { tail = 0; }
    800023e4:	00093823          	sd	zero,16(s2)
    800023e8:	fedff06f          	j	800023d4 <_ZN3Sem5closeEv+0x40>
        if (!head) { return 0; }
    800023ec:	00050493          	mv	s1,a0
    800023f0:	0140006f          	j	80002404 <_ZN3Sem5closeEv+0x70>
        if (!head) { tail = 0; }
    800023f4:	00093823          	sd	zero,16(s2)
        T *ret = elem->data;
    800023f8:	00053483          	ld	s1,0(a0)
        delete elem;
    800023fc:	00000097          	auipc	ra,0x0
    80002400:	a50080e7          	jalr	-1456(ra) # 80001e4c <_ZdlPv>

    TCB* thread = blockedQueue.removeFirst();
    while (thread != nullptr) {
    80002404:	02048a63          	beqz	s1,80002438 <_ZN3Sem5closeEv+0xa4>
    void unblock() { sem_blocked = false; }
    80002408:	04048023          	sb	zero,64(s1)
        thread->unblock();
        Scheduler::put(thread);
    8000240c:	00048513          	mv	a0,s1
    80002410:	00000097          	auipc	ra,0x0
    80002414:	2f0080e7          	jalr	752(ra) # 80002700 <_ZN9Scheduler3putEP3TCB>
        if (!head) { return 0; }
    80002418:	00893503          	ld	a0,8(s2)
    8000241c:	02050263          	beqz	a0,80002440 <_ZN3Sem5closeEv+0xac>
        head = head->next;
    80002420:	00853783          	ld	a5,8(a0)
    80002424:	00f93423          	sd	a5,8(s2)
        if (!head) { tail = 0; }
    80002428:	fc0798e3          	bnez	a5,800023f8 <_ZN3Sem5closeEv+0x64>
    8000242c:	fc9ff06f          	j	800023f4 <_ZN3Sem5closeEv+0x60>
    if (status == SEM_INACTIVE) return -1;
    80002430:	fff00513          	li	a0,-1
        thread = blockedQueue.removeFirst();
    }
    return 0;
}
    80002434:	00008067          	ret
    return 0;
    80002438:	00000513          	li	a0,0
    8000243c:	0080006f          	j	80002444 <_ZN3Sem5closeEv+0xb0>
    80002440:	00000513          	li	a0,0
}
    80002444:	01813083          	ld	ra,24(sp)
    80002448:	01013403          	ld	s0,16(sp)
    8000244c:	00813483          	ld	s1,8(sp)
    80002450:	00013903          	ld	s2,0(sp)
    80002454:	02010113          	addi	sp,sp,32
    80002458:	00008067          	ret

000000008000245c <_ZN3Sem6wait_nEj>:
int Sem::signal() {
    return signal_n(1);
}

int Sem::wait_n(unsigned n) {
    if (status == SEM_INACTIVE) return -1;
    8000245c:	00452703          	lw	a4,4(a0)
    80002460:	00100793          	li	a5,1
    80002464:	0af70e63          	beq	a4,a5,80002520 <_ZN3Sem6wait_nEj+0xc4>
int Sem::wait_n(unsigned n) {
    80002468:	fe010113          	addi	sp,sp,-32
    8000246c:	00113c23          	sd	ra,24(sp)
    80002470:	00813823          	sd	s0,16(sp)
    80002474:	00913423          	sd	s1,8(sp)
    80002478:	01213023          	sd	s2,0(sp)
    8000247c:	02010413          	addi	s0,sp,32
    80002480:	00050493          	mv	s1,a0

    if (val >= (int) n) {
    80002484:	00052783          	lw	a5,0(a0)
    80002488:	0005871b          	sext.w	a4,a1
    8000248c:	02e7c463          	blt	a5,a4,800024b4 <_ZN3Sem6wait_nEj+0x58>
        val -= n;
    80002490:	40b785bb          	subw	a1,a5,a1
    80002494:	00b52023          	sw	a1,0(a0)
        return 0;
    80002498:	00000513          	li	a0,0
    TCB::running->block(n);
    blockedQueue.addLast(TCB::running);
    TCB::yield();

    return status == SEM_INACTIVE ? -1 : 0;
}
    8000249c:	01813083          	ld	ra,24(sp)
    800024a0:	01013403          	ld	s0,16(sp)
    800024a4:	00813483          	ld	s1,8(sp)
    800024a8:	00013903          	ld	s2,0(sp)
    800024ac:	02010113          	addi	sp,sp,32
    800024b0:	00008067          	ret
    TCB::running->block(n);
    800024b4:	00009797          	auipc	a5,0x9
    800024b8:	3dc7b783          	ld	a5,988(a5) # 8000b890 <_GLOBAL_OFFSET_TABLE_+0x28>
    800024bc:	0007b903          	ld	s2,0(a5)
    void block(int amount) { sem_blocked = true; semWaitAmount = amount; }
    800024c0:	00100793          	li	a5,1
    800024c4:	04f90023          	sb	a5,64(s2)
    800024c8:	04e92223          	sw	a4,68(s2)
        Elem *elem = new Elem(data, 0);
    800024cc:	01000513          	li	a0,16
    800024d0:	00000097          	auipc	ra,0x0
    800024d4:	92c080e7          	jalr	-1748(ra) # 80001dfc <_Znwm>
        Elem(T *data, Elem *next) : data(data), next(next) {}
    800024d8:	01253023          	sd	s2,0(a0)
    800024dc:	00053423          	sd	zero,8(a0)
        if (tail)
    800024e0:	0104b783          	ld	a5,16(s1)
    800024e4:	02078463          	beqz	a5,8000250c <_ZN3Sem6wait_nEj+0xb0>
            tail->next = elem;
    800024e8:	00a7b423          	sd	a0,8(a5)
            tail = elem;
    800024ec:	00a4b823          	sd	a0,16(s1)
    TCB::yield();
    800024f0:	fffff097          	auipc	ra,0xfffff
    800024f4:	64c080e7          	jalr	1612(ra) # 80001b3c <_ZN3TCB5yieldEv>
    return status == SEM_INACTIVE ? -1 : 0;
    800024f8:	0044a703          	lw	a4,4(s1)
    800024fc:	00100793          	li	a5,1
    80002500:	00f70c63          	beq	a4,a5,80002518 <_ZN3Sem6wait_nEj+0xbc>
    80002504:	00000513          	li	a0,0
    80002508:	f95ff06f          	j	8000249c <_ZN3Sem6wait_nEj+0x40>
            head = tail = elem;
    8000250c:	00a4b823          	sd	a0,16(s1)
    80002510:	00a4b423          	sd	a0,8(s1)
    80002514:	fddff06f          	j	800024f0 <_ZN3Sem6wait_nEj+0x94>
    80002518:	fff00513          	li	a0,-1
    8000251c:	f81ff06f          	j	8000249c <_ZN3Sem6wait_nEj+0x40>
    if (status == SEM_INACTIVE) return -1;
    80002520:	fff00513          	li	a0,-1
}
    80002524:	00008067          	ret

0000000080002528 <_ZN3Sem4waitEv>:
int Sem::wait() {
    80002528:	ff010113          	addi	sp,sp,-16
    8000252c:	00113423          	sd	ra,8(sp)
    80002530:	00813023          	sd	s0,0(sp)
    80002534:	01010413          	addi	s0,sp,16
    return wait_n(1);
    80002538:	00100593          	li	a1,1
    8000253c:	00000097          	auipc	ra,0x0
    80002540:	f20080e7          	jalr	-224(ra) # 8000245c <_ZN3Sem6wait_nEj>
}
    80002544:	00813083          	ld	ra,8(sp)
    80002548:	00013403          	ld	s0,0(sp)
    8000254c:	01010113          	addi	sp,sp,16
    80002550:	00008067          	ret

0000000080002554 <_ZN3Sem8signal_nEj>:

int Sem::signal_n(unsigned n) {
    if (status == SEM_INACTIVE) return -1;
    80002554:	00452703          	lw	a4,4(a0)
    80002558:	00100793          	li	a5,1
    8000255c:	08f70e63          	beq	a4,a5,800025f8 <_ZN3Sem8signal_nEj+0xa4>
int Sem::signal_n(unsigned n) {
    80002560:	fe010113          	addi	sp,sp,-32
    80002564:	00113c23          	sd	ra,24(sp)
    80002568:	00813823          	sd	s0,16(sp)
    8000256c:	00913423          	sd	s1,8(sp)
    80002570:	01213023          	sd	s2,0(sp)
    80002574:	02010413          	addi	s0,sp,32
    80002578:	00050493          	mv	s1,a0

    val += (int) n;
    8000257c:	00052783          	lw	a5,0(a0)
    80002580:	00b785bb          	addw	a1,a5,a1
    80002584:	00b52023          	sw	a1,0(a0)
        if (!head) { return 0; }
    80002588:	00853903          	ld	s2,8(a0)
    8000258c:	04090263          	beqz	s2,800025d0 <_ZN3Sem8signal_nEj+0x7c>
        return head->data;
    80002590:	00093903          	ld	s2,0(s2)
    80002594:	03c0006f          	j	800025d0 <_ZN3Sem8signal_nEj+0x7c>
        if (!head) { tail = 0; }
    80002598:	0004b823          	sd	zero,16(s1)
        delete elem;
    8000259c:	00000097          	auipc	ra,0x0
    800025a0:	8b0080e7          	jalr	-1872(ra) # 80001e4c <_ZdlPv>
    int getSemWaitAmount() const { return semWaitAmount; }
    800025a4:	04492703          	lw	a4,68(s2)
    TCB* front = blockedQueue.peekFirst();
    while (front != nullptr && front->getSemWaitAmount() <= val) {
        blockedQueue.removeFirst();
        val -= front->getSemWaitAmount();
    800025a8:	0004a783          	lw	a5,0(s1)
    800025ac:	40e787bb          	subw	a5,a5,a4
    800025b0:	00f4a023          	sw	a5,0(s1)
    void unblock() { sem_blocked = false; }
    800025b4:	04090023          	sb	zero,64(s2)
        front->unblock();
        Scheduler::put(front);
    800025b8:	00090513          	mv	a0,s2
    800025bc:	00000097          	auipc	ra,0x0
    800025c0:	144080e7          	jalr	324(ra) # 80002700 <_ZN9Scheduler3putEP3TCB>
        if (!head) { return 0; }
    800025c4:	0084b783          	ld	a5,8(s1)
    800025c8:	04078463          	beqz	a5,80002610 <_ZN3Sem8signal_nEj+0xbc>
        return head->data;
    800025cc:	0007b903          	ld	s2,0(a5)
    while (front != nullptr && front->getSemWaitAmount() <= val) {
    800025d0:	02090863          	beqz	s2,80002600 <_ZN3Sem8signal_nEj+0xac>
    int getSemWaitAmount() const { return semWaitAmount; }
    800025d4:	04492783          	lw	a5,68(s2)
    800025d8:	0004a703          	lw	a4,0(s1)
    800025dc:	02f74663          	blt	a4,a5,80002608 <_ZN3Sem8signal_nEj+0xb4>
        if (!head) { return 0; }
    800025e0:	0084b503          	ld	a0,8(s1)
    800025e4:	fc0500e3          	beqz	a0,800025a4 <_ZN3Sem8signal_nEj+0x50>
        head = head->next;
    800025e8:	00853783          	ld	a5,8(a0)
    800025ec:	00f4b423          	sd	a5,8(s1)
        if (!head) { tail = 0; }
    800025f0:	fa0796e3          	bnez	a5,8000259c <_ZN3Sem8signal_nEj+0x48>
    800025f4:	fa5ff06f          	j	80002598 <_ZN3Sem8signal_nEj+0x44>
    if (status == SEM_INACTIVE) return -1;
    800025f8:	fff00513          	li	a0,-1
        front = blockedQueue.peekFirst();
    }

    return 0;
}
    800025fc:	00008067          	ret
    return 0;
    80002600:	00000513          	li	a0,0
    80002604:	0100006f          	j	80002614 <_ZN3Sem8signal_nEj+0xc0>
    80002608:	00000513          	li	a0,0
    8000260c:	0080006f          	j	80002614 <_ZN3Sem8signal_nEj+0xc0>
    80002610:	00000513          	li	a0,0
}
    80002614:	01813083          	ld	ra,24(sp)
    80002618:	01013403          	ld	s0,16(sp)
    8000261c:	00813483          	ld	s1,8(sp)
    80002620:	00013903          	ld	s2,0(sp)
    80002624:	02010113          	addi	sp,sp,32
    80002628:	00008067          	ret

000000008000262c <_ZN3Sem6signalEv>:
int Sem::signal() {
    8000262c:	ff010113          	addi	sp,sp,-16
    80002630:	00113423          	sd	ra,8(sp)
    80002634:	00813023          	sd	s0,0(sp)
    80002638:	01010413          	addi	s0,sp,16
    return signal_n(1);
    8000263c:	00100593          	li	a1,1
    80002640:	00000097          	auipc	ra,0x0
    80002644:	f14080e7          	jalr	-236(ra) # 80002554 <_ZN3Sem8signal_nEj>
}
    80002648:	00813083          	ld	ra,8(sp)
    8000264c:	00013403          	ld	s0,0(sp)
    80002650:	01010113          	addi	sp,sp,16
    80002654:	00008067          	ret

0000000080002658 <_Z41__static_initialization_and_destruction_0ii>:
    return readyThreadsQueue.removeFirst();
}

void Scheduler::put(TCB* tcb) {
    readyThreadsQueue.addLast(tcb);
    80002658:	ff010113          	addi	sp,sp,-16
    8000265c:	00813423          	sd	s0,8(sp)
    80002660:	01010413          	addi	s0,sp,16
    80002664:	00100793          	li	a5,1
    80002668:	00f50863          	beq	a0,a5,80002678 <_Z41__static_initialization_and_destruction_0ii+0x20>
    8000266c:	00813403          	ld	s0,8(sp)
    80002670:	01010113          	addi	sp,sp,16
    80002674:	00008067          	ret
    80002678:	000107b7          	lui	a5,0x10
    8000267c:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80002680:	fef596e3          	bne	a1,a5,8000266c <_Z41__static_initialization_and_destruction_0ii+0x14>
    List() : head(0), tail(0) {}
    80002684:	00009797          	auipc	a5,0x9
    80002688:	29c78793          	addi	a5,a5,668 # 8000b920 <_ZN9Scheduler17readyThreadsQueueE>
    8000268c:	0007b023          	sd	zero,0(a5)
    80002690:	0007b423          	sd	zero,8(a5)
    80002694:	fd9ff06f          	j	8000266c <_Z41__static_initialization_and_destruction_0ii+0x14>

0000000080002698 <_ZN9Scheduler3getEv>:
TCB *Scheduler::get() {
    80002698:	fe010113          	addi	sp,sp,-32
    8000269c:	00113c23          	sd	ra,24(sp)
    800026a0:	00813823          	sd	s0,16(sp)
    800026a4:	00913423          	sd	s1,8(sp)
    800026a8:	02010413          	addi	s0,sp,32
        if (!head) { return 0; }
    800026ac:	00009517          	auipc	a0,0x9
    800026b0:	27453503          	ld	a0,628(a0) # 8000b920 <_ZN9Scheduler17readyThreadsQueueE>
    800026b4:	04050263          	beqz	a0,800026f8 <_ZN9Scheduler3getEv+0x60>
        head = head->next;
    800026b8:	00853783          	ld	a5,8(a0)
    800026bc:	00009717          	auipc	a4,0x9
    800026c0:	26f73223          	sd	a5,612(a4) # 8000b920 <_ZN9Scheduler17readyThreadsQueueE>
        if (!head) { tail = 0; }
    800026c4:	02078463          	beqz	a5,800026ec <_ZN9Scheduler3getEv+0x54>
        T *ret = elem->data;
    800026c8:	00053483          	ld	s1,0(a0)
        delete elem;
    800026cc:	fffff097          	auipc	ra,0xfffff
    800026d0:	780080e7          	jalr	1920(ra) # 80001e4c <_ZdlPv>
}
    800026d4:	00048513          	mv	a0,s1
    800026d8:	01813083          	ld	ra,24(sp)
    800026dc:	01013403          	ld	s0,16(sp)
    800026e0:	00813483          	ld	s1,8(sp)
    800026e4:	02010113          	addi	sp,sp,32
    800026e8:	00008067          	ret
        if (!head) { tail = 0; }
    800026ec:	00009797          	auipc	a5,0x9
    800026f0:	2207be23          	sd	zero,572(a5) # 8000b928 <_ZN9Scheduler17readyThreadsQueueE+0x8>
    800026f4:	fd5ff06f          	j	800026c8 <_ZN9Scheduler3getEv+0x30>
        if (!head) { return 0; }
    800026f8:	00050493          	mv	s1,a0
    return readyThreadsQueue.removeFirst();
    800026fc:	fd9ff06f          	j	800026d4 <_ZN9Scheduler3getEv+0x3c>

0000000080002700 <_ZN9Scheduler3putEP3TCB>:
void Scheduler::put(TCB* tcb) {
    80002700:	fe010113          	addi	sp,sp,-32
    80002704:	00113c23          	sd	ra,24(sp)
    80002708:	00813823          	sd	s0,16(sp)
    8000270c:	00913423          	sd	s1,8(sp)
    80002710:	02010413          	addi	s0,sp,32
    80002714:	00050493          	mv	s1,a0
        Elem *elem = new Elem(data, 0);
    80002718:	01000513          	li	a0,16
    8000271c:	fffff097          	auipc	ra,0xfffff
    80002720:	6e0080e7          	jalr	1760(ra) # 80001dfc <_Znwm>
        Elem(T *data, Elem *next) : data(data), next(next) {}
    80002724:	00953023          	sd	s1,0(a0)
    80002728:	00053423          	sd	zero,8(a0)
        if (tail)
    8000272c:	00009797          	auipc	a5,0x9
    80002730:	1fc7b783          	ld	a5,508(a5) # 8000b928 <_ZN9Scheduler17readyThreadsQueueE+0x8>
    80002734:	02078263          	beqz	a5,80002758 <_ZN9Scheduler3putEP3TCB+0x58>
            tail->next = elem;
    80002738:	00a7b423          	sd	a0,8(a5)
            tail = elem;
    8000273c:	00009797          	auipc	a5,0x9
    80002740:	1ea7b623          	sd	a0,492(a5) # 8000b928 <_ZN9Scheduler17readyThreadsQueueE+0x8>
    80002744:	01813083          	ld	ra,24(sp)
    80002748:	01013403          	ld	s0,16(sp)
    8000274c:	00813483          	ld	s1,8(sp)
    80002750:	02010113          	addi	sp,sp,32
    80002754:	00008067          	ret
            head = tail = elem;
    80002758:	00009797          	auipc	a5,0x9
    8000275c:	1c878793          	addi	a5,a5,456 # 8000b920 <_ZN9Scheduler17readyThreadsQueueE>
    80002760:	00a7b423          	sd	a0,8(a5)
    80002764:	00a7b023          	sd	a0,0(a5)
    80002768:	fddff06f          	j	80002744 <_ZN9Scheduler3putEP3TCB+0x44>

000000008000276c <_GLOBAL__sub_I__ZN9Scheduler17readyThreadsQueueE>:
    8000276c:	ff010113          	addi	sp,sp,-16
    80002770:	00113423          	sd	ra,8(sp)
    80002774:	00813023          	sd	s0,0(sp)
    80002778:	01010413          	addi	s0,sp,16
    8000277c:	000105b7          	lui	a1,0x10
    80002780:	fff58593          	addi	a1,a1,-1 # ffff <_entry-0x7fff0001>
    80002784:	00100513          	li	a0,1
    80002788:	00000097          	auipc	ra,0x0
    8000278c:	ed0080e7          	jalr	-304(ra) # 80002658 <_Z41__static_initialization_and_destruction_0ii>
    80002790:	00813083          	ld	ra,8(sp)
    80002794:	00013403          	ld	s0,0(sp)
    80002798:	01010113          	addi	sp,sp,16
    8000279c:	00008067          	ret

00000000800027a0 <_ZN15MemoryAllocator4initEv>:
int* MemoryAllocator::memMap = nullptr;
int MemoryAllocator::numOfBlocks = 0;
uint64 MemoryAllocator::start = 0;

// inicijalizacija parametara alokatora
void MemoryAllocator::init() {
    800027a0:	ff010113          	addi	sp,sp,-16
    800027a4:	00813423          	sd	s0,8(sp)
    800027a8:	01010413          	addi	s0,sp,16
    memMap = (int*)HEAP_START_ADDR;
    800027ac:	00009797          	auipc	a5,0x9
    800027b0:	0c47b783          	ld	a5,196(a5) # 8000b870 <_GLOBAL_OFFSET_TABLE_+0x8>
    800027b4:	0007b703          	ld	a4,0(a5)
    800027b8:	00009697          	auipc	a3,0x9
    800027bc:	17868693          	addi	a3,a3,376 # 8000b930 <_ZN15MemoryAllocator6memMapE>
    800027c0:	00e6b023          	sd	a4,0(a3)
    numOfBlocks = ((uint64)HEAP_END_ADDR - (uint64)HEAP_START_ADDR) / MEM_BLOCK_SIZE;
    800027c4:	00009797          	auipc	a5,0x9
    800027c8:	0d47b783          	ld	a5,212(a5) # 8000b898 <_GLOBAL_OFFSET_TABLE_+0x30>
    800027cc:	0007b783          	ld	a5,0(a5)
    800027d0:	40e787b3          	sub	a5,a5,a4
    800027d4:	0067d793          	srli	a5,a5,0x6
    800027d8:	0007879b          	sext.w	a5,a5
    800027dc:	00f6a423          	sw	a5,8(a3)
    start = (uint64)HEAP_START_ADDR + numOfBlocks * sizeof(int);
    800027e0:	00279793          	slli	a5,a5,0x2
    800027e4:	00f707b3          	add	a5,a4,a5
    800027e8:	00f6b823          	sd	a5,16(a3)

    for (int i = 0; i < numOfBlocks; i++) {
    800027ec:	00000793          	li	a5,0
    800027f0:	00009717          	auipc	a4,0x9
    800027f4:	14872703          	lw	a4,328(a4) # 8000b938 <_ZN15MemoryAllocator11numOfBlocksE>
    800027f8:	02e7d063          	bge	a5,a4,80002818 <_ZN15MemoryAllocator4initEv+0x78>
        memMap[i] = 0;
    800027fc:	00279693          	slli	a3,a5,0x2
    80002800:	00009717          	auipc	a4,0x9
    80002804:	13073703          	ld	a4,304(a4) # 8000b930 <_ZN15MemoryAllocator6memMapE>
    80002808:	00d70733          	add	a4,a4,a3
    8000280c:	00072023          	sw	zero,0(a4)
    for (int i = 0; i < numOfBlocks; i++) {
    80002810:	0017879b          	addiw	a5,a5,1
    80002814:	fddff06f          	j	800027f0 <_ZN15MemoryAllocator4initEv+0x50>
    }
    memMap[0] = numOfBlocks;
    80002818:	00009797          	auipc	a5,0x9
    8000281c:	1187b783          	ld	a5,280(a5) # 8000b930 <_ZN15MemoryAllocator6memMapE>
    80002820:	00e7a023          	sw	a4,0(a5)
}
    80002824:	00813403          	ld	s0,8(sp)
    80002828:	01010113          	addi	sp,sp,16
    8000282c:	00008067          	ret

0000000080002830 <_Z3absi>:
/*
Implementirati funkciju alloc koja treba da alocira deo memorije zadate velicine size
susednih blokova po first fit algoritmu i vrati redni broj prvog bloka koji je alociran,
a u slučaju da slobodnog prostora nema, vraća -1.
*/
int abs(int a) { return a > 0 ? a : -a; }
    80002830:	ff010113          	addi	sp,sp,-16
    80002834:	00813423          	sd	s0,8(sp)
    80002838:	01010413          	addi	s0,sp,16
    8000283c:	41f5579b          	sraiw	a5,a0,0x1f
    80002840:	00f54533          	xor	a0,a0,a5
    80002844:	40f5053b          	subw	a0,a0,a5
    80002848:	00813403          	ld	s0,8(sp)
    8000284c:	01010113          	addi	sp,sp,16
    80002850:	00008067          	ret

0000000080002854 <_ZN15MemoryAllocator5allocEi>:

int MemoryAllocator::alloc(int bytes_size) {
    80002854:	fd010113          	addi	sp,sp,-48
    80002858:	02113423          	sd	ra,40(sp)
    8000285c:	02813023          	sd	s0,32(sp)
    80002860:	00913c23          	sd	s1,24(sp)
    80002864:	01213823          	sd	s2,16(sp)
    80002868:	01313423          	sd	s3,8(sp)
    8000286c:	03010413          	addi	s0,sp,48
    int blocks_size = (bytes_size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    80002870:	03f50513          	addi	a0,a0,63
    if (blocks_size < 0 || blocks_size > numOfBlocks) return -1;
    80002874:	06054a63          	bltz	a0,800028e8 <_ZN15MemoryAllocator5allocEi+0x94>
    80002878:	40655913          	srai	s2,a0,0x6
    8000287c:	00009997          	auipc	s3,0x9
    80002880:	0bc9a983          	lw	s3,188(s3) # 8000b938 <_ZN15MemoryAllocator11numOfBlocksE>
    80002884:	0729c663          	blt	s3,s2,800028f0 <_ZN15MemoryAllocator5allocEi+0x9c>

    for (int i = 0; i < numOfBlocks; i += abs(memMap[i])) {
    80002888:	00000493          	li	s1,0
    8000288c:	0734d663          	bge	s1,s3,800028f8 <_ZN15MemoryAllocator5allocEi+0xa4>
        if (memMap[i] >= blocks_size) {
    80002890:	00009797          	auipc	a5,0x9
    80002894:	0a07b783          	ld	a5,160(a5) # 8000b930 <_ZN15MemoryAllocator6memMapE>
    80002898:	00249713          	slli	a4,s1,0x2
    8000289c:	00e786b3          	add	a3,a5,a4
    800028a0:	0006a503          	lw	a0,0(a3)
    800028a4:	01255a63          	bge	a0,s2,800028b8 <_ZN15MemoryAllocator5allocEi+0x64>
    for (int i = 0; i < numOfBlocks; i += abs(memMap[i])) {
    800028a8:	00000097          	auipc	ra,0x0
    800028ac:	f88080e7          	jalr	-120(ra) # 80002830 <_Z3absi>
    800028b0:	00a484bb          	addw	s1,s1,a0
    800028b4:	fd9ff06f          	j	8000288c <_ZN15MemoryAllocator5allocEi+0x38>
            if (memMap[i] > blocks_size) memMap[i + blocks_size] = memMap[i] - blocks_size;
    800028b8:	00a95c63          	bge	s2,a0,800028d0 <_ZN15MemoryAllocator5allocEi+0x7c>
    800028bc:	012486bb          	addw	a3,s1,s2
    800028c0:	00269693          	slli	a3,a3,0x2
    800028c4:	00d787b3          	add	a5,a5,a3
    800028c8:	4125053b          	subw	a0,a0,s2
    800028cc:	00a7a023          	sw	a0,0(a5)
            memMap[i] = -blocks_size;
    800028d0:	00009797          	auipc	a5,0x9
    800028d4:	0607b783          	ld	a5,96(a5) # 8000b930 <_ZN15MemoryAllocator6memMapE>
    800028d8:	00e78733          	add	a4,a5,a4
    800028dc:	4120093b          	negw	s2,s2
    800028e0:	01272023          	sw	s2,0(a4)
            return i;
    800028e4:	0180006f          	j	800028fc <_ZN15MemoryAllocator5allocEi+0xa8>
    if (blocks_size < 0 || blocks_size > numOfBlocks) return -1;
    800028e8:	fff00493          	li	s1,-1
    800028ec:	0100006f          	j	800028fc <_ZN15MemoryAllocator5allocEi+0xa8>
    800028f0:	fff00493          	li	s1,-1
    800028f4:	0080006f          	j	800028fc <_ZN15MemoryAllocator5allocEi+0xa8>
        }
    }
    return -1;
    800028f8:	fff00493          	li	s1,-1
}
    800028fc:	00048513          	mv	a0,s1
    80002900:	02813083          	ld	ra,40(sp)
    80002904:	02013403          	ld	s0,32(sp)
    80002908:	01813483          	ld	s1,24(sp)
    8000290c:	01013903          	ld	s2,16(sp)
    80002910:	00813983          	ld	s3,8(sp)
    80002914:	03010113          	addi	sp,sp,48
    80002918:	00008067          	ret

000000008000291c <_ZN15MemoryAllocator9mem_allocEm>:

// metoda omotac za alloc, tj. mem_alloc
void* MemoryAllocator::mem_alloc(size_t size) {
    8000291c:	ff010113          	addi	sp,sp,-16
    80002920:	00113423          	sd	ra,8(sp)
    80002924:	00813023          	sd	s0,0(sp)
    80002928:	01010413          	addi	s0,sp,16
    int block_index = alloc(size);
    8000292c:	0005051b          	sext.w	a0,a0
    80002930:	00000097          	auipc	ra,0x0
    80002934:	f24080e7          	jalr	-220(ra) # 80002854 <_ZN15MemoryAllocator5allocEi>
    if (block_index == -1) return nullptr;
    80002938:	fff00793          	li	a5,-1
    8000293c:	02f50263          	beq	a0,a5,80002960 <_ZN15MemoryAllocator9mem_allocEm+0x44>
    return (void*)(start + block_index * MEM_BLOCK_SIZE);
    80002940:	00651513          	slli	a0,a0,0x6
    80002944:	00009797          	auipc	a5,0x9
    80002948:	ffc7b783          	ld	a5,-4(a5) # 8000b940 <_ZN15MemoryAllocator5startE>
    8000294c:	00f50533          	add	a0,a0,a5
}
    80002950:	00813083          	ld	ra,8(sp)
    80002954:	00013403          	ld	s0,0(sp)
    80002958:	01010113          	addi	sp,sp,16
    8000295c:	00008067          	ret
    if (block_index == -1) return nullptr;
    80002960:	00000513          	li	a0,0
    80002964:	fedff06f          	j	80002950 <_ZN15MemoryAllocator9mem_allocEm+0x34>

0000000080002968 <_ZN15MemoryAllocator8mem_freeEPv>:

// metoda za oslobadjanje memorije pocevsi od bloka koji sadrzi *ptr
int MemoryAllocator::mem_free(void *ptr) {
    if (ptr == nullptr) return -1;
    80002968:	12050c63          	beqz	a0,80002aa0 <_ZN15MemoryAllocator8mem_freeEPv+0x138>
int MemoryAllocator::mem_free(void *ptr) {
    8000296c:	fc010113          	addi	sp,sp,-64
    80002970:	02113c23          	sd	ra,56(sp)
    80002974:	02813823          	sd	s0,48(sp)
    80002978:	02913423          	sd	s1,40(sp)
    8000297c:	03213023          	sd	s2,32(sp)
    80002980:	01313c23          	sd	s3,24(sp)
    80002984:	01413823          	sd	s4,16(sp)
    80002988:	01513423          	sd	s5,8(sp)
    8000298c:	01613023          	sd	s6,0(sp)
    80002990:	04010413          	addi	s0,sp,64
    int block_index = ((uint64)ptr - start) / MEM_BLOCK_SIZE;
    80002994:	00009797          	auipc	a5,0x9
    80002998:	f9c78793          	addi	a5,a5,-100 # 8000b930 <_ZN15MemoryAllocator6memMapE>
    8000299c:	0107b903          	ld	s2,16(a5)
    800029a0:	41250933          	sub	s2,a0,s2
    800029a4:	00695913          	srli	s2,s2,0x6
    800029a8:	0009091b          	sext.w	s2,s2
    if (memMap[block_index] >= 0) return -1;
    800029ac:	00291993          	slli	s3,s2,0x2
    800029b0:	0007b783          	ld	a5,0(a5)
    800029b4:	013787b3          	add	a5,a5,s3
    800029b8:	0007a703          	lw	a4,0(a5)
    800029bc:	0e075663          	bgez	a4,80002aa8 <_ZN15MemoryAllocator8mem_freeEPv+0x140>
    memMap[block_index] = -memMap[block_index];
    800029c0:	40e0073b          	negw	a4,a4
    800029c4:	00e7a023          	sw	a4,0(a5)

    // spajanje sa narednim blokom ako je slobodan (i svim narednim dokle god su slobodni)
    int next = block_index + memMap[block_index];
    800029c8:	00009797          	auipc	a5,0x9
    800029cc:	f687b783          	ld	a5,-152(a5) # 8000b930 <_ZN15MemoryAllocator6memMapE>
    800029d0:	013787b3          	add	a5,a5,s3
    800029d4:	0007a783          	lw	a5,0(a5)
    800029d8:	012787bb          	addw	a5,a5,s2
    while (next < numOfBlocks && memMap[next] > 0) {
    800029dc:	00009717          	auipc	a4,0x9
    800029e0:	f5c72703          	lw	a4,-164(a4) # 8000b938 <_ZN15MemoryAllocator11numOfBlocksE>
    800029e4:	04e7da63          	bge	a5,a4,80002a38 <_ZN15MemoryAllocator8mem_freeEPv+0xd0>
    800029e8:	00009717          	auipc	a4,0x9
    800029ec:	f4873703          	ld	a4,-184(a4) # 8000b930 <_ZN15MemoryAllocator6memMapE>
    800029f0:	00279793          	slli	a5,a5,0x2
    800029f4:	00f706b3          	add	a3,a4,a5
    800029f8:	0006a603          	lw	a2,0(a3)
    800029fc:	08c05e63          	blez	a2,80002a98 <_ZN15MemoryAllocator8mem_freeEPv+0x130>
        memMap[block_index] += memMap[next];
    80002a00:	01370733          	add	a4,a4,s3
    80002a04:	00072683          	lw	a3,0(a4)
    80002a08:	00c686bb          	addw	a3,a3,a2
    80002a0c:	00d72023          	sw	a3,0(a4)
        memMap[next] = 0;
    80002a10:	00009697          	auipc	a3,0x9
    80002a14:	f2068693          	addi	a3,a3,-224 # 8000b930 <_ZN15MemoryAllocator6memMapE>
    80002a18:	0006b703          	ld	a4,0(a3)
    80002a1c:	00f707b3          	add	a5,a4,a5
    80002a20:	0007a023          	sw	zero,0(a5)
        next = block_index + memMap[block_index];
    80002a24:	0006b783          	ld	a5,0(a3)
    80002a28:	013787b3          	add	a5,a5,s3
    80002a2c:	0007a783          	lw	a5,0(a5)
    80002a30:	012787bb          	addw	a5,a5,s2
    while (next < numOfBlocks && memMap[next] > 0) {
    80002a34:	fa9ff06f          	j	800029dc <_ZN15MemoryAllocator8mem_freeEPv+0x74>
    80002a38:	00000493          	li	s1,0
    }

    // spajanje sa prethodinim blokom ako je slobodan
    int prev = 0;
    while (prev < block_index) {
    80002a3c:	0724da63          	bge	s1,s2,80002ab0 <_ZN15MemoryAllocator8mem_freeEPv+0x148>
        int step = abs(memMap[prev]);
    80002a40:	00009b17          	auipc	s6,0x9
    80002a44:	ef0b3b03          	ld	s6,-272(s6) # 8000b930 <_ZN15MemoryAllocator6memMapE>
    80002a48:	00249a13          	slli	s4,s1,0x2
    80002a4c:	014b0a33          	add	s4,s6,s4
    80002a50:	000a2a83          	lw	s5,0(s4)
    80002a54:	000a8513          	mv	a0,s5
    80002a58:	00000097          	auipc	ra,0x0
    80002a5c:	dd8080e7          	jalr	-552(ra) # 80002830 <_Z3absi>
        if (step == 0) break;           // guard
    80002a60:	04050a63          	beqz	a0,80002ab4 <_ZN15MemoryAllocator8mem_freeEPv+0x14c>
        int candidate = prev + step;
    80002a64:	00a484bb          	addw	s1,s1,a0
        if (candidate == block_index) { // prev je direktni prethodnik
    80002a68:	fc991ae3          	bne	s2,s1,80002a3c <_ZN15MemoryAllocator8mem_freeEPv+0xd4>
            if (memMap[prev] > 0) {     // ako je slobodan - spoji
    80002a6c:	07505863          	blez	s5,80002adc <_ZN15MemoryAllocator8mem_freeEPv+0x174>
                memMap[prev] += memMap[block_index];
    80002a70:	013b0b33          	add	s6,s6,s3
    80002a74:	000b2783          	lw	a5,0(s6)
    80002a78:	00fa8abb          	addw	s5,s5,a5
    80002a7c:	015a2023          	sw	s5,0(s4)
                memMap[block_index] = 0;
    80002a80:	00009797          	auipc	a5,0x9
    80002a84:	eb07b783          	ld	a5,-336(a5) # 8000b930 <_ZN15MemoryAllocator6memMapE>
    80002a88:	013789b3          	add	s3,a5,s3
    80002a8c:	0009a023          	sw	zero,0(s3)
            break;
        }
        prev = candidate;
    }

    return 0;
    80002a90:	00000513          	li	a0,0
    80002a94:	0200006f          	j	80002ab4 <_ZN15MemoryAllocator8mem_freeEPv+0x14c>
    80002a98:	00000493          	li	s1,0
    80002a9c:	fa1ff06f          	j	80002a3c <_ZN15MemoryAllocator8mem_freeEPv+0xd4>
    if (ptr == nullptr) return -1;
    80002aa0:	fff00513          	li	a0,-1
    80002aa4:	00008067          	ret
    if (memMap[block_index] >= 0) return -1;
    80002aa8:	fff00513          	li	a0,-1
    80002aac:	0080006f          	j	80002ab4 <_ZN15MemoryAllocator8mem_freeEPv+0x14c>
    return 0;
    80002ab0:	00000513          	li	a0,0
    80002ab4:	03813083          	ld	ra,56(sp)
    80002ab8:	03013403          	ld	s0,48(sp)
    80002abc:	02813483          	ld	s1,40(sp)
    80002ac0:	02013903          	ld	s2,32(sp)
    80002ac4:	01813983          	ld	s3,24(sp)
    80002ac8:	01013a03          	ld	s4,16(sp)
    80002acc:	00813a83          	ld	s5,8(sp)
    80002ad0:	00013b03          	ld	s6,0(sp)
    80002ad4:	04010113          	addi	sp,sp,64
    80002ad8:	00008067          	ret
    return 0;
    80002adc:	00000513          	li	a0,0
    80002ae0:	fd5ff06f          	j	80002ab4 <_ZN15MemoryAllocator8mem_freeEPv+0x14c>

0000000080002ae4 <handleSupervisorTrap>:
#include "../h/riscv.hpp"
#include "../lib/console.h"
#include "../h/tcb.hpp"
#include "../h/print.hpp"

extern "C" void handleSupervisorTrap(Registers* registersContext) {
    80002ae4:	f7010113          	addi	sp,sp,-144
    80002ae8:	08113423          	sd	ra,136(sp)
    80002aec:	08813023          	sd	s0,128(sp)
    80002af0:	06913c23          	sd	s1,120(sp)
    80002af4:	07213823          	sd	s2,112(sp)
    80002af8:	09010413          	addi	s0,sp,144
    80002afc:	00050493          	mv	s1,a0
    __asm__ volatile ("csrr %[scause], scause" : [scause] "=r"(scause));
    80002b00:	142027f3          	csrr	a5,scause
    80002b04:	faf43023          	sd	a5,-96(s0)
    return scause;
    80002b08:	fa043783          	ld	a5,-96(s0)
    uint64 volatile scause = Riscv::r_scause();
    80002b0c:	fcf43c23          	sd	a5,-40(s0)

    if (scause == 0x0000000000000008UL || scause == 0x0000000000000009UL) {
    80002b10:	fd843703          	ld	a4,-40(s0)
    80002b14:	00800793          	li	a5,8
    80002b18:	0cf70863          	beq	a4,a5,80002be8 <handleSupervisorTrap+0x104>
    80002b1c:	fd843703          	ld	a4,-40(s0)
    80002b20:	00900793          	li	a5,9
    80002b24:	0cf70263          	beq	a4,a5,80002be8 <handleSupervisorTrap+0x104>
            }
        }

        Riscv::w_sstatus(sstatus);
        Riscv::w_sepc(sepc);
    } else if (scause == 0x8000000000000001UL) {
    80002b28:	fd843703          	ld	a4,-40(s0)
    80002b2c:	fff00793          	li	a5,-1
    80002b30:	03f79793          	slli	a5,a5,0x3f
    80002b34:	00178793          	addi	a5,a5,1
    80002b38:	2af70863          	beq	a4,a5,80002de8 <handleSupervisorTrap+0x304>
        //    TCB::timeSliceCounter = 0;
        //    TCB::dispatch();
        //    Riscv::w_sstatus(sstatus);
        //    Riscv::w_sepc(sepc);
        // }
    } else if (scause == 0x8000000000000009UL) {
    80002b3c:	fd843703          	ld	a4,-40(s0)
    80002b40:	fff00793          	li	a5,-1
    80002b44:	03f79793          	slli	a5,a5,0x3f
    80002b48:	00978793          	addi	a5,a5,9
    80002b4c:	2af70463          	beq	a4,a5,80002df4 <handleSupervisorTrap+0x310>
    __asm__ volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80002b50:	141027f3          	csrr	a5,sepc
    80002b54:	fcf43823          	sd	a5,-48(s0)
    return sepc;
    80002b58:	fd043783          	ld	a5,-48(s0)
        uint64 volatile sstatus = Riscv::r_sstatus();
        console_handler();
        Riscv::w_sstatus(sstatus);
        Riscv::w_sepc(sepc);
    } else {
        uint64 volatile sepc = Riscv::r_sepc();
    80002b5c:	f8f43823          	sd	a5,-112(s0)
}

inline uint64 Riscv::r_sstatus()
{
    uint64 volatile sstatus;
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80002b60:	100027f3          	csrr	a5,sstatus
    80002b64:	fcf43423          	sd	a5,-56(s0)
    return sstatus;
    80002b68:	fc843783          	ld	a5,-56(s0)
        uint64 volatile sstatus = Riscv::r_sstatus();
    80002b6c:	f8f43c23          	sd	a5,-104(s0)

        kprintString("Unexpected trap! scause=");
    80002b70:	00006517          	auipc	a0,0x6
    80002b74:	55050513          	addi	a0,a0,1360 # 800090c0 <CONSOLE_STATUS+0xb0>
    80002b78:	00000097          	auipc	ra,0x0
    80002b7c:	2b8080e7          	jalr	696(ra) # 80002e30 <_Z12kprintStringPKc>
        kprintInteger(scause);
    80002b80:	fd843503          	ld	a0,-40(s0)
    80002b84:	00000097          	auipc	ra,0x0
    80002b88:	31c080e7          	jalr	796(ra) # 80002ea0 <_Z13kprintIntegerm>
        kprintString(" sepc=");
    80002b8c:	00006517          	auipc	a0,0x6
    80002b90:	55450513          	addi	a0,a0,1364 # 800090e0 <CONSOLE_STATUS+0xd0>
    80002b94:	00000097          	auipc	ra,0x0
    80002b98:	29c080e7          	jalr	668(ra) # 80002e30 <_Z12kprintStringPKc>
        kprintInteger(sepc);
    80002b9c:	f9043503          	ld	a0,-112(s0)
    80002ba0:	00000097          	auipc	ra,0x0
    80002ba4:	300080e7          	jalr	768(ra) # 80002ea0 <_Z13kprintIntegerm>
        kprintString(" sstatus=");
    80002ba8:	00006517          	auipc	a0,0x6
    80002bac:	54050513          	addi	a0,a0,1344 # 800090e8 <CONSOLE_STATUS+0xd8>
    80002bb0:	00000097          	auipc	ra,0x0
    80002bb4:	280080e7          	jalr	640(ra) # 80002e30 <_Z12kprintStringPKc>
        kprintInteger(sstatus);
    80002bb8:	f9843503          	ld	a0,-104(s0)
    80002bbc:	00000097          	auipc	ra,0x0
    80002bc0:	2e4080e7          	jalr	740(ra) # 80002ea0 <_Z13kprintIntegerm>
        kprintString("\n");
    80002bc4:	00007517          	auipc	a0,0x7
    80002bc8:	98450513          	addi	a0,a0,-1660 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80002bcc:	00000097          	auipc	ra,0x0
    80002bd0:	264080e7          	jalr	612(ra) # 80002e30 <_Z12kprintStringPKc>

        uint32 kill_code = 0x5555;
        uint32* end_addr = (uint32*) 0x100000;
        *end_addr = kill_code;
    80002bd4:	00100737          	lui	a4,0x100
    80002bd8:	000057b7          	lui	a5,0x5
    80002bdc:	5557879b          	addiw	a5,a5,1365
    80002be0:	00f72023          	sw	a5,0(a4) # 100000 <_entry-0x7ff00000>
    }
}
    80002be4:	0740006f          	j	80002c58 <handleSupervisorTrap+0x174>
    __asm__ volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80002be8:	141027f3          	csrr	a5,sepc
    80002bec:	faf43823          	sd	a5,-80(s0)
    return sepc;
    80002bf0:	fb043783          	ld	a5,-80(s0)
        uint64 volatile sepc = Riscv::r_sepc() + 4;
    80002bf4:	00478793          	addi	a5,a5,4 # 5004 <_entry-0x7fffaffc>
    80002bf8:	f6f43823          	sd	a5,-144(s0)
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80002bfc:	100027f3          	csrr	a5,sstatus
    80002c00:	faf43423          	sd	a5,-88(s0)
    return sstatus;
    80002c04:	fa843783          	ld	a5,-88(s0)
        uint64 volatile sstatus = Riscv::r_sstatus();
    80002c08:	f6f43c23          	sd	a5,-136(s0)
        uint64 op_code = registersContext->a0;
    80002c0c:	0504b783          	ld	a5,80(s1)
        switch (op_code) {
    80002c10:	05100713          	li	a4,81
    80002c14:	02f76a63          	bltu	a4,a5,80002c48 <handleSupervisorTrap+0x164>
    80002c18:	00279793          	slli	a5,a5,0x2
    80002c1c:	00006717          	auipc	a4,0x6
    80002c20:	4d870713          	addi	a4,a4,1240 # 800090f4 <CONSOLE_STATUS+0xe4>
    80002c24:	00e787b3          	add	a5,a5,a4
    80002c28:	0007a783          	lw	a5,0(a5)
    80002c2c:	00e787b3          	add	a5,a5,a4
    80002c30:	00078067          	jr	a5
                uint64 ret = (uint64) MemoryAllocator::mem_alloc(registersContext->a1 * MEM_BLOCK_SIZE);
    80002c34:	0584b503          	ld	a0,88(s1)
    80002c38:	00651513          	slli	a0,a0,0x6
    80002c3c:	00000097          	auipc	ra,0x0
    80002c40:	ce0080e7          	jalr	-800(ra) # 8000291c <_ZN15MemoryAllocator9mem_allocEm>
                registersContext->a0 = ret;
    80002c44:	04a4b823          	sd	a0,80(s1)
        Riscv::w_sstatus(sstatus);
    80002c48:	f7843783          	ld	a5,-136(s0)
}

inline void Riscv::w_sstatus(uint64 sstatus)
{
    __asm__ volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80002c4c:	10079073          	csrw	sstatus,a5
        Riscv::w_sepc(sepc);
    80002c50:	f7043783          	ld	a5,-144(s0)
    __asm__ volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    80002c54:	14179073          	csrw	sepc,a5
}
    80002c58:	08813083          	ld	ra,136(sp)
    80002c5c:	08013403          	ld	s0,128(sp)
    80002c60:	07813483          	ld	s1,120(sp)
    80002c64:	07013903          	ld	s2,112(sp)
    80002c68:	09010113          	addi	sp,sp,144
    80002c6c:	00008067          	ret
                uint64 ret = MemoryAllocator::mem_free((void*) registersContext->a1);
    80002c70:	0584b503          	ld	a0,88(s1)
    80002c74:	00000097          	auipc	ra,0x0
    80002c78:	cf4080e7          	jalr	-780(ra) # 80002968 <_ZN15MemoryAllocator8mem_freeEPv>
                registersContext->a0 = ret;
    80002c7c:	04a4b823          	sd	a0,80(s1)
                break;
    80002c80:	fc9ff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                TCB** handle = (TCB**) registersContext->a1;
    80002c84:	0584b903          	ld	s2,88(s1)
                *handle = TCB::createThread((TCB::Body) registersContext->a2, (void*) registersContext->a3);
    80002c88:	0684b583          	ld	a1,104(s1)
    80002c8c:	0604b503          	ld	a0,96(s1)
    80002c90:	fffff097          	auipc	ra,0xfffff
    80002c94:	da8080e7          	jalr	-600(ra) # 80001a38 <_ZN3TCB12createThreadEPFvPvES0_>
    80002c98:	00a93023          	sd	a0,0(s2)
                if (*handle == nullptr) registersContext->a0 = -1;
    80002c9c:	00050663          	beqz	a0,80002ca8 <handleSupervisorTrap+0x1c4>
                else registersContext->a0 = 0;
    80002ca0:	0404b823          	sd	zero,80(s1)
    80002ca4:	fa5ff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                if (*handle == nullptr) registersContext->a0 = -1;
    80002ca8:	fff00793          	li	a5,-1
    80002cac:	04f4b823          	sd	a5,80(s1)
    80002cb0:	f99ff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                TCB::running->setFinished(true);
    80002cb4:	00009797          	auipc	a5,0x9
    80002cb8:	bdc7b783          	ld	a5,-1060(a5) # 8000b890 <_GLOBAL_OFFSET_TABLE_+0x28>
    80002cbc:	0007b783          	ld	a5,0(a5)
    void setFinished(bool finished) { TCB::finished = finished; }
    80002cc0:	00100713          	li	a4,1
    80002cc4:	02e78423          	sb	a4,40(a5)
                TCB::timeSliceCounter = 0;
    80002cc8:	00009797          	auipc	a5,0x9
    80002ccc:	bb07b783          	ld	a5,-1104(a5) # 8000b878 <_GLOBAL_OFFSET_TABLE_+0x10>
    80002cd0:	0007b023          	sd	zero,0(a5)
                TCB::dispatch();
    80002cd4:	fffff097          	auipc	ra,0xfffff
    80002cd8:	e88080e7          	jalr	-376(ra) # 80001b5c <_ZN3TCB8dispatchEv>
                break;
    80002cdc:	f6dff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                TCB::timeSliceCounter = 0;
    80002ce0:	00009797          	auipc	a5,0x9
    80002ce4:	b987b783          	ld	a5,-1128(a5) # 8000b878 <_GLOBAL_OFFSET_TABLE_+0x10>
    80002ce8:	0007b023          	sd	zero,0(a5)
                TCB::dispatch();
    80002cec:	fffff097          	auipc	ra,0xfffff
    80002cf0:	e70080e7          	jalr	-400(ra) # 80001b5c <_ZN3TCB8dispatchEv>
                break;
    80002cf4:	f55ff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                Sem** handle = (Sem**) registersContext->a1;
    80002cf8:	0584b903          	ld	s2,88(s1)
                *handle = Sem::open((unsigned) registersContext->a2);
    80002cfc:	0604a503          	lw	a0,96(s1)
    80002d00:	fffff097          	auipc	ra,0xfffff
    80002d04:	64c080e7          	jalr	1612(ra) # 8000234c <_ZN3Sem4openEj>
    80002d08:	00a93023          	sd	a0,0(s2)
                if (*handle == nullptr) registersContext->a0 = -1;
    80002d0c:	00050663          	beqz	a0,80002d18 <handleSupervisorTrap+0x234>
                else registersContext->a0 = 0;
    80002d10:	0404b823          	sd	zero,80(s1)
    80002d14:	f35ff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                if (*handle == nullptr) registersContext->a0 = -1;
    80002d18:	fff00793          	li	a5,-1
    80002d1c:	04f4b823          	sd	a5,80(s1)
    80002d20:	f29ff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                uint64 ret = (uint64) ((Sem*) registersContext->a1)->close();
    80002d24:	0584b503          	ld	a0,88(s1)
    80002d28:	fffff097          	auipc	ra,0xfffff
    80002d2c:	66c080e7          	jalr	1644(ra) # 80002394 <_ZN3Sem5closeEv>
                registersContext->a0 = ret;
    80002d30:	04a4b823          	sd	a0,80(s1)
                break;
    80002d34:	f15ff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                uint64 ret = (uint64) ((Sem*) registersContext->a1)->wait();
    80002d38:	0584b503          	ld	a0,88(s1)
    80002d3c:	fffff097          	auipc	ra,0xfffff
    80002d40:	7ec080e7          	jalr	2028(ra) # 80002528 <_ZN3Sem4waitEv>
                registersContext->a0 = ret;
    80002d44:	04a4b823          	sd	a0,80(s1)
                break;
    80002d48:	f01ff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                uint64 ret = (uint64) ((Sem*) registersContext->a1)->signal();
    80002d4c:	0584b503          	ld	a0,88(s1)
    80002d50:	00000097          	auipc	ra,0x0
    80002d54:	8dc080e7          	jalr	-1828(ra) # 8000262c <_ZN3Sem6signalEv>
                registersContext->a0 = ret;
    80002d58:	04a4b823          	sd	a0,80(s1)
                break;
    80002d5c:	eedff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                uint64 ret = (uint64) ((Sem*) registersContext->a1)->wait_n(n);
    80002d60:	0604a583          	lw	a1,96(s1)
    80002d64:	0584b503          	ld	a0,88(s1)
    80002d68:	fffff097          	auipc	ra,0xfffff
    80002d6c:	6f4080e7          	jalr	1780(ra) # 8000245c <_ZN3Sem6wait_nEj>
                registersContext->a0 = ret;
    80002d70:	04a4b823          	sd	a0,80(s1)
                break;
    80002d74:	ed5ff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                uint64 ret = (uint64) ((Sem*) registersContext->a1)->signal_n(n);
    80002d78:	0604a583          	lw	a1,96(s1)
    80002d7c:	0584b503          	ld	a0,88(s1)
    80002d80:	fffff097          	auipc	ra,0xfffff
    80002d84:	7d4080e7          	jalr	2004(ra) # 80002554 <_ZN3Sem8signal_nEj>
                registersContext->a0 = ret;
    80002d88:	04a4b823          	sd	a0,80(s1)
                break;
    80002d8c:	ebdff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                registersContext->a0 = (uint64) __getc();
    80002d90:	00006097          	auipc	ra,0x6
    80002d94:	9b8080e7          	jalr	-1608(ra) # 80008748 <__getc>
    80002d98:	04a4b823          	sd	a0,80(s1)
                break;
    80002d9c:	eadff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                __putc((char) registersContext->a1);
    80002da0:	0584c503          	lbu	a0,88(s1)
    80002da4:	00006097          	auipc	ra,0x6
    80002da8:	968080e7          	jalr	-1688(ra) # 8000870c <__putc>
                break;
    80002dac:	e9dff06f          	j	80002c48 <handleSupervisorTrap+0x164>
    static int getMyID() { return running->myID; }
    80002db0:	00009797          	auipc	a5,0x9
    80002db4:	ae07b783          	ld	a5,-1312(a5) # 8000b890 <_GLOBAL_OFFSET_TABLE_+0x28>
    80002db8:	0007b783          	ld	a5,0(a5)
    80002dbc:	0487a783          	lw	a5,72(a5)
                registersContext->a0 = (uint64) TCB::getMyID();
    80002dc0:	04f4b823          	sd	a5,80(s1)
                TCB::dispatch();
    80002dc4:	fffff097          	auipc	ra,0xfffff
    80002dc8:	d98080e7          	jalr	-616(ra) # 80001b5c <_ZN3TCB8dispatchEv>
                break;
    80002dcc:	e7dff06f          	j	80002c48 <handleSupervisorTrap+0x164>
                TCB::join((TCB*) registersContext->a1);
    80002dd0:	0584b503          	ld	a0,88(s1)
    80002dd4:	fffff097          	auipc	ra,0xfffff
    80002dd8:	df8080e7          	jalr	-520(ra) # 80001bcc <_ZN3TCB4joinEPS_>
                TCB::dispatch();
    80002ddc:	fffff097          	auipc	ra,0xfffff
    80002de0:	d80080e7          	jalr	-640(ra) # 80001b5c <_ZN3TCB8dispatchEv>
                break;
    80002de4:	e65ff06f          	j	80002c48 <handleSupervisorTrap+0x164>
    __asm__ volatile ("csrc sip, %[mask]" : : [mask] "r"(mask));
    80002de8:	00200793          	li	a5,2
    80002dec:	1447b073          	csrc	sip,a5
}
    80002df0:	e69ff06f          	j	80002c58 <handleSupervisorTrap+0x174>
    __asm__ volatile ("csrr %[sepc], sepc" : [sepc] "=r"(sepc));
    80002df4:	141027f3          	csrr	a5,sepc
    80002df8:	fcf43023          	sd	a5,-64(s0)
    return sepc;
    80002dfc:	fc043783          	ld	a5,-64(s0)
        uint64 volatile sepc = Riscv::r_sepc();
    80002e00:	f8f43023          	sd	a5,-128(s0)
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80002e04:	100027f3          	csrr	a5,sstatus
    80002e08:	faf43c23          	sd	a5,-72(s0)
    return sstatus;
    80002e0c:	fb843783          	ld	a5,-72(s0)
        uint64 volatile sstatus = Riscv::r_sstatus();
    80002e10:	f8f43423          	sd	a5,-120(s0)
        console_handler();
    80002e14:	00006097          	auipc	ra,0x6
    80002e18:	96c080e7          	jalr	-1684(ra) # 80008780 <console_handler>
        Riscv::w_sstatus(sstatus);
    80002e1c:	f8843783          	ld	a5,-120(s0)
    __asm__ volatile ("csrw sstatus, %[sstatus]" : : [sstatus] "r"(sstatus));
    80002e20:	10079073          	csrw	sstatus,a5
        Riscv::w_sepc(sepc);
    80002e24:	f8043783          	ld	a5,-128(s0)
    __asm__ volatile ("csrw sepc, %[sepc]" : : [sepc] "r"(sepc));
    80002e28:	14179073          	csrw	sepc,a5
}
    80002e2c:	e2dff06f          	j	80002c58 <handleSupervisorTrap+0x174>

0000000080002e30 <_Z12kprintStringPKc>:
#include "../h/print.hpp"
#include "../lib/console.h"
#include "../h/riscv.hpp"

void kprintString(char const *string)
{
    80002e30:	fd010113          	addi	sp,sp,-48
    80002e34:	02113423          	sd	ra,40(sp)
    80002e38:	02813023          	sd	s0,32(sp)
    80002e3c:	00913c23          	sd	s1,24(sp)
    80002e40:	01213823          	sd	s2,16(sp)
    80002e44:	03010413          	addi	s0,sp,48
    80002e48:	00050493          	mv	s1,a0
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80002e4c:	100027f3          	csrr	a5,sstatus
    80002e50:	fcf43c23          	sd	a5,-40(s0)
    return sstatus;
    80002e54:	fd843903          	ld	s2,-40(s0)
    __asm__ volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    80002e58:	00200793          	li	a5,2
    80002e5c:	1007b073          	csrc	sstatus,a5
    uint64 sstatus = Riscv::r_sstatus();
    Riscv::mc_sstatus(Riscv::SSTATUS_SIE);
    while (*string != '\0')
    80002e60:	0004c503          	lbu	a0,0(s1)
    80002e64:	00050a63          	beqz	a0,80002e78 <_Z12kprintStringPKc+0x48>
    {
        __putc(*string);
    80002e68:	00006097          	auipc	ra,0x6
    80002e6c:	8a4080e7          	jalr	-1884(ra) # 8000870c <__putc>
        string++;
    80002e70:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80002e74:	fedff06f          	j	80002e60 <_Z12kprintStringPKc+0x30>
    }
    Riscv::ms_sstatus(sstatus & Riscv::SSTATUS_SIE ? Riscv::SSTATUS_SIE : 0);
    80002e78:	0009091b          	sext.w	s2,s2
    80002e7c:	00297913          	andi	s2,s2,2
    80002e80:	0009091b          	sext.w	s2,s2
    __asm__ volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
    80002e84:	10092073          	csrs	sstatus,s2
}
    80002e88:	02813083          	ld	ra,40(sp)
    80002e8c:	02013403          	ld	s0,32(sp)
    80002e90:	01813483          	ld	s1,24(sp)
    80002e94:	01013903          	ld	s2,16(sp)
    80002e98:	03010113          	addi	sp,sp,48
    80002e9c:	00008067          	ret

0000000080002ea0 <_Z13kprintIntegerm>:

void kprintInteger(uint64 integer)
{
    80002ea0:	fc010113          	addi	sp,sp,-64
    80002ea4:	02113c23          	sd	ra,56(sp)
    80002ea8:	02813823          	sd	s0,48(sp)
    80002eac:	02913423          	sd	s1,40(sp)
    80002eb0:	03213023          	sd	s2,32(sp)
    80002eb4:	04010413          	addi	s0,sp,64
    __asm__ volatile ("csrr %[sstatus], sstatus" : [sstatus] "=r"(sstatus));
    80002eb8:	100027f3          	csrr	a5,sstatus
    80002ebc:	fcf43423          	sd	a5,-56(s0)
    return sstatus;
    80002ec0:	fc843903          	ld	s2,-56(s0)
    __asm__ volatile ("csrc sstatus, %[mask]" : : [mask] "r"(mask));
    80002ec4:	00200793          	li	a5,2
    80002ec8:	1007b073          	csrc	sstatus,a5
    {
        neg = 1;
        x = -integer;
    } else
    {
        x = integer;
    80002ecc:	0005051b          	sext.w	a0,a0
    }

    i = 0;
    80002ed0:	00000493          	li	s1,0
    do
    {
        buf[i++] = digits[x % 10];
    80002ed4:	00a00613          	li	a2,10
    80002ed8:	02c5773b          	remuw	a4,a0,a2
    80002edc:	02071693          	slli	a3,a4,0x20
    80002ee0:	0206d693          	srli	a3,a3,0x20
    80002ee4:	00006717          	auipc	a4,0x6
    80002ee8:	35c70713          	addi	a4,a4,860 # 80009240 <_ZZ13kprintIntegermE6digits>
    80002eec:	00d70733          	add	a4,a4,a3
    80002ef0:	00074703          	lbu	a4,0(a4)
    80002ef4:	fe040693          	addi	a3,s0,-32
    80002ef8:	009687b3          	add	a5,a3,s1
    80002efc:	0014849b          	addiw	s1,s1,1
    80002f00:	fee78823          	sb	a4,-16(a5)
    } while ((x /= 10) != 0);
    80002f04:	0005071b          	sext.w	a4,a0
    80002f08:	02c5553b          	divuw	a0,a0,a2
    80002f0c:	00900793          	li	a5,9
    80002f10:	fce7e2e3          	bltu	a5,a4,80002ed4 <_Z13kprintIntegerm+0x34>
    if (neg)
        buf[i++] = '-';

    while (--i >= 0)
    80002f14:	fff4849b          	addiw	s1,s1,-1
    80002f18:	0004ce63          	bltz	s1,80002f34 <_Z13kprintIntegerm+0x94>
        __putc(buf[i]);
    80002f1c:	fe040793          	addi	a5,s0,-32
    80002f20:	009787b3          	add	a5,a5,s1
    80002f24:	ff07c503          	lbu	a0,-16(a5)
    80002f28:	00005097          	auipc	ra,0x5
    80002f2c:	7e4080e7          	jalr	2020(ra) # 8000870c <__putc>
    80002f30:	fe5ff06f          	j	80002f14 <_Z13kprintIntegerm+0x74>
    Riscv::ms_sstatus(sstatus & Riscv::SSTATUS_SIE ? Riscv::SSTATUS_SIE : 0);
    80002f34:	0009091b          	sext.w	s2,s2
    80002f38:	00297913          	andi	s2,s2,2
    80002f3c:	0009091b          	sext.w	s2,s2
    __asm__ volatile ("csrs sstatus, %[mask]" : : [mask] "r"(mask));
    80002f40:	10092073          	csrs	sstatus,s2
    80002f44:	03813083          	ld	ra,56(sp)
    80002f48:	03013403          	ld	s0,48(sp)
    80002f4c:	02813483          	ld	s1,40(sp)
    80002f50:	02013903          	ld	s2,32(sp)
    80002f54:	04010113          	addi	sp,sp,64
    80002f58:	00008067          	ret

0000000080002f5c <_ZL16producerKeyboardPv>:
    sem_t wait;
};

static volatile int threadEnd = 0;

static void producerKeyboard(void *arg) {
    80002f5c:	fe010113          	addi	sp,sp,-32
    80002f60:	00113c23          	sd	ra,24(sp)
    80002f64:	00813823          	sd	s0,16(sp)
    80002f68:	00913423          	sd	s1,8(sp)
    80002f6c:	01213023          	sd	s2,0(sp)
    80002f70:	02010413          	addi	s0,sp,32
    80002f74:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;

    int key;
    int i = 0;
    printString("Nigger ");
    80002f78:	00006517          	auipc	a0,0x6
    80002f7c:	2d850513          	addi	a0,a0,728 # 80009250 <_ZZ13kprintIntegermE6digits+0x10>
    80002f80:	00002097          	auipc	ra,0x2
    80002f84:	478080e7          	jalr	1144(ra) # 800053f8 <_Z11printStringPKc>
    printInt(i % (10 * data->id));
    80002f88:	00000613          	li	a2,0
    80002f8c:	00a00593          	li	a1,10
    80002f90:	00000513          	li	a0,0
    80002f94:	00002097          	auipc	ra,0x2
    80002f98:	614080e7          	jalr	1556(ra) # 800055a8 <_Z8printIntiii>
    int i = 0;
    80002f9c:	00000913          	li	s2,0
    80002fa0:	00c0006f          	j	80002fac <_ZL16producerKeyboardPv+0x50>
    while ((key = getc()) != 0x1b) {
        data->buffer->put(key);
        i++;

        if (i % (10 * data->id) == 0) {
            thread_dispatch();
    80002fa4:	ffffe097          	auipc	ra,0xffffe
    80002fa8:	2d4080e7          	jalr	724(ra) # 80001278 <_Z15thread_dispatchv>
    while ((key = getc()) != 0x1b) {
    80002fac:	ffffe097          	auipc	ra,0xffffe
    80002fb0:	494080e7          	jalr	1172(ra) # 80001440 <_Z4getcv>
    80002fb4:	0005059b          	sext.w	a1,a0
    80002fb8:	01b00793          	li	a5,27
    80002fbc:	02f58a63          	beq	a1,a5,80002ff0 <_ZL16producerKeyboardPv+0x94>
        data->buffer->put(key);
    80002fc0:	0084b503          	ld	a0,8(s1)
    80002fc4:	00003097          	auipc	ra,0x3
    80002fc8:	400080e7          	jalr	1024(ra) # 800063c4 <_ZN6Buffer3putEi>
        i++;
    80002fcc:	0019071b          	addiw	a4,s2,1
    80002fd0:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80002fd4:	0004a683          	lw	a3,0(s1)
    80002fd8:	0026979b          	slliw	a5,a3,0x2
    80002fdc:	00d787bb          	addw	a5,a5,a3
    80002fe0:	0017979b          	slliw	a5,a5,0x1
    80002fe4:	02f767bb          	remw	a5,a4,a5
    80002fe8:	fc0792e3          	bnez	a5,80002fac <_ZL16producerKeyboardPv+0x50>
    80002fec:	fb9ff06f          	j	80002fa4 <_ZL16producerKeyboardPv+0x48>
        }
    }

    threadEnd = 1;
    80002ff0:	00100793          	li	a5,1
    80002ff4:	00009717          	auipc	a4,0x9
    80002ff8:	94f72a23          	sw	a5,-1708(a4) # 8000b948 <_ZL9threadEnd>
    data->buffer->put('!');
    80002ffc:	02100593          	li	a1,33
    80003000:	0084b503          	ld	a0,8(s1)
    80003004:	00003097          	auipc	ra,0x3
    80003008:	3c0080e7          	jalr	960(ra) # 800063c4 <_ZN6Buffer3putEi>

    sem_signal(data->wait);
    8000300c:	0104b503          	ld	a0,16(s1)
    80003010:	ffffe097          	auipc	ra,0xffffe
    80003014:	358080e7          	jalr	856(ra) # 80001368 <_Z10sem_signalP4_sem>
}
    80003018:	01813083          	ld	ra,24(sp)
    8000301c:	01013403          	ld	s0,16(sp)
    80003020:	00813483          	ld	s1,8(sp)
    80003024:	00013903          	ld	s2,0(sp)
    80003028:	02010113          	addi	sp,sp,32
    8000302c:	00008067          	ret

0000000080003030 <_ZL8producerPv>:

static void producer(void *arg) {
    80003030:	fe010113          	addi	sp,sp,-32
    80003034:	00113c23          	sd	ra,24(sp)
    80003038:	00813823          	sd	s0,16(sp)
    8000303c:	00913423          	sd	s1,8(sp)
    80003040:	01213023          	sd	s2,0(sp)
    80003044:	02010413          	addi	s0,sp,32
    80003048:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    8000304c:	00000913          	li	s2,0
    80003050:	00c0006f          	j	8000305c <_ZL8producerPv+0x2c>
    while (!threadEnd) {
        data->buffer->put(data->id + '0');
        i++;

        if (i % (10 * data->id) == 0) {
            thread_dispatch();
    80003054:	ffffe097          	auipc	ra,0xffffe
    80003058:	224080e7          	jalr	548(ra) # 80001278 <_Z15thread_dispatchv>
    while (!threadEnd) {
    8000305c:	00009797          	auipc	a5,0x9
    80003060:	8ec7a783          	lw	a5,-1812(a5) # 8000b948 <_ZL9threadEnd>
    80003064:	02079e63          	bnez	a5,800030a0 <_ZL8producerPv+0x70>
        data->buffer->put(data->id + '0');
    80003068:	0004a583          	lw	a1,0(s1)
    8000306c:	0305859b          	addiw	a1,a1,48
    80003070:	0084b503          	ld	a0,8(s1)
    80003074:	00003097          	auipc	ra,0x3
    80003078:	350080e7          	jalr	848(ra) # 800063c4 <_ZN6Buffer3putEi>
        i++;
    8000307c:	0019071b          	addiw	a4,s2,1
    80003080:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80003084:	0004a683          	lw	a3,0(s1)
    80003088:	0026979b          	slliw	a5,a3,0x2
    8000308c:	00d787bb          	addw	a5,a5,a3
    80003090:	0017979b          	slliw	a5,a5,0x1
    80003094:	02f767bb          	remw	a5,a4,a5
    80003098:	fc0792e3          	bnez	a5,8000305c <_ZL8producerPv+0x2c>
    8000309c:	fb9ff06f          	j	80003054 <_ZL8producerPv+0x24>
        }
    }

    sem_signal(data->wait);
    800030a0:	0104b503          	ld	a0,16(s1)
    800030a4:	ffffe097          	auipc	ra,0xffffe
    800030a8:	2c4080e7          	jalr	708(ra) # 80001368 <_Z10sem_signalP4_sem>
}
    800030ac:	01813083          	ld	ra,24(sp)
    800030b0:	01013403          	ld	s0,16(sp)
    800030b4:	00813483          	ld	s1,8(sp)
    800030b8:	00013903          	ld	s2,0(sp)
    800030bc:	02010113          	addi	sp,sp,32
    800030c0:	00008067          	ret

00000000800030c4 <_ZL8consumerPv>:

static void consumer(void *arg) {
    800030c4:	fd010113          	addi	sp,sp,-48
    800030c8:	02113423          	sd	ra,40(sp)
    800030cc:	02813023          	sd	s0,32(sp)
    800030d0:	00913c23          	sd	s1,24(sp)
    800030d4:	01213823          	sd	s2,16(sp)
    800030d8:	01313423          	sd	s3,8(sp)
    800030dc:	03010413          	addi	s0,sp,48
    800030e0:	00050913          	mv	s2,a0
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    800030e4:	00000993          	li	s3,0
    800030e8:	01c0006f          	j	80003104 <_ZL8consumerPv+0x40>
        i++;

        putc(key);

        if (i % (5 * data->id) == 0) {
            thread_dispatch();
    800030ec:	ffffe097          	auipc	ra,0xffffe
    800030f0:	18c080e7          	jalr	396(ra) # 80001278 <_Z15thread_dispatchv>
    800030f4:	0500006f          	j	80003144 <_ZL8consumerPv+0x80>
        }

        if (i % 80 == 0) {
            putc('\n');
    800030f8:	00a00513          	li	a0,10
    800030fc:	ffffe097          	auipc	ra,0xffffe
    80003100:	380080e7          	jalr	896(ra) # 8000147c <_Z4putcc>
    while (!threadEnd) {
    80003104:	00009797          	auipc	a5,0x9
    80003108:	8447a783          	lw	a5,-1980(a5) # 8000b948 <_ZL9threadEnd>
    8000310c:	06079063          	bnez	a5,8000316c <_ZL8consumerPv+0xa8>
        int key = data->buffer->get();
    80003110:	00893503          	ld	a0,8(s2)
    80003114:	00003097          	auipc	ra,0x3
    80003118:	340080e7          	jalr	832(ra) # 80006454 <_ZN6Buffer3getEv>
        i++;
    8000311c:	0019849b          	addiw	s1,s3,1
    80003120:	0004899b          	sext.w	s3,s1
        putc(key);
    80003124:	0ff57513          	andi	a0,a0,255
    80003128:	ffffe097          	auipc	ra,0xffffe
    8000312c:	354080e7          	jalr	852(ra) # 8000147c <_Z4putcc>
        if (i % (5 * data->id) == 0) {
    80003130:	00092703          	lw	a4,0(s2)
    80003134:	0027179b          	slliw	a5,a4,0x2
    80003138:	00e787bb          	addw	a5,a5,a4
    8000313c:	02f4e7bb          	remw	a5,s1,a5
    80003140:	fa0786e3          	beqz	a5,800030ec <_ZL8consumerPv+0x28>
        if (i % 80 == 0) {
    80003144:	05000793          	li	a5,80
    80003148:	02f4e4bb          	remw	s1,s1,a5
    8000314c:	fa049ce3          	bnez	s1,80003104 <_ZL8consumerPv+0x40>
    80003150:	fa9ff06f          	j	800030f8 <_ZL8consumerPv+0x34>
        }
    }

    while (data->buffer->getCnt() > 0) {
        int key = data->buffer->get();
    80003154:	00893503          	ld	a0,8(s2)
    80003158:	00003097          	auipc	ra,0x3
    8000315c:	2fc080e7          	jalr	764(ra) # 80006454 <_ZN6Buffer3getEv>
        putc(key);
    80003160:	0ff57513          	andi	a0,a0,255
    80003164:	ffffe097          	auipc	ra,0xffffe
    80003168:	318080e7          	jalr	792(ra) # 8000147c <_Z4putcc>
    while (data->buffer->getCnt() > 0) {
    8000316c:	00893503          	ld	a0,8(s2)
    80003170:	00003097          	auipc	ra,0x3
    80003174:	370080e7          	jalr	880(ra) # 800064e0 <_ZN6Buffer6getCntEv>
    80003178:	fca04ee3          	bgtz	a0,80003154 <_ZL8consumerPv+0x90>
    }

    sem_signal(data->wait);
    8000317c:	01093503          	ld	a0,16(s2)
    80003180:	ffffe097          	auipc	ra,0xffffe
    80003184:	1e8080e7          	jalr	488(ra) # 80001368 <_Z10sem_signalP4_sem>
}
    80003188:	02813083          	ld	ra,40(sp)
    8000318c:	02013403          	ld	s0,32(sp)
    80003190:	01813483          	ld	s1,24(sp)
    80003194:	01013903          	ld	s2,16(sp)
    80003198:	00813983          	ld	s3,8(sp)
    8000319c:	03010113          	addi	sp,sp,48
    800031a0:	00008067          	ret

00000000800031a4 <_Z22producerConsumer_C_APIv>:

void producerConsumer_C_API() {
    800031a4:	f9010113          	addi	sp,sp,-112
    800031a8:	06113423          	sd	ra,104(sp)
    800031ac:	06813023          	sd	s0,96(sp)
    800031b0:	04913c23          	sd	s1,88(sp)
    800031b4:	05213823          	sd	s2,80(sp)
    800031b8:	05313423          	sd	s3,72(sp)
    800031bc:	05413023          	sd	s4,64(sp)
    800031c0:	03513c23          	sd	s5,56(sp)
    800031c4:	03613823          	sd	s6,48(sp)
    800031c8:	07010413          	addi	s0,sp,112
        sem_wait(waitForAll);
    }

    sem_close(waitForAll);

    delete buffer;
    800031cc:	00010b13          	mv	s6,sp
    printString("Unesite broj proizvodjaca?\n");
    800031d0:	00006517          	auipc	a0,0x6
    800031d4:	08850513          	addi	a0,a0,136 # 80009258 <_ZZ13kprintIntegermE6digits+0x18>
    800031d8:	00002097          	auipc	ra,0x2
    800031dc:	220080e7          	jalr	544(ra) # 800053f8 <_Z11printStringPKc>
    getString(input, 30);
    800031e0:	01e00593          	li	a1,30
    800031e4:	fa040493          	addi	s1,s0,-96
    800031e8:	00048513          	mv	a0,s1
    800031ec:	00002097          	auipc	ra,0x2
    800031f0:	294080e7          	jalr	660(ra) # 80005480 <_Z9getStringPci>
    threadNum = stringToInt(input);
    800031f4:	00048513          	mv	a0,s1
    800031f8:	00002097          	auipc	ra,0x2
    800031fc:	360080e7          	jalr	864(ra) # 80005558 <_Z11stringToIntPKc>
    80003200:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80003204:	00006517          	auipc	a0,0x6
    80003208:	07450513          	addi	a0,a0,116 # 80009278 <_ZZ13kprintIntegermE6digits+0x38>
    8000320c:	00002097          	auipc	ra,0x2
    80003210:	1ec080e7          	jalr	492(ra) # 800053f8 <_Z11printStringPKc>
    getString(input, 30);
    80003214:	01e00593          	li	a1,30
    80003218:	00048513          	mv	a0,s1
    8000321c:	00002097          	auipc	ra,0x2
    80003220:	264080e7          	jalr	612(ra) # 80005480 <_Z9getStringPci>
    n = stringToInt(input);
    80003224:	00048513          	mv	a0,s1
    80003228:	00002097          	auipc	ra,0x2
    8000322c:	330080e7          	jalr	816(ra) # 80005558 <_Z11stringToIntPKc>
    80003230:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    80003234:	00006517          	auipc	a0,0x6
    80003238:	06450513          	addi	a0,a0,100 # 80009298 <_ZZ13kprintIntegermE6digits+0x58>
    8000323c:	00002097          	auipc	ra,0x2
    80003240:	1bc080e7          	jalr	444(ra) # 800053f8 <_Z11printStringPKc>
    80003244:	00000613          	li	a2,0
    80003248:	00a00593          	li	a1,10
    8000324c:	00090513          	mv	a0,s2
    80003250:	00002097          	auipc	ra,0x2
    80003254:	358080e7          	jalr	856(ra) # 800055a8 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    80003258:	00006517          	auipc	a0,0x6
    8000325c:	05850513          	addi	a0,a0,88 # 800092b0 <_ZZ13kprintIntegermE6digits+0x70>
    80003260:	00002097          	auipc	ra,0x2
    80003264:	198080e7          	jalr	408(ra) # 800053f8 <_Z11printStringPKc>
    80003268:	00000613          	li	a2,0
    8000326c:	00a00593          	li	a1,10
    80003270:	00048513          	mv	a0,s1
    80003274:	00002097          	auipc	ra,0x2
    80003278:	334080e7          	jalr	820(ra) # 800055a8 <_Z8printIntiii>
    printString(".\n");
    8000327c:	00006517          	auipc	a0,0x6
    80003280:	04c50513          	addi	a0,a0,76 # 800092c8 <_ZZ13kprintIntegermE6digits+0x88>
    80003284:	00002097          	auipc	ra,0x2
    80003288:	174080e7          	jalr	372(ra) # 800053f8 <_Z11printStringPKc>
    if(threadNum > n) {
    8000328c:	0324c463          	blt	s1,s2,800032b4 <_Z22producerConsumer_C_APIv+0x110>
    } else if (threadNum < 1) {
    80003290:	03205c63          	blez	s2,800032c8 <_Z22producerConsumer_C_APIv+0x124>
    Buffer *buffer = new Buffer(n);
    80003294:	03800513          	li	a0,56
    80003298:	fffff097          	auipc	ra,0xfffff
    8000329c:	b64080e7          	jalr	-1180(ra) # 80001dfc <_Znwm>
    800032a0:	00050a13          	mv	s4,a0
    800032a4:	00048593          	mv	a1,s1
    800032a8:	00003097          	auipc	ra,0x3
    800032ac:	080080e7          	jalr	128(ra) # 80006328 <_ZN6BufferC1Ei>
    800032b0:	0300006f          	j	800032e0 <_Z22producerConsumer_C_APIv+0x13c>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    800032b4:	00006517          	auipc	a0,0x6
    800032b8:	01c50513          	addi	a0,a0,28 # 800092d0 <_ZZ13kprintIntegermE6digits+0x90>
    800032bc:	00002097          	auipc	ra,0x2
    800032c0:	13c080e7          	jalr	316(ra) # 800053f8 <_Z11printStringPKc>
        return;
    800032c4:	0140006f          	j	800032d8 <_Z22producerConsumer_C_APIv+0x134>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    800032c8:	00006517          	auipc	a0,0x6
    800032cc:	04850513          	addi	a0,a0,72 # 80009310 <_ZZ13kprintIntegermE6digits+0xd0>
    800032d0:	00002097          	auipc	ra,0x2
    800032d4:	128080e7          	jalr	296(ra) # 800053f8 <_Z11printStringPKc>
        return;
    800032d8:	000b0113          	mv	sp,s6
    800032dc:	1500006f          	j	8000342c <_Z22producerConsumer_C_APIv+0x288>
    sem_open(&waitForAll, 0);
    800032e0:	00000593          	li	a1,0
    800032e4:	00008517          	auipc	a0,0x8
    800032e8:	66c50513          	addi	a0,a0,1644 # 8000b950 <_ZL10waitForAll>
    800032ec:	ffffe097          	auipc	ra,0xffffe
    800032f0:	fc4080e7          	jalr	-60(ra) # 800012b0 <_Z8sem_openPP4_semj>
    thread_t threads[threadNum];
    800032f4:	00391793          	slli	a5,s2,0x3
    800032f8:	00f78793          	addi	a5,a5,15
    800032fc:	ff07f793          	andi	a5,a5,-16
    80003300:	40f10133          	sub	sp,sp,a5
    80003304:	00010a93          	mv	s5,sp
    struct thread_data data[threadNum + 1];
    80003308:	0019071b          	addiw	a4,s2,1
    8000330c:	00171793          	slli	a5,a4,0x1
    80003310:	00e787b3          	add	a5,a5,a4
    80003314:	00379793          	slli	a5,a5,0x3
    80003318:	00f78793          	addi	a5,a5,15
    8000331c:	ff07f793          	andi	a5,a5,-16
    80003320:	40f10133          	sub	sp,sp,a5
    80003324:	00010993          	mv	s3,sp
    data[threadNum].id = threadNum;
    80003328:	00191613          	slli	a2,s2,0x1
    8000332c:	012607b3          	add	a5,a2,s2
    80003330:	00379793          	slli	a5,a5,0x3
    80003334:	00f987b3          	add	a5,s3,a5
    80003338:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    8000333c:	0147b423          	sd	s4,8(a5)
    data[threadNum].wait = waitForAll;
    80003340:	00008717          	auipc	a4,0x8
    80003344:	61073703          	ld	a4,1552(a4) # 8000b950 <_ZL10waitForAll>
    80003348:	00e7b823          	sd	a4,16(a5)
    thread_create(&consumerThread, consumer, data + threadNum);
    8000334c:	00078613          	mv	a2,a5
    80003350:	00000597          	auipc	a1,0x0
    80003354:	d7458593          	addi	a1,a1,-652 # 800030c4 <_ZL8consumerPv>
    80003358:	f9840513          	addi	a0,s0,-104
    8000335c:	ffffe097          	auipc	ra,0xffffe
    80003360:	e98080e7          	jalr	-360(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < threadNum; i++) {
    80003364:	00000493          	li	s1,0
    80003368:	0280006f          	j	80003390 <_Z22producerConsumer_C_APIv+0x1ec>
        thread_create(threads + i,
    8000336c:	00000597          	auipc	a1,0x0
    80003370:	bf058593          	addi	a1,a1,-1040 # 80002f5c <_ZL16producerKeyboardPv>
                      data + i);
    80003374:	00179613          	slli	a2,a5,0x1
    80003378:	00f60633          	add	a2,a2,a5
    8000337c:	00361613          	slli	a2,a2,0x3
        thread_create(threads + i,
    80003380:	00c98633          	add	a2,s3,a2
    80003384:	ffffe097          	auipc	ra,0xffffe
    80003388:	e70080e7          	jalr	-400(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < threadNum; i++) {
    8000338c:	0014849b          	addiw	s1,s1,1
    80003390:	0524d263          	bge	s1,s2,800033d4 <_Z22producerConsumer_C_APIv+0x230>
        data[i].id = i;
    80003394:	00149793          	slli	a5,s1,0x1
    80003398:	009787b3          	add	a5,a5,s1
    8000339c:	00379793          	slli	a5,a5,0x3
    800033a0:	00f987b3          	add	a5,s3,a5
    800033a4:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    800033a8:	0147b423          	sd	s4,8(a5)
        data[i].wait = waitForAll;
    800033ac:	00008717          	auipc	a4,0x8
    800033b0:	5a473703          	ld	a4,1444(a4) # 8000b950 <_ZL10waitForAll>
    800033b4:	00e7b823          	sd	a4,16(a5)
        thread_create(threads + i,
    800033b8:	00048793          	mv	a5,s1
    800033bc:	00349513          	slli	a0,s1,0x3
    800033c0:	00aa8533          	add	a0,s5,a0
    800033c4:	fa9054e3          	blez	s1,8000336c <_Z22producerConsumer_C_APIv+0x1c8>
    800033c8:	00000597          	auipc	a1,0x0
    800033cc:	c6858593          	addi	a1,a1,-920 # 80003030 <_ZL8producerPv>
    800033d0:	fa5ff06f          	j	80003374 <_Z22producerConsumer_C_APIv+0x1d0>
    thread_dispatch();
    800033d4:	ffffe097          	auipc	ra,0xffffe
    800033d8:	ea4080e7          	jalr	-348(ra) # 80001278 <_Z15thread_dispatchv>
    for (int i = 0; i <= threadNum; i++) {
    800033dc:	00000493          	li	s1,0
    800033e0:	00994e63          	blt	s2,s1,800033fc <_Z22producerConsumer_C_APIv+0x258>
        sem_wait(waitForAll);
    800033e4:	00008517          	auipc	a0,0x8
    800033e8:	56c53503          	ld	a0,1388(a0) # 8000b950 <_ZL10waitForAll>
    800033ec:	ffffe097          	auipc	ra,0xffffe
    800033f0:	f40080e7          	jalr	-192(ra) # 8000132c <_Z8sem_waitP4_sem>
    for (int i = 0; i <= threadNum; i++) {
    800033f4:	0014849b          	addiw	s1,s1,1
    800033f8:	fe9ff06f          	j	800033e0 <_Z22producerConsumer_C_APIv+0x23c>
    sem_close(waitForAll);
    800033fc:	00008517          	auipc	a0,0x8
    80003400:	55453503          	ld	a0,1364(a0) # 8000b950 <_ZL10waitForAll>
    80003404:	ffffe097          	auipc	ra,0xffffe
    80003408:	eec080e7          	jalr	-276(ra) # 800012f0 <_Z9sem_closeP4_sem>
    delete buffer;
    8000340c:	000a0e63          	beqz	s4,80003428 <_Z22producerConsumer_C_APIv+0x284>
    80003410:	000a0513          	mv	a0,s4
    80003414:	00003097          	auipc	ra,0x3
    80003418:	154080e7          	jalr	340(ra) # 80006568 <_ZN6BufferD1Ev>
    8000341c:	000a0513          	mv	a0,s4
    80003420:	fffff097          	auipc	ra,0xfffff
    80003424:	a2c080e7          	jalr	-1492(ra) # 80001e4c <_ZdlPv>
    80003428:	000b0113          	mv	sp,s6

}
    8000342c:	f9040113          	addi	sp,s0,-112
    80003430:	06813083          	ld	ra,104(sp)
    80003434:	06013403          	ld	s0,96(sp)
    80003438:	05813483          	ld	s1,88(sp)
    8000343c:	05013903          	ld	s2,80(sp)
    80003440:	04813983          	ld	s3,72(sp)
    80003444:	04013a03          	ld	s4,64(sp)
    80003448:	03813a83          	ld	s5,56(sp)
    8000344c:	03013b03          	ld	s6,48(sp)
    80003450:	07010113          	addi	sp,sp,112
    80003454:	00008067          	ret
    80003458:	00050493          	mv	s1,a0
    Buffer *buffer = new Buffer(n);
    8000345c:	000a0513          	mv	a0,s4
    80003460:	fffff097          	auipc	ra,0xfffff
    80003464:	9ec080e7          	jalr	-1556(ra) # 80001e4c <_ZdlPv>
    80003468:	00048513          	mv	a0,s1
    8000346c:	00009097          	auipc	ra,0x9
    80003470:	5fc080e7          	jalr	1532(ra) # 8000ca68 <_Unwind_Resume>

0000000080003474 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80003474:	fe010113          	addi	sp,sp,-32
    80003478:	00113c23          	sd	ra,24(sp)
    8000347c:	00813823          	sd	s0,16(sp)
    80003480:	00913423          	sd	s1,8(sp)
    80003484:	01213023          	sd	s2,0(sp)
    80003488:	02010413          	addi	s0,sp,32
    8000348c:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80003490:	00100793          	li	a5,1
    80003494:	02a7f863          	bgeu	a5,a0,800034c4 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80003498:	00a00793          	li	a5,10
    8000349c:	02f577b3          	remu	a5,a0,a5
    800034a0:	02078e63          	beqz	a5,800034dc <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    800034a4:	fff48513          	addi	a0,s1,-1
    800034a8:	00000097          	auipc	ra,0x0
    800034ac:	fcc080e7          	jalr	-52(ra) # 80003474 <_ZL9fibonaccim>
    800034b0:	00050913          	mv	s2,a0
    800034b4:	ffe48513          	addi	a0,s1,-2
    800034b8:	00000097          	auipc	ra,0x0
    800034bc:	fbc080e7          	jalr	-68(ra) # 80003474 <_ZL9fibonaccim>
    800034c0:	00a90533          	add	a0,s2,a0
}
    800034c4:	01813083          	ld	ra,24(sp)
    800034c8:	01013403          	ld	s0,16(sp)
    800034cc:	00813483          	ld	s1,8(sp)
    800034d0:	00013903          	ld	s2,0(sp)
    800034d4:	02010113          	addi	sp,sp,32
    800034d8:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    800034dc:	ffffe097          	auipc	ra,0xffffe
    800034e0:	d9c080e7          	jalr	-612(ra) # 80001278 <_Z15thread_dispatchv>
    800034e4:	fc1ff06f          	j	800034a4 <_ZL9fibonaccim+0x30>

00000000800034e8 <_ZN7WorkerA11workerBodyAEPv>:
    void run() override {
        workerBodyD(nullptr);
    }
};

void WorkerA::workerBodyA(void *arg) {
    800034e8:	fe010113          	addi	sp,sp,-32
    800034ec:	00113c23          	sd	ra,24(sp)
    800034f0:	00813823          	sd	s0,16(sp)
    800034f4:	00913423          	sd	s1,8(sp)
    800034f8:	01213023          	sd	s2,0(sp)
    800034fc:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80003500:	00000913          	li	s2,0
    80003504:	0380006f          	j	8000353c <_ZN7WorkerA11workerBodyAEPv+0x54>
        printString("A: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
            thread_dispatch();
    80003508:	ffffe097          	auipc	ra,0xffffe
    8000350c:	d70080e7          	jalr	-656(ra) # 80001278 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003510:	00148493          	addi	s1,s1,1
    80003514:	000027b7          	lui	a5,0x2
    80003518:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    8000351c:	0097ee63          	bltu	a5,s1,80003538 <_ZN7WorkerA11workerBodyAEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003520:	00000713          	li	a4,0
    80003524:	000077b7          	lui	a5,0x7
    80003528:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    8000352c:	fce7eee3          	bltu	a5,a4,80003508 <_ZN7WorkerA11workerBodyAEPv+0x20>
    80003530:	00170713          	addi	a4,a4,1
    80003534:	ff1ff06f          	j	80003524 <_ZN7WorkerA11workerBodyAEPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    80003538:	00190913          	addi	s2,s2,1
    8000353c:	00900793          	li	a5,9
    80003540:	0527e063          	bltu	a5,s2,80003580 <_ZN7WorkerA11workerBodyAEPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80003544:	00006517          	auipc	a0,0x6
    80003548:	adc50513          	addi	a0,a0,-1316 # 80009020 <CONSOLE_STATUS+0x10>
    8000354c:	00002097          	auipc	ra,0x2
    80003550:	eac080e7          	jalr	-340(ra) # 800053f8 <_Z11printStringPKc>
    80003554:	00000613          	li	a2,0
    80003558:	00a00593          	li	a1,10
    8000355c:	0009051b          	sext.w	a0,s2
    80003560:	00002097          	auipc	ra,0x2
    80003564:	048080e7          	jalr	72(ra) # 800055a8 <_Z8printIntiii>
    80003568:	00006517          	auipc	a0,0x6
    8000356c:	fe050513          	addi	a0,a0,-32 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80003570:	00002097          	auipc	ra,0x2
    80003574:	e88080e7          	jalr	-376(ra) # 800053f8 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003578:	00000493          	li	s1,0
    8000357c:	f99ff06f          	j	80003514 <_ZN7WorkerA11workerBodyAEPv+0x2c>
        }
    }
    printString("A finished!\n");
    80003580:	00006517          	auipc	a0,0x6
    80003584:	dc050513          	addi	a0,a0,-576 # 80009340 <_ZZ13kprintIntegermE6digits+0x100>
    80003588:	00002097          	auipc	ra,0x2
    8000358c:	e70080e7          	jalr	-400(ra) # 800053f8 <_Z11printStringPKc>
    finishedA = true;
    80003590:	00100793          	li	a5,1
    80003594:	00008717          	auipc	a4,0x8
    80003598:	3cf70223          	sb	a5,964(a4) # 8000b958 <_ZL9finishedA>
}
    8000359c:	01813083          	ld	ra,24(sp)
    800035a0:	01013403          	ld	s0,16(sp)
    800035a4:	00813483          	ld	s1,8(sp)
    800035a8:	00013903          	ld	s2,0(sp)
    800035ac:	02010113          	addi	sp,sp,32
    800035b0:	00008067          	ret

00000000800035b4 <_ZN7WorkerB11workerBodyBEPv>:

void WorkerB::workerBodyB(void *arg) {
    800035b4:	fe010113          	addi	sp,sp,-32
    800035b8:	00113c23          	sd	ra,24(sp)
    800035bc:	00813823          	sd	s0,16(sp)
    800035c0:	00913423          	sd	s1,8(sp)
    800035c4:	01213023          	sd	s2,0(sp)
    800035c8:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    800035cc:	00000913          	li	s2,0
    800035d0:	0380006f          	j	80003608 <_ZN7WorkerB11workerBodyBEPv+0x54>
        printString("B: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
            thread_dispatch();
    800035d4:	ffffe097          	auipc	ra,0xffffe
    800035d8:	ca4080e7          	jalr	-860(ra) # 80001278 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800035dc:	00148493          	addi	s1,s1,1
    800035e0:	000027b7          	lui	a5,0x2
    800035e4:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800035e8:	0097ee63          	bltu	a5,s1,80003604 <_ZN7WorkerB11workerBodyBEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800035ec:	00000713          	li	a4,0
    800035f0:	000077b7          	lui	a5,0x7
    800035f4:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800035f8:	fce7eee3          	bltu	a5,a4,800035d4 <_ZN7WorkerB11workerBodyBEPv+0x20>
    800035fc:	00170713          	addi	a4,a4,1
    80003600:	ff1ff06f          	j	800035f0 <_ZN7WorkerB11workerBodyBEPv+0x3c>
    for (uint64 i = 0; i < 16; i++) {
    80003604:	00190913          	addi	s2,s2,1
    80003608:	00f00793          	li	a5,15
    8000360c:	0527e063          	bltu	a5,s2,8000364c <_ZN7WorkerB11workerBodyBEPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80003610:	00006517          	auipc	a0,0x6
    80003614:	a1850513          	addi	a0,a0,-1512 # 80009028 <CONSOLE_STATUS+0x18>
    80003618:	00002097          	auipc	ra,0x2
    8000361c:	de0080e7          	jalr	-544(ra) # 800053f8 <_Z11printStringPKc>
    80003620:	00000613          	li	a2,0
    80003624:	00a00593          	li	a1,10
    80003628:	0009051b          	sext.w	a0,s2
    8000362c:	00002097          	auipc	ra,0x2
    80003630:	f7c080e7          	jalr	-132(ra) # 800055a8 <_Z8printIntiii>
    80003634:	00006517          	auipc	a0,0x6
    80003638:	f1450513          	addi	a0,a0,-236 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    8000363c:	00002097          	auipc	ra,0x2
    80003640:	dbc080e7          	jalr	-580(ra) # 800053f8 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003644:	00000493          	li	s1,0
    80003648:	f99ff06f          	j	800035e0 <_ZN7WorkerB11workerBodyBEPv+0x2c>
        }
    }
    printString("B finished!\n");
    8000364c:	00006517          	auipc	a0,0x6
    80003650:	d0450513          	addi	a0,a0,-764 # 80009350 <_ZZ13kprintIntegermE6digits+0x110>
    80003654:	00002097          	auipc	ra,0x2
    80003658:	da4080e7          	jalr	-604(ra) # 800053f8 <_Z11printStringPKc>
    finishedB = true;
    8000365c:	00100793          	li	a5,1
    80003660:	00008717          	auipc	a4,0x8
    80003664:	2ef70ca3          	sb	a5,761(a4) # 8000b959 <_ZL9finishedB>
    thread_dispatch();
    80003668:	ffffe097          	auipc	ra,0xffffe
    8000366c:	c10080e7          	jalr	-1008(ra) # 80001278 <_Z15thread_dispatchv>
}
    80003670:	01813083          	ld	ra,24(sp)
    80003674:	01013403          	ld	s0,16(sp)
    80003678:	00813483          	ld	s1,8(sp)
    8000367c:	00013903          	ld	s2,0(sp)
    80003680:	02010113          	addi	sp,sp,32
    80003684:	00008067          	ret

0000000080003688 <_ZN7WorkerC11workerBodyCEPv>:

void WorkerC::workerBodyC(void *arg) {
    80003688:	fe010113          	addi	sp,sp,-32
    8000368c:	00113c23          	sd	ra,24(sp)
    80003690:	00813823          	sd	s0,16(sp)
    80003694:	00913423          	sd	s1,8(sp)
    80003698:	01213023          	sd	s2,0(sp)
    8000369c:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    800036a0:	00000493          	li	s1,0
    800036a4:	0400006f          	j	800036e4 <_ZN7WorkerC11workerBodyCEPv+0x5c>
    for (; i < 3; i++) {
        printString("C: i="); printInt(i); printString("\n");
    800036a8:	00006517          	auipc	a0,0x6
    800036ac:	98850513          	addi	a0,a0,-1656 # 80009030 <CONSOLE_STATUS+0x20>
    800036b0:	00002097          	auipc	ra,0x2
    800036b4:	d48080e7          	jalr	-696(ra) # 800053f8 <_Z11printStringPKc>
    800036b8:	00000613          	li	a2,0
    800036bc:	00a00593          	li	a1,10
    800036c0:	00048513          	mv	a0,s1
    800036c4:	00002097          	auipc	ra,0x2
    800036c8:	ee4080e7          	jalr	-284(ra) # 800055a8 <_Z8printIntiii>
    800036cc:	00006517          	auipc	a0,0x6
    800036d0:	e7c50513          	addi	a0,a0,-388 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800036d4:	00002097          	auipc	ra,0x2
    800036d8:	d24080e7          	jalr	-732(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 3; i++) {
    800036dc:	0014849b          	addiw	s1,s1,1
    800036e0:	0ff4f493          	andi	s1,s1,255
    800036e4:	00200793          	li	a5,2
    800036e8:	fc97f0e3          	bgeu	a5,s1,800036a8 <_ZN7WorkerC11workerBodyCEPv+0x20>
    }

    printString("C: dispatch\n");
    800036ec:	00006517          	auipc	a0,0x6
    800036f0:	c7450513          	addi	a0,a0,-908 # 80009360 <_ZZ13kprintIntegermE6digits+0x120>
    800036f4:	00002097          	auipc	ra,0x2
    800036f8:	d04080e7          	jalr	-764(ra) # 800053f8 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    800036fc:	00700313          	li	t1,7
    thread_dispatch();
    80003700:	ffffe097          	auipc	ra,0xffffe
    80003704:	b78080e7          	jalr	-1160(ra) # 80001278 <_Z15thread_dispatchv>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80003708:	00030913          	mv	s2,t1

    printString("C: t1="); printInt(t1); printString("\n");
    8000370c:	00006517          	auipc	a0,0x6
    80003710:	93c50513          	addi	a0,a0,-1732 # 80009048 <CONSOLE_STATUS+0x38>
    80003714:	00002097          	auipc	ra,0x2
    80003718:	ce4080e7          	jalr	-796(ra) # 800053f8 <_Z11printStringPKc>
    8000371c:	00000613          	li	a2,0
    80003720:	00a00593          	li	a1,10
    80003724:	0009051b          	sext.w	a0,s2
    80003728:	00002097          	auipc	ra,0x2
    8000372c:	e80080e7          	jalr	-384(ra) # 800055a8 <_Z8printIntiii>
    80003730:	00006517          	auipc	a0,0x6
    80003734:	e1850513          	addi	a0,a0,-488 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80003738:	00002097          	auipc	ra,0x2
    8000373c:	cc0080e7          	jalr	-832(ra) # 800053f8 <_Z11printStringPKc>

    uint64 result = fibonacci(12);
    80003740:	00c00513          	li	a0,12
    80003744:	00000097          	auipc	ra,0x0
    80003748:	d30080e7          	jalr	-720(ra) # 80003474 <_ZL9fibonaccim>
    8000374c:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003750:	00006517          	auipc	a0,0x6
    80003754:	90050513          	addi	a0,a0,-1792 # 80009050 <CONSOLE_STATUS+0x40>
    80003758:	00002097          	auipc	ra,0x2
    8000375c:	ca0080e7          	jalr	-864(ra) # 800053f8 <_Z11printStringPKc>
    80003760:	00000613          	li	a2,0
    80003764:	00a00593          	li	a1,10
    80003768:	0009051b          	sext.w	a0,s2
    8000376c:	00002097          	auipc	ra,0x2
    80003770:	e3c080e7          	jalr	-452(ra) # 800055a8 <_Z8printIntiii>
    80003774:	00006517          	auipc	a0,0x6
    80003778:	dd450513          	addi	a0,a0,-556 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    8000377c:	00002097          	auipc	ra,0x2
    80003780:	c7c080e7          	jalr	-900(ra) # 800053f8 <_Z11printStringPKc>
    80003784:	0400006f          	j	800037c4 <_ZN7WorkerC11workerBodyCEPv+0x13c>

    for (; i < 6; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003788:	00006517          	auipc	a0,0x6
    8000378c:	8a850513          	addi	a0,a0,-1880 # 80009030 <CONSOLE_STATUS+0x20>
    80003790:	00002097          	auipc	ra,0x2
    80003794:	c68080e7          	jalr	-920(ra) # 800053f8 <_Z11printStringPKc>
    80003798:	00000613          	li	a2,0
    8000379c:	00a00593          	li	a1,10
    800037a0:	00048513          	mv	a0,s1
    800037a4:	00002097          	auipc	ra,0x2
    800037a8:	e04080e7          	jalr	-508(ra) # 800055a8 <_Z8printIntiii>
    800037ac:	00006517          	auipc	a0,0x6
    800037b0:	d9c50513          	addi	a0,a0,-612 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800037b4:	00002097          	auipc	ra,0x2
    800037b8:	c44080e7          	jalr	-956(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 6; i++) {
    800037bc:	0014849b          	addiw	s1,s1,1
    800037c0:	0ff4f493          	andi	s1,s1,255
    800037c4:	00500793          	li	a5,5
    800037c8:	fc97f0e3          	bgeu	a5,s1,80003788 <_ZN7WorkerC11workerBodyCEPv+0x100>
    }

    printString("A finished!\n");
    800037cc:	00006517          	auipc	a0,0x6
    800037d0:	b7450513          	addi	a0,a0,-1164 # 80009340 <_ZZ13kprintIntegermE6digits+0x100>
    800037d4:	00002097          	auipc	ra,0x2
    800037d8:	c24080e7          	jalr	-988(ra) # 800053f8 <_Z11printStringPKc>
    finishedC = true;
    800037dc:	00100793          	li	a5,1
    800037e0:	00008717          	auipc	a4,0x8
    800037e4:	16f70d23          	sb	a5,378(a4) # 8000b95a <_ZL9finishedC>
    thread_dispatch();
    800037e8:	ffffe097          	auipc	ra,0xffffe
    800037ec:	a90080e7          	jalr	-1392(ra) # 80001278 <_Z15thread_dispatchv>
}
    800037f0:	01813083          	ld	ra,24(sp)
    800037f4:	01013403          	ld	s0,16(sp)
    800037f8:	00813483          	ld	s1,8(sp)
    800037fc:	00013903          	ld	s2,0(sp)
    80003800:	02010113          	addi	sp,sp,32
    80003804:	00008067          	ret

0000000080003808 <_ZN7WorkerD11workerBodyDEPv>:

void WorkerD::workerBodyD(void* arg) {
    80003808:	fe010113          	addi	sp,sp,-32
    8000380c:	00113c23          	sd	ra,24(sp)
    80003810:	00813823          	sd	s0,16(sp)
    80003814:	00913423          	sd	s1,8(sp)
    80003818:	01213023          	sd	s2,0(sp)
    8000381c:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80003820:	00a00493          	li	s1,10
    80003824:	0400006f          	j	80003864 <_ZN7WorkerD11workerBodyDEPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003828:	00006517          	auipc	a0,0x6
    8000382c:	83850513          	addi	a0,a0,-1992 # 80009060 <CONSOLE_STATUS+0x50>
    80003830:	00002097          	auipc	ra,0x2
    80003834:	bc8080e7          	jalr	-1080(ra) # 800053f8 <_Z11printStringPKc>
    80003838:	00000613          	li	a2,0
    8000383c:	00a00593          	li	a1,10
    80003840:	00048513          	mv	a0,s1
    80003844:	00002097          	auipc	ra,0x2
    80003848:	d64080e7          	jalr	-668(ra) # 800055a8 <_Z8printIntiii>
    8000384c:	00006517          	auipc	a0,0x6
    80003850:	cfc50513          	addi	a0,a0,-772 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80003854:	00002097          	auipc	ra,0x2
    80003858:	ba4080e7          	jalr	-1116(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 13; i++) {
    8000385c:	0014849b          	addiw	s1,s1,1
    80003860:	0ff4f493          	andi	s1,s1,255
    80003864:	00c00793          	li	a5,12
    80003868:	fc97f0e3          	bgeu	a5,s1,80003828 <_ZN7WorkerD11workerBodyDEPv+0x20>
    }

    printString("D: dispatch\n");
    8000386c:	00006517          	auipc	a0,0x6
    80003870:	b0450513          	addi	a0,a0,-1276 # 80009370 <_ZZ13kprintIntegermE6digits+0x130>
    80003874:	00002097          	auipc	ra,0x2
    80003878:	b84080e7          	jalr	-1148(ra) # 800053f8 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    8000387c:	00500313          	li	t1,5
    thread_dispatch();
    80003880:	ffffe097          	auipc	ra,0xffffe
    80003884:	9f8080e7          	jalr	-1544(ra) # 80001278 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80003888:	01000513          	li	a0,16
    8000388c:	00000097          	auipc	ra,0x0
    80003890:	be8080e7          	jalr	-1048(ra) # 80003474 <_ZL9fibonaccim>
    80003894:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80003898:	00005517          	auipc	a0,0x5
    8000389c:	7e050513          	addi	a0,a0,2016 # 80009078 <CONSOLE_STATUS+0x68>
    800038a0:	00002097          	auipc	ra,0x2
    800038a4:	b58080e7          	jalr	-1192(ra) # 800053f8 <_Z11printStringPKc>
    800038a8:	00000613          	li	a2,0
    800038ac:	00a00593          	li	a1,10
    800038b0:	0009051b          	sext.w	a0,s2
    800038b4:	00002097          	auipc	ra,0x2
    800038b8:	cf4080e7          	jalr	-780(ra) # 800055a8 <_Z8printIntiii>
    800038bc:	00006517          	auipc	a0,0x6
    800038c0:	c8c50513          	addi	a0,a0,-884 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800038c4:	00002097          	auipc	ra,0x2
    800038c8:	b34080e7          	jalr	-1228(ra) # 800053f8 <_Z11printStringPKc>
    800038cc:	0400006f          	j	8000390c <_ZN7WorkerD11workerBodyDEPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    800038d0:	00005517          	auipc	a0,0x5
    800038d4:	79050513          	addi	a0,a0,1936 # 80009060 <CONSOLE_STATUS+0x50>
    800038d8:	00002097          	auipc	ra,0x2
    800038dc:	b20080e7          	jalr	-1248(ra) # 800053f8 <_Z11printStringPKc>
    800038e0:	00000613          	li	a2,0
    800038e4:	00a00593          	li	a1,10
    800038e8:	00048513          	mv	a0,s1
    800038ec:	00002097          	auipc	ra,0x2
    800038f0:	cbc080e7          	jalr	-836(ra) # 800055a8 <_Z8printIntiii>
    800038f4:	00006517          	auipc	a0,0x6
    800038f8:	c5450513          	addi	a0,a0,-940 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800038fc:	00002097          	auipc	ra,0x2
    80003900:	afc080e7          	jalr	-1284(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80003904:	0014849b          	addiw	s1,s1,1
    80003908:	0ff4f493          	andi	s1,s1,255
    8000390c:	00f00793          	li	a5,15
    80003910:	fc97f0e3          	bgeu	a5,s1,800038d0 <_ZN7WorkerD11workerBodyDEPv+0xc8>
    }

    printString("D finished!\n");
    80003914:	00006517          	auipc	a0,0x6
    80003918:	a6c50513          	addi	a0,a0,-1428 # 80009380 <_ZZ13kprintIntegermE6digits+0x140>
    8000391c:	00002097          	auipc	ra,0x2
    80003920:	adc080e7          	jalr	-1316(ra) # 800053f8 <_Z11printStringPKc>
    finishedD = true;
    80003924:	00100793          	li	a5,1
    80003928:	00008717          	auipc	a4,0x8
    8000392c:	02f709a3          	sb	a5,51(a4) # 8000b95b <_ZL9finishedD>
    thread_dispatch();
    80003930:	ffffe097          	auipc	ra,0xffffe
    80003934:	948080e7          	jalr	-1720(ra) # 80001278 <_Z15thread_dispatchv>
}
    80003938:	01813083          	ld	ra,24(sp)
    8000393c:	01013403          	ld	s0,16(sp)
    80003940:	00813483          	ld	s1,8(sp)
    80003944:	00013903          	ld	s2,0(sp)
    80003948:	02010113          	addi	sp,sp,32
    8000394c:	00008067          	ret

0000000080003950 <_Z20Threads_CPP_API_testv>:


void Threads_CPP_API_test() {
    80003950:	fc010113          	addi	sp,sp,-64
    80003954:	02113c23          	sd	ra,56(sp)
    80003958:	02813823          	sd	s0,48(sp)
    8000395c:	02913423          	sd	s1,40(sp)
    80003960:	03213023          	sd	s2,32(sp)
    80003964:	04010413          	addi	s0,sp,64
    Thread* threads[4];

    threads[0] = new WorkerA();
    80003968:	02000513          	li	a0,32
    8000396c:	ffffe097          	auipc	ra,0xffffe
    80003970:	490080e7          	jalr	1168(ra) # 80001dfc <_Znwm>
    80003974:	00050493          	mv	s1,a0
    WorkerA():Thread() {}
    80003978:	ffffe097          	auipc	ra,0xffffe
    8000397c:	694080e7          	jalr	1684(ra) # 8000200c <_ZN6ThreadC1Ev>
    80003980:	00008797          	auipc	a5,0x8
    80003984:	d5078793          	addi	a5,a5,-688 # 8000b6d0 <_ZTV7WorkerA+0x10>
    80003988:	00f4b023          	sd	a5,0(s1)
    threads[0] = new WorkerA();
    8000398c:	fc943023          	sd	s1,-64(s0)
    printString("ThreadA created\n");
    80003990:	00006517          	auipc	a0,0x6
    80003994:	a0050513          	addi	a0,a0,-1536 # 80009390 <_ZZ13kprintIntegermE6digits+0x150>
    80003998:	00002097          	auipc	ra,0x2
    8000399c:	a60080e7          	jalr	-1440(ra) # 800053f8 <_Z11printStringPKc>

    threads[1] = new WorkerB();
    800039a0:	02000513          	li	a0,32
    800039a4:	ffffe097          	auipc	ra,0xffffe
    800039a8:	458080e7          	jalr	1112(ra) # 80001dfc <_Znwm>
    800039ac:	00050493          	mv	s1,a0
    WorkerB():Thread() {}
    800039b0:	ffffe097          	auipc	ra,0xffffe
    800039b4:	65c080e7          	jalr	1628(ra) # 8000200c <_ZN6ThreadC1Ev>
    800039b8:	00008797          	auipc	a5,0x8
    800039bc:	d4078793          	addi	a5,a5,-704 # 8000b6f8 <_ZTV7WorkerB+0x10>
    800039c0:	00f4b023          	sd	a5,0(s1)
    threads[1] = new WorkerB();
    800039c4:	fc943423          	sd	s1,-56(s0)
    printString("ThreadB created\n");
    800039c8:	00006517          	auipc	a0,0x6
    800039cc:	9e050513          	addi	a0,a0,-1568 # 800093a8 <_ZZ13kprintIntegermE6digits+0x168>
    800039d0:	00002097          	auipc	ra,0x2
    800039d4:	a28080e7          	jalr	-1496(ra) # 800053f8 <_Z11printStringPKc>

    threads[2] = new WorkerC();
    800039d8:	02000513          	li	a0,32
    800039dc:	ffffe097          	auipc	ra,0xffffe
    800039e0:	420080e7          	jalr	1056(ra) # 80001dfc <_Znwm>
    800039e4:	00050493          	mv	s1,a0
    WorkerC():Thread() {}
    800039e8:	ffffe097          	auipc	ra,0xffffe
    800039ec:	624080e7          	jalr	1572(ra) # 8000200c <_ZN6ThreadC1Ev>
    800039f0:	00008797          	auipc	a5,0x8
    800039f4:	d3078793          	addi	a5,a5,-720 # 8000b720 <_ZTV7WorkerC+0x10>
    800039f8:	00f4b023          	sd	a5,0(s1)
    threads[2] = new WorkerC();
    800039fc:	fc943823          	sd	s1,-48(s0)
    printString("ThreadC created\n");
    80003a00:	00006517          	auipc	a0,0x6
    80003a04:	9c050513          	addi	a0,a0,-1600 # 800093c0 <_ZZ13kprintIntegermE6digits+0x180>
    80003a08:	00002097          	auipc	ra,0x2
    80003a0c:	9f0080e7          	jalr	-1552(ra) # 800053f8 <_Z11printStringPKc>

    threads[3] = new WorkerD();
    80003a10:	02000513          	li	a0,32
    80003a14:	ffffe097          	auipc	ra,0xffffe
    80003a18:	3e8080e7          	jalr	1000(ra) # 80001dfc <_Znwm>
    80003a1c:	00050493          	mv	s1,a0
    WorkerD():Thread() {}
    80003a20:	ffffe097          	auipc	ra,0xffffe
    80003a24:	5ec080e7          	jalr	1516(ra) # 8000200c <_ZN6ThreadC1Ev>
    80003a28:	00008797          	auipc	a5,0x8
    80003a2c:	d2078793          	addi	a5,a5,-736 # 8000b748 <_ZTV7WorkerD+0x10>
    80003a30:	00f4b023          	sd	a5,0(s1)
    threads[3] = new WorkerD();
    80003a34:	fc943c23          	sd	s1,-40(s0)
    printString("ThreadD created\n");
    80003a38:	00006517          	auipc	a0,0x6
    80003a3c:	9a050513          	addi	a0,a0,-1632 # 800093d8 <_ZZ13kprintIntegermE6digits+0x198>
    80003a40:	00002097          	auipc	ra,0x2
    80003a44:	9b8080e7          	jalr	-1608(ra) # 800053f8 <_Z11printStringPKc>

    for(int i=0; i<4; i++) {
    80003a48:	00000493          	li	s1,0
    80003a4c:	00300793          	li	a5,3
    80003a50:	0297c663          	blt	a5,s1,80003a7c <_Z20Threads_CPP_API_testv+0x12c>
        threads[i]->start();
    80003a54:	00349793          	slli	a5,s1,0x3
    80003a58:	fe040713          	addi	a4,s0,-32
    80003a5c:	00f707b3          	add	a5,a4,a5
    80003a60:	fe07b503          	ld	a0,-32(a5)
    80003a64:	ffffe097          	auipc	ra,0xffffe
    80003a68:	5e0080e7          	jalr	1504(ra) # 80002044 <_ZN6Thread5startEv>
    for(int i=0; i<4; i++) {
    80003a6c:	0014849b          	addiw	s1,s1,1
    80003a70:	fddff06f          	j	80003a4c <_Z20Threads_CPP_API_testv+0xfc>
    }

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        Thread::dispatch();
    80003a74:	ffffe097          	auipc	ra,0xffffe
    80003a78:	698080e7          	jalr	1688(ra) # 8000210c <_ZN6Thread8dispatchEv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80003a7c:	00008797          	auipc	a5,0x8
    80003a80:	edc7c783          	lbu	a5,-292(a5) # 8000b958 <_ZL9finishedA>
    80003a84:	fe0788e3          	beqz	a5,80003a74 <_Z20Threads_CPP_API_testv+0x124>
    80003a88:	00008797          	auipc	a5,0x8
    80003a8c:	ed17c783          	lbu	a5,-303(a5) # 8000b959 <_ZL9finishedB>
    80003a90:	fe0782e3          	beqz	a5,80003a74 <_Z20Threads_CPP_API_testv+0x124>
    80003a94:	00008797          	auipc	a5,0x8
    80003a98:	ec67c783          	lbu	a5,-314(a5) # 8000b95a <_ZL9finishedC>
    80003a9c:	fc078ce3          	beqz	a5,80003a74 <_Z20Threads_CPP_API_testv+0x124>
    80003aa0:	00008797          	auipc	a5,0x8
    80003aa4:	ebb7c783          	lbu	a5,-325(a5) # 8000b95b <_ZL9finishedD>
    80003aa8:	fc0786e3          	beqz	a5,80003a74 <_Z20Threads_CPP_API_testv+0x124>
    80003aac:	fc040493          	addi	s1,s0,-64
    80003ab0:	0080006f          	j	80003ab8 <_Z20Threads_CPP_API_testv+0x168>
    }

    for (auto thread: threads) { delete thread; }
    80003ab4:	00848493          	addi	s1,s1,8
    80003ab8:	fe040793          	addi	a5,s0,-32
    80003abc:	08f48663          	beq	s1,a5,80003b48 <_Z20Threads_CPP_API_testv+0x1f8>
    80003ac0:	0004b503          	ld	a0,0(s1)
    80003ac4:	fe0508e3          	beqz	a0,80003ab4 <_Z20Threads_CPP_API_testv+0x164>
    80003ac8:	00053783          	ld	a5,0(a0)
    80003acc:	0087b783          	ld	a5,8(a5)
    80003ad0:	000780e7          	jalr	a5
    80003ad4:	fe1ff06f          	j	80003ab4 <_Z20Threads_CPP_API_testv+0x164>
    80003ad8:	00050913          	mv	s2,a0
    threads[0] = new WorkerA();
    80003adc:	00048513          	mv	a0,s1
    80003ae0:	ffffe097          	auipc	ra,0xffffe
    80003ae4:	36c080e7          	jalr	876(ra) # 80001e4c <_ZdlPv>
    80003ae8:	00090513          	mv	a0,s2
    80003aec:	00009097          	auipc	ra,0x9
    80003af0:	f7c080e7          	jalr	-132(ra) # 8000ca68 <_Unwind_Resume>
    80003af4:	00050913          	mv	s2,a0
    threads[1] = new WorkerB();
    80003af8:	00048513          	mv	a0,s1
    80003afc:	ffffe097          	auipc	ra,0xffffe
    80003b00:	350080e7          	jalr	848(ra) # 80001e4c <_ZdlPv>
    80003b04:	00090513          	mv	a0,s2
    80003b08:	00009097          	auipc	ra,0x9
    80003b0c:	f60080e7          	jalr	-160(ra) # 8000ca68 <_Unwind_Resume>
    80003b10:	00050913          	mv	s2,a0
    threads[2] = new WorkerC();
    80003b14:	00048513          	mv	a0,s1
    80003b18:	ffffe097          	auipc	ra,0xffffe
    80003b1c:	334080e7          	jalr	820(ra) # 80001e4c <_ZdlPv>
    80003b20:	00090513          	mv	a0,s2
    80003b24:	00009097          	auipc	ra,0x9
    80003b28:	f44080e7          	jalr	-188(ra) # 8000ca68 <_Unwind_Resume>
    80003b2c:	00050913          	mv	s2,a0
    threads[3] = new WorkerD();
    80003b30:	00048513          	mv	a0,s1
    80003b34:	ffffe097          	auipc	ra,0xffffe
    80003b38:	318080e7          	jalr	792(ra) # 80001e4c <_ZdlPv>
    80003b3c:	00090513          	mv	a0,s2
    80003b40:	00009097          	auipc	ra,0x9
    80003b44:	f28080e7          	jalr	-216(ra) # 8000ca68 <_Unwind_Resume>
}
    80003b48:	03813083          	ld	ra,56(sp)
    80003b4c:	03013403          	ld	s0,48(sp)
    80003b50:	02813483          	ld	s1,40(sp)
    80003b54:	02013903          	ld	s2,32(sp)
    80003b58:	04010113          	addi	sp,sp,64
    80003b5c:	00008067          	ret

0000000080003b60 <_ZN7WorkerAD1Ev>:
class WorkerA: public Thread {
    80003b60:	ff010113          	addi	sp,sp,-16
    80003b64:	00113423          	sd	ra,8(sp)
    80003b68:	00813023          	sd	s0,0(sp)
    80003b6c:	01010413          	addi	s0,sp,16
    80003b70:	00008797          	auipc	a5,0x8
    80003b74:	b6078793          	addi	a5,a5,-1184 # 8000b6d0 <_ZTV7WorkerA+0x10>
    80003b78:	00f53023          	sd	a5,0(a0)
    80003b7c:	ffffe097          	auipc	ra,0xffffe
    80003b80:	1bc080e7          	jalr	444(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80003b84:	00813083          	ld	ra,8(sp)
    80003b88:	00013403          	ld	s0,0(sp)
    80003b8c:	01010113          	addi	sp,sp,16
    80003b90:	00008067          	ret

0000000080003b94 <_ZN7WorkerAD0Ev>:
    80003b94:	fe010113          	addi	sp,sp,-32
    80003b98:	00113c23          	sd	ra,24(sp)
    80003b9c:	00813823          	sd	s0,16(sp)
    80003ba0:	00913423          	sd	s1,8(sp)
    80003ba4:	02010413          	addi	s0,sp,32
    80003ba8:	00050493          	mv	s1,a0
    80003bac:	00008797          	auipc	a5,0x8
    80003bb0:	b2478793          	addi	a5,a5,-1244 # 8000b6d0 <_ZTV7WorkerA+0x10>
    80003bb4:	00f53023          	sd	a5,0(a0)
    80003bb8:	ffffe097          	auipc	ra,0xffffe
    80003bbc:	180080e7          	jalr	384(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80003bc0:	00048513          	mv	a0,s1
    80003bc4:	ffffe097          	auipc	ra,0xffffe
    80003bc8:	288080e7          	jalr	648(ra) # 80001e4c <_ZdlPv>
    80003bcc:	01813083          	ld	ra,24(sp)
    80003bd0:	01013403          	ld	s0,16(sp)
    80003bd4:	00813483          	ld	s1,8(sp)
    80003bd8:	02010113          	addi	sp,sp,32
    80003bdc:	00008067          	ret

0000000080003be0 <_ZN7WorkerBD1Ev>:
class WorkerB: public Thread {
    80003be0:	ff010113          	addi	sp,sp,-16
    80003be4:	00113423          	sd	ra,8(sp)
    80003be8:	00813023          	sd	s0,0(sp)
    80003bec:	01010413          	addi	s0,sp,16
    80003bf0:	00008797          	auipc	a5,0x8
    80003bf4:	b0878793          	addi	a5,a5,-1272 # 8000b6f8 <_ZTV7WorkerB+0x10>
    80003bf8:	00f53023          	sd	a5,0(a0)
    80003bfc:	ffffe097          	auipc	ra,0xffffe
    80003c00:	13c080e7          	jalr	316(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80003c04:	00813083          	ld	ra,8(sp)
    80003c08:	00013403          	ld	s0,0(sp)
    80003c0c:	01010113          	addi	sp,sp,16
    80003c10:	00008067          	ret

0000000080003c14 <_ZN7WorkerBD0Ev>:
    80003c14:	fe010113          	addi	sp,sp,-32
    80003c18:	00113c23          	sd	ra,24(sp)
    80003c1c:	00813823          	sd	s0,16(sp)
    80003c20:	00913423          	sd	s1,8(sp)
    80003c24:	02010413          	addi	s0,sp,32
    80003c28:	00050493          	mv	s1,a0
    80003c2c:	00008797          	auipc	a5,0x8
    80003c30:	acc78793          	addi	a5,a5,-1332 # 8000b6f8 <_ZTV7WorkerB+0x10>
    80003c34:	00f53023          	sd	a5,0(a0)
    80003c38:	ffffe097          	auipc	ra,0xffffe
    80003c3c:	100080e7          	jalr	256(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80003c40:	00048513          	mv	a0,s1
    80003c44:	ffffe097          	auipc	ra,0xffffe
    80003c48:	208080e7          	jalr	520(ra) # 80001e4c <_ZdlPv>
    80003c4c:	01813083          	ld	ra,24(sp)
    80003c50:	01013403          	ld	s0,16(sp)
    80003c54:	00813483          	ld	s1,8(sp)
    80003c58:	02010113          	addi	sp,sp,32
    80003c5c:	00008067          	ret

0000000080003c60 <_ZN7WorkerCD1Ev>:
class WorkerC: public Thread {
    80003c60:	ff010113          	addi	sp,sp,-16
    80003c64:	00113423          	sd	ra,8(sp)
    80003c68:	00813023          	sd	s0,0(sp)
    80003c6c:	01010413          	addi	s0,sp,16
    80003c70:	00008797          	auipc	a5,0x8
    80003c74:	ab078793          	addi	a5,a5,-1360 # 8000b720 <_ZTV7WorkerC+0x10>
    80003c78:	00f53023          	sd	a5,0(a0)
    80003c7c:	ffffe097          	auipc	ra,0xffffe
    80003c80:	0bc080e7          	jalr	188(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80003c84:	00813083          	ld	ra,8(sp)
    80003c88:	00013403          	ld	s0,0(sp)
    80003c8c:	01010113          	addi	sp,sp,16
    80003c90:	00008067          	ret

0000000080003c94 <_ZN7WorkerCD0Ev>:
    80003c94:	fe010113          	addi	sp,sp,-32
    80003c98:	00113c23          	sd	ra,24(sp)
    80003c9c:	00813823          	sd	s0,16(sp)
    80003ca0:	00913423          	sd	s1,8(sp)
    80003ca4:	02010413          	addi	s0,sp,32
    80003ca8:	00050493          	mv	s1,a0
    80003cac:	00008797          	auipc	a5,0x8
    80003cb0:	a7478793          	addi	a5,a5,-1420 # 8000b720 <_ZTV7WorkerC+0x10>
    80003cb4:	00f53023          	sd	a5,0(a0)
    80003cb8:	ffffe097          	auipc	ra,0xffffe
    80003cbc:	080080e7          	jalr	128(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80003cc0:	00048513          	mv	a0,s1
    80003cc4:	ffffe097          	auipc	ra,0xffffe
    80003cc8:	188080e7          	jalr	392(ra) # 80001e4c <_ZdlPv>
    80003ccc:	01813083          	ld	ra,24(sp)
    80003cd0:	01013403          	ld	s0,16(sp)
    80003cd4:	00813483          	ld	s1,8(sp)
    80003cd8:	02010113          	addi	sp,sp,32
    80003cdc:	00008067          	ret

0000000080003ce0 <_ZN7WorkerDD1Ev>:
class WorkerD: public Thread {
    80003ce0:	ff010113          	addi	sp,sp,-16
    80003ce4:	00113423          	sd	ra,8(sp)
    80003ce8:	00813023          	sd	s0,0(sp)
    80003cec:	01010413          	addi	s0,sp,16
    80003cf0:	00008797          	auipc	a5,0x8
    80003cf4:	a5878793          	addi	a5,a5,-1448 # 8000b748 <_ZTV7WorkerD+0x10>
    80003cf8:	00f53023          	sd	a5,0(a0)
    80003cfc:	ffffe097          	auipc	ra,0xffffe
    80003d00:	03c080e7          	jalr	60(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80003d04:	00813083          	ld	ra,8(sp)
    80003d08:	00013403          	ld	s0,0(sp)
    80003d0c:	01010113          	addi	sp,sp,16
    80003d10:	00008067          	ret

0000000080003d14 <_ZN7WorkerDD0Ev>:
    80003d14:	fe010113          	addi	sp,sp,-32
    80003d18:	00113c23          	sd	ra,24(sp)
    80003d1c:	00813823          	sd	s0,16(sp)
    80003d20:	00913423          	sd	s1,8(sp)
    80003d24:	02010413          	addi	s0,sp,32
    80003d28:	00050493          	mv	s1,a0
    80003d2c:	00008797          	auipc	a5,0x8
    80003d30:	a1c78793          	addi	a5,a5,-1508 # 8000b748 <_ZTV7WorkerD+0x10>
    80003d34:	00f53023          	sd	a5,0(a0)
    80003d38:	ffffe097          	auipc	ra,0xffffe
    80003d3c:	000080e7          	jalr	ra # 80001d38 <_ZN6ThreadD1Ev>
    80003d40:	00048513          	mv	a0,s1
    80003d44:	ffffe097          	auipc	ra,0xffffe
    80003d48:	108080e7          	jalr	264(ra) # 80001e4c <_ZdlPv>
    80003d4c:	01813083          	ld	ra,24(sp)
    80003d50:	01013403          	ld	s0,16(sp)
    80003d54:	00813483          	ld	s1,8(sp)
    80003d58:	02010113          	addi	sp,sp,32
    80003d5c:	00008067          	ret

0000000080003d60 <_ZN7WorkerA3runEv>:
    void run() override {
    80003d60:	ff010113          	addi	sp,sp,-16
    80003d64:	00113423          	sd	ra,8(sp)
    80003d68:	00813023          	sd	s0,0(sp)
    80003d6c:	01010413          	addi	s0,sp,16
        workerBodyA(nullptr);
    80003d70:	00000593          	li	a1,0
    80003d74:	fffff097          	auipc	ra,0xfffff
    80003d78:	774080e7          	jalr	1908(ra) # 800034e8 <_ZN7WorkerA11workerBodyAEPv>
    }
    80003d7c:	00813083          	ld	ra,8(sp)
    80003d80:	00013403          	ld	s0,0(sp)
    80003d84:	01010113          	addi	sp,sp,16
    80003d88:	00008067          	ret

0000000080003d8c <_ZN7WorkerB3runEv>:
    void run() override {
    80003d8c:	ff010113          	addi	sp,sp,-16
    80003d90:	00113423          	sd	ra,8(sp)
    80003d94:	00813023          	sd	s0,0(sp)
    80003d98:	01010413          	addi	s0,sp,16
        workerBodyB(nullptr);
    80003d9c:	00000593          	li	a1,0
    80003da0:	00000097          	auipc	ra,0x0
    80003da4:	814080e7          	jalr	-2028(ra) # 800035b4 <_ZN7WorkerB11workerBodyBEPv>
    }
    80003da8:	00813083          	ld	ra,8(sp)
    80003dac:	00013403          	ld	s0,0(sp)
    80003db0:	01010113          	addi	sp,sp,16
    80003db4:	00008067          	ret

0000000080003db8 <_ZN7WorkerC3runEv>:
    void run() override {
    80003db8:	ff010113          	addi	sp,sp,-16
    80003dbc:	00113423          	sd	ra,8(sp)
    80003dc0:	00813023          	sd	s0,0(sp)
    80003dc4:	01010413          	addi	s0,sp,16
        workerBodyC(nullptr);
    80003dc8:	00000593          	li	a1,0
    80003dcc:	00000097          	auipc	ra,0x0
    80003dd0:	8bc080e7          	jalr	-1860(ra) # 80003688 <_ZN7WorkerC11workerBodyCEPv>
    }
    80003dd4:	00813083          	ld	ra,8(sp)
    80003dd8:	00013403          	ld	s0,0(sp)
    80003ddc:	01010113          	addi	sp,sp,16
    80003de0:	00008067          	ret

0000000080003de4 <_ZN7WorkerD3runEv>:
    void run() override {
    80003de4:	ff010113          	addi	sp,sp,-16
    80003de8:	00113423          	sd	ra,8(sp)
    80003dec:	00813023          	sd	s0,0(sp)
    80003df0:	01010413          	addi	s0,sp,16
        workerBodyD(nullptr);
    80003df4:	00000593          	li	a1,0
    80003df8:	00000097          	auipc	ra,0x0
    80003dfc:	a10080e7          	jalr	-1520(ra) # 80003808 <_ZN7WorkerD11workerBodyDEPv>
    }
    80003e00:	00813083          	ld	ra,8(sp)
    80003e04:	00013403          	ld	s0,0(sp)
    80003e08:	01010113          	addi	sp,sp,16
    80003e0c:	00008067          	ret

0000000080003e10 <_Z20testConsumerProducerv>:

        td->sem->signal();
    }
};

void testConsumerProducer() {
    80003e10:	f8010113          	addi	sp,sp,-128
    80003e14:	06113c23          	sd	ra,120(sp)
    80003e18:	06813823          	sd	s0,112(sp)
    80003e1c:	06913423          	sd	s1,104(sp)
    80003e20:	07213023          	sd	s2,96(sp)
    80003e24:	05313c23          	sd	s3,88(sp)
    80003e28:	05413823          	sd	s4,80(sp)
    80003e2c:	05513423          	sd	s5,72(sp)
    80003e30:	05613023          	sd	s6,64(sp)
    80003e34:	03713c23          	sd	s7,56(sp)
    80003e38:	03813823          	sd	s8,48(sp)
    80003e3c:	03913423          	sd	s9,40(sp)
    80003e40:	08010413          	addi	s0,sp,128
    delete waitForAll;
    for (int i = 0; i < threadNum; i++) {
        delete producers[i];
    }
    delete consumer;
    delete buffer;
    80003e44:	00010c13          	mv	s8,sp
    printString("Unesite broj proizvodjaca?\n");
    80003e48:	00005517          	auipc	a0,0x5
    80003e4c:	41050513          	addi	a0,a0,1040 # 80009258 <_ZZ13kprintIntegermE6digits+0x18>
    80003e50:	00001097          	auipc	ra,0x1
    80003e54:	5a8080e7          	jalr	1448(ra) # 800053f8 <_Z11printStringPKc>
    getString(input, 30);
    80003e58:	01e00593          	li	a1,30
    80003e5c:	f8040493          	addi	s1,s0,-128
    80003e60:	00048513          	mv	a0,s1
    80003e64:	00001097          	auipc	ra,0x1
    80003e68:	61c080e7          	jalr	1564(ra) # 80005480 <_Z9getStringPci>
    threadNum = stringToInt(input);
    80003e6c:	00048513          	mv	a0,s1
    80003e70:	00001097          	auipc	ra,0x1
    80003e74:	6e8080e7          	jalr	1768(ra) # 80005558 <_Z11stringToIntPKc>
    80003e78:	00050993          	mv	s3,a0
    printString("Unesite velicinu bafera?\n");
    80003e7c:	00005517          	auipc	a0,0x5
    80003e80:	3fc50513          	addi	a0,a0,1020 # 80009278 <_ZZ13kprintIntegermE6digits+0x38>
    80003e84:	00001097          	auipc	ra,0x1
    80003e88:	574080e7          	jalr	1396(ra) # 800053f8 <_Z11printStringPKc>
    getString(input, 30);
    80003e8c:	01e00593          	li	a1,30
    80003e90:	00048513          	mv	a0,s1
    80003e94:	00001097          	auipc	ra,0x1
    80003e98:	5ec080e7          	jalr	1516(ra) # 80005480 <_Z9getStringPci>
    n = stringToInt(input);
    80003e9c:	00048513          	mv	a0,s1
    80003ea0:	00001097          	auipc	ra,0x1
    80003ea4:	6b8080e7          	jalr	1720(ra) # 80005558 <_Z11stringToIntPKc>
    80003ea8:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca ");
    80003eac:	00005517          	auipc	a0,0x5
    80003eb0:	3ec50513          	addi	a0,a0,1004 # 80009298 <_ZZ13kprintIntegermE6digits+0x58>
    80003eb4:	00001097          	auipc	ra,0x1
    80003eb8:	544080e7          	jalr	1348(ra) # 800053f8 <_Z11printStringPKc>
    printInt(threadNum);
    80003ebc:	00000613          	li	a2,0
    80003ec0:	00a00593          	li	a1,10
    80003ec4:	00098513          	mv	a0,s3
    80003ec8:	00001097          	auipc	ra,0x1
    80003ecc:	6e0080e7          	jalr	1760(ra) # 800055a8 <_Z8printIntiii>
    printString(" i velicina bafera ");
    80003ed0:	00005517          	auipc	a0,0x5
    80003ed4:	3e050513          	addi	a0,a0,992 # 800092b0 <_ZZ13kprintIntegermE6digits+0x70>
    80003ed8:	00001097          	auipc	ra,0x1
    80003edc:	520080e7          	jalr	1312(ra) # 800053f8 <_Z11printStringPKc>
    printInt(n);
    80003ee0:	00000613          	li	a2,0
    80003ee4:	00a00593          	li	a1,10
    80003ee8:	00048513          	mv	a0,s1
    80003eec:	00001097          	auipc	ra,0x1
    80003ef0:	6bc080e7          	jalr	1724(ra) # 800055a8 <_Z8printIntiii>
    printString(".\n");
    80003ef4:	00005517          	auipc	a0,0x5
    80003ef8:	3d450513          	addi	a0,a0,980 # 800092c8 <_ZZ13kprintIntegermE6digits+0x88>
    80003efc:	00001097          	auipc	ra,0x1
    80003f00:	4fc080e7          	jalr	1276(ra) # 800053f8 <_Z11printStringPKc>
    if (threadNum > n) {
    80003f04:	0334c463          	blt	s1,s3,80003f2c <_Z20testConsumerProducerv+0x11c>
    } else if (threadNum < 1) {
    80003f08:	03305c63          	blez	s3,80003f40 <_Z20testConsumerProducerv+0x130>
    BufferCPP *buffer = new BufferCPP(n);
    80003f0c:	03800513          	li	a0,56
    80003f10:	ffffe097          	auipc	ra,0xffffe
    80003f14:	eec080e7          	jalr	-276(ra) # 80001dfc <_Znwm>
    80003f18:	00050a93          	mv	s5,a0
    80003f1c:	00048593          	mv	a1,s1
    80003f20:	00001097          	auipc	ra,0x1
    80003f24:	7a8080e7          	jalr	1960(ra) # 800056c8 <_ZN9BufferCPPC1Ei>
    80003f28:	0300006f          	j	80003f58 <_Z20testConsumerProducerv+0x148>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80003f2c:	00005517          	auipc	a0,0x5
    80003f30:	3a450513          	addi	a0,a0,932 # 800092d0 <_ZZ13kprintIntegermE6digits+0x90>
    80003f34:	00001097          	auipc	ra,0x1
    80003f38:	4c4080e7          	jalr	1220(ra) # 800053f8 <_Z11printStringPKc>
        return;
    80003f3c:	0140006f          	j	80003f50 <_Z20testConsumerProducerv+0x140>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80003f40:	00005517          	auipc	a0,0x5
    80003f44:	3d050513          	addi	a0,a0,976 # 80009310 <_ZZ13kprintIntegermE6digits+0xd0>
    80003f48:	00001097          	auipc	ra,0x1
    80003f4c:	4b0080e7          	jalr	1200(ra) # 800053f8 <_Z11printStringPKc>
        return;
    80003f50:	000c0113          	mv	sp,s8
    80003f54:	2140006f          	j	80004168 <_Z20testConsumerProducerv+0x358>
    waitForAll = new Semaphore(0);
    80003f58:	01000513          	li	a0,16
    80003f5c:	ffffe097          	auipc	ra,0xffffe
    80003f60:	ea0080e7          	jalr	-352(ra) # 80001dfc <_Znwm>
    80003f64:	00050913          	mv	s2,a0
    80003f68:	00000593          	li	a1,0
    80003f6c:	ffffe097          	auipc	ra,0xffffe
    80003f70:	21c080e7          	jalr	540(ra) # 80002188 <_ZN9SemaphoreC1Ej>
    80003f74:	00008797          	auipc	a5,0x8
    80003f78:	9f27ba23          	sd	s2,-1548(a5) # 8000b968 <_ZL10waitForAll>
    Thread *producers[threadNum];
    80003f7c:	00399793          	slli	a5,s3,0x3
    80003f80:	00f78793          	addi	a5,a5,15
    80003f84:	ff07f793          	andi	a5,a5,-16
    80003f88:	40f10133          	sub	sp,sp,a5
    80003f8c:	00010a13          	mv	s4,sp
    thread_data threadData[threadNum + 1];
    80003f90:	0019871b          	addiw	a4,s3,1
    80003f94:	00171793          	slli	a5,a4,0x1
    80003f98:	00e787b3          	add	a5,a5,a4
    80003f9c:	00379793          	slli	a5,a5,0x3
    80003fa0:	00f78793          	addi	a5,a5,15
    80003fa4:	ff07f793          	andi	a5,a5,-16
    80003fa8:	40f10133          	sub	sp,sp,a5
    80003fac:	00010b13          	mv	s6,sp
    threadData[threadNum].id = threadNum;
    80003fb0:	00199493          	slli	s1,s3,0x1
    80003fb4:	013484b3          	add	s1,s1,s3
    80003fb8:	00349493          	slli	s1,s1,0x3
    80003fbc:	009b04b3          	add	s1,s6,s1
    80003fc0:	0134a023          	sw	s3,0(s1)
    threadData[threadNum].buffer = buffer;
    80003fc4:	0154b423          	sd	s5,8(s1)
    threadData[threadNum].sem = waitForAll;
    80003fc8:	0124b823          	sd	s2,16(s1)
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80003fcc:	02800513          	li	a0,40
    80003fd0:	ffffe097          	auipc	ra,0xffffe
    80003fd4:	e2c080e7          	jalr	-468(ra) # 80001dfc <_Znwm>
    80003fd8:	00050b93          	mv	s7,a0
    Consumer(thread_data *_td) : Thread(), td(_td) {}
    80003fdc:	ffffe097          	auipc	ra,0xffffe
    80003fe0:	030080e7          	jalr	48(ra) # 8000200c <_ZN6ThreadC1Ev>
    80003fe4:	00007797          	auipc	a5,0x7
    80003fe8:	7dc78793          	addi	a5,a5,2012 # 8000b7c0 <_ZTV8Consumer+0x10>
    80003fec:	00fbb023          	sd	a5,0(s7)
    80003ff0:	029bb023          	sd	s1,32(s7)
    consumer->start();
    80003ff4:	000b8513          	mv	a0,s7
    80003ff8:	ffffe097          	auipc	ra,0xffffe
    80003ffc:	04c080e7          	jalr	76(ra) # 80002044 <_ZN6Thread5startEv>
    threadData[0].id = 0;
    80004000:	000b2023          	sw	zero,0(s6)
    threadData[0].buffer = buffer;
    80004004:	015b3423          	sd	s5,8(s6)
    threadData[0].sem = waitForAll;
    80004008:	00008797          	auipc	a5,0x8
    8000400c:	9607b783          	ld	a5,-1696(a5) # 8000b968 <_ZL10waitForAll>
    80004010:	00fb3823          	sd	a5,16(s6)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80004014:	02800513          	li	a0,40
    80004018:	ffffe097          	auipc	ra,0xffffe
    8000401c:	de4080e7          	jalr	-540(ra) # 80001dfc <_Znwm>
    80004020:	00050493          	mv	s1,a0
    ProducerKeyborad(thread_data *_td) : Thread(), td(_td) {}
    80004024:	ffffe097          	auipc	ra,0xffffe
    80004028:	fe8080e7          	jalr	-24(ra) # 8000200c <_ZN6ThreadC1Ev>
    8000402c:	00007797          	auipc	a5,0x7
    80004030:	74478793          	addi	a5,a5,1860 # 8000b770 <_ZTV16ProducerKeyborad+0x10>
    80004034:	00f4b023          	sd	a5,0(s1)
    80004038:	0364b023          	sd	s6,32(s1)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    8000403c:	009a3023          	sd	s1,0(s4)
    producers[0]->start();
    80004040:	00048513          	mv	a0,s1
    80004044:	ffffe097          	auipc	ra,0xffffe
    80004048:	000080e7          	jalr	ra # 80002044 <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    8000404c:	00100913          	li	s2,1
    80004050:	0300006f          	j	80004080 <_Z20testConsumerProducerv+0x270>
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80004054:	00007797          	auipc	a5,0x7
    80004058:	74478793          	addi	a5,a5,1860 # 8000b798 <_ZTV8Producer+0x10>
    8000405c:	00fcb023          	sd	a5,0(s9)
    80004060:	029cb023          	sd	s1,32(s9)
        producers[i] = new Producer(&threadData[i]);
    80004064:	00391793          	slli	a5,s2,0x3
    80004068:	00fa07b3          	add	a5,s4,a5
    8000406c:	0197b023          	sd	s9,0(a5)
        producers[i]->start();
    80004070:	000c8513          	mv	a0,s9
    80004074:	ffffe097          	auipc	ra,0xffffe
    80004078:	fd0080e7          	jalr	-48(ra) # 80002044 <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    8000407c:	0019091b          	addiw	s2,s2,1
    80004080:	05395263          	bge	s2,s3,800040c4 <_Z20testConsumerProducerv+0x2b4>
        threadData[i].id = i;
    80004084:	00191493          	slli	s1,s2,0x1
    80004088:	012484b3          	add	s1,s1,s2
    8000408c:	00349493          	slli	s1,s1,0x3
    80004090:	009b04b3          	add	s1,s6,s1
    80004094:	0124a023          	sw	s2,0(s1)
        threadData[i].buffer = buffer;
    80004098:	0154b423          	sd	s5,8(s1)
        threadData[i].sem = waitForAll;
    8000409c:	00008797          	auipc	a5,0x8
    800040a0:	8cc7b783          	ld	a5,-1844(a5) # 8000b968 <_ZL10waitForAll>
    800040a4:	00f4b823          	sd	a5,16(s1)
        producers[i] = new Producer(&threadData[i]);
    800040a8:	02800513          	li	a0,40
    800040ac:	ffffe097          	auipc	ra,0xffffe
    800040b0:	d50080e7          	jalr	-688(ra) # 80001dfc <_Znwm>
    800040b4:	00050c93          	mv	s9,a0
    Producer(thread_data *_td) : Thread(), td(_td) {}
    800040b8:	ffffe097          	auipc	ra,0xffffe
    800040bc:	f54080e7          	jalr	-172(ra) # 8000200c <_ZN6ThreadC1Ev>
    800040c0:	f95ff06f          	j	80004054 <_Z20testConsumerProducerv+0x244>
    Thread::dispatch();
    800040c4:	ffffe097          	auipc	ra,0xffffe
    800040c8:	048080e7          	jalr	72(ra) # 8000210c <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    800040cc:	00000493          	li	s1,0
    800040d0:	0099ce63          	blt	s3,s1,800040ec <_Z20testConsumerProducerv+0x2dc>
        waitForAll->wait();
    800040d4:	00008517          	auipc	a0,0x8
    800040d8:	89453503          	ld	a0,-1900(a0) # 8000b968 <_ZL10waitForAll>
    800040dc:	ffffe097          	auipc	ra,0xffffe
    800040e0:	0e4080e7          	jalr	228(ra) # 800021c0 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    800040e4:	0014849b          	addiw	s1,s1,1
    800040e8:	fe9ff06f          	j	800040d0 <_Z20testConsumerProducerv+0x2c0>
    delete waitForAll;
    800040ec:	00008517          	auipc	a0,0x8
    800040f0:	87c53503          	ld	a0,-1924(a0) # 8000b968 <_ZL10waitForAll>
    800040f4:	00050863          	beqz	a0,80004104 <_Z20testConsumerProducerv+0x2f4>
    800040f8:	00053783          	ld	a5,0(a0)
    800040fc:	0087b783          	ld	a5,8(a5)
    80004100:	000780e7          	jalr	a5
    for (int i = 0; i <= threadNum; i++) {
    80004104:	00000493          	li	s1,0
    80004108:	0080006f          	j	80004110 <_Z20testConsumerProducerv+0x300>
    for (int i = 0; i < threadNum; i++) {
    8000410c:	0014849b          	addiw	s1,s1,1
    80004110:	0334d263          	bge	s1,s3,80004134 <_Z20testConsumerProducerv+0x324>
        delete producers[i];
    80004114:	00349793          	slli	a5,s1,0x3
    80004118:	00fa07b3          	add	a5,s4,a5
    8000411c:	0007b503          	ld	a0,0(a5)
    80004120:	fe0506e3          	beqz	a0,8000410c <_Z20testConsumerProducerv+0x2fc>
    80004124:	00053783          	ld	a5,0(a0)
    80004128:	0087b783          	ld	a5,8(a5)
    8000412c:	000780e7          	jalr	a5
    80004130:	fddff06f          	j	8000410c <_Z20testConsumerProducerv+0x2fc>
    delete consumer;
    80004134:	000b8a63          	beqz	s7,80004148 <_Z20testConsumerProducerv+0x338>
    80004138:	000bb783          	ld	a5,0(s7)
    8000413c:	0087b783          	ld	a5,8(a5)
    80004140:	000b8513          	mv	a0,s7
    80004144:	000780e7          	jalr	a5
    delete buffer;
    80004148:	000a8e63          	beqz	s5,80004164 <_Z20testConsumerProducerv+0x354>
    8000414c:	000a8513          	mv	a0,s5
    80004150:	00002097          	auipc	ra,0x2
    80004154:	870080e7          	jalr	-1936(ra) # 800059c0 <_ZN9BufferCPPD1Ev>
    80004158:	000a8513          	mv	a0,s5
    8000415c:	ffffe097          	auipc	ra,0xffffe
    80004160:	cf0080e7          	jalr	-784(ra) # 80001e4c <_ZdlPv>
    80004164:	000c0113          	mv	sp,s8
}
    80004168:	f8040113          	addi	sp,s0,-128
    8000416c:	07813083          	ld	ra,120(sp)
    80004170:	07013403          	ld	s0,112(sp)
    80004174:	06813483          	ld	s1,104(sp)
    80004178:	06013903          	ld	s2,96(sp)
    8000417c:	05813983          	ld	s3,88(sp)
    80004180:	05013a03          	ld	s4,80(sp)
    80004184:	04813a83          	ld	s5,72(sp)
    80004188:	04013b03          	ld	s6,64(sp)
    8000418c:	03813b83          	ld	s7,56(sp)
    80004190:	03013c03          	ld	s8,48(sp)
    80004194:	02813c83          	ld	s9,40(sp)
    80004198:	08010113          	addi	sp,sp,128
    8000419c:	00008067          	ret
    800041a0:	00050493          	mv	s1,a0
    BufferCPP *buffer = new BufferCPP(n);
    800041a4:	000a8513          	mv	a0,s5
    800041a8:	ffffe097          	auipc	ra,0xffffe
    800041ac:	ca4080e7          	jalr	-860(ra) # 80001e4c <_ZdlPv>
    800041b0:	00048513          	mv	a0,s1
    800041b4:	00009097          	auipc	ra,0x9
    800041b8:	8b4080e7          	jalr	-1868(ra) # 8000ca68 <_Unwind_Resume>
    800041bc:	00050493          	mv	s1,a0
    waitForAll = new Semaphore(0);
    800041c0:	00090513          	mv	a0,s2
    800041c4:	ffffe097          	auipc	ra,0xffffe
    800041c8:	c88080e7          	jalr	-888(ra) # 80001e4c <_ZdlPv>
    800041cc:	00048513          	mv	a0,s1
    800041d0:	00009097          	auipc	ra,0x9
    800041d4:	898080e7          	jalr	-1896(ra) # 8000ca68 <_Unwind_Resume>
    800041d8:	00050493          	mv	s1,a0
    Thread *consumer = new Consumer(&threadData[threadNum]);
    800041dc:	000b8513          	mv	a0,s7
    800041e0:	ffffe097          	auipc	ra,0xffffe
    800041e4:	c6c080e7          	jalr	-916(ra) # 80001e4c <_ZdlPv>
    800041e8:	00048513          	mv	a0,s1
    800041ec:	00009097          	auipc	ra,0x9
    800041f0:	87c080e7          	jalr	-1924(ra) # 8000ca68 <_Unwind_Resume>
    800041f4:	00050913          	mv	s2,a0
    producers[0] = new ProducerKeyborad(&threadData[0]);
    800041f8:	00048513          	mv	a0,s1
    800041fc:	ffffe097          	auipc	ra,0xffffe
    80004200:	c50080e7          	jalr	-944(ra) # 80001e4c <_ZdlPv>
    80004204:	00090513          	mv	a0,s2
    80004208:	00009097          	auipc	ra,0x9
    8000420c:	860080e7          	jalr	-1952(ra) # 8000ca68 <_Unwind_Resume>
    80004210:	00050493          	mv	s1,a0
        producers[i] = new Producer(&threadData[i]);
    80004214:	000c8513          	mv	a0,s9
    80004218:	ffffe097          	auipc	ra,0xffffe
    8000421c:	c34080e7          	jalr	-972(ra) # 80001e4c <_ZdlPv>
    80004220:	00048513          	mv	a0,s1
    80004224:	00009097          	auipc	ra,0x9
    80004228:	844080e7          	jalr	-1980(ra) # 8000ca68 <_Unwind_Resume>

000000008000422c <_ZN8Consumer3runEv>:
    void run() override {
    8000422c:	fd010113          	addi	sp,sp,-48
    80004230:	02113423          	sd	ra,40(sp)
    80004234:	02813023          	sd	s0,32(sp)
    80004238:	00913c23          	sd	s1,24(sp)
    8000423c:	01213823          	sd	s2,16(sp)
    80004240:	01313423          	sd	s3,8(sp)
    80004244:	03010413          	addi	s0,sp,48
    80004248:	00050913          	mv	s2,a0
        int i = 0;
    8000424c:	00000993          	li	s3,0
    80004250:	0100006f          	j	80004260 <_ZN8Consumer3runEv+0x34>
                Console::putc('\n');
    80004254:	00a00513          	li	a0,10
    80004258:	ffffe097          	auipc	ra,0xffffe
    8000425c:	058080e7          	jalr	88(ra) # 800022b0 <_ZN7Console4putcEc>
        while (!threadEnd) {
    80004260:	00007797          	auipc	a5,0x7
    80004264:	7007a783          	lw	a5,1792(a5) # 8000b960 <_ZL9threadEnd>
    80004268:	04079a63          	bnez	a5,800042bc <_ZN8Consumer3runEv+0x90>
            int key = td->buffer->get();
    8000426c:	02093783          	ld	a5,32(s2)
    80004270:	0087b503          	ld	a0,8(a5)
    80004274:	00001097          	auipc	ra,0x1
    80004278:	638080e7          	jalr	1592(ra) # 800058ac <_ZN9BufferCPP3getEv>
            i++;
    8000427c:	0019849b          	addiw	s1,s3,1
    80004280:	0004899b          	sext.w	s3,s1
            Console::putc(key);
    80004284:	0ff57513          	andi	a0,a0,255
    80004288:	ffffe097          	auipc	ra,0xffffe
    8000428c:	028080e7          	jalr	40(ra) # 800022b0 <_ZN7Console4putcEc>
            if (i % 80 == 0) {
    80004290:	05000793          	li	a5,80
    80004294:	02f4e4bb          	remw	s1,s1,a5
    80004298:	fc0494e3          	bnez	s1,80004260 <_ZN8Consumer3runEv+0x34>
    8000429c:	fb9ff06f          	j	80004254 <_ZN8Consumer3runEv+0x28>
            int key = td->buffer->get();
    800042a0:	02093783          	ld	a5,32(s2)
    800042a4:	0087b503          	ld	a0,8(a5)
    800042a8:	00001097          	auipc	ra,0x1
    800042ac:	604080e7          	jalr	1540(ra) # 800058ac <_ZN9BufferCPP3getEv>
            Console::putc(key);
    800042b0:	0ff57513          	andi	a0,a0,255
    800042b4:	ffffe097          	auipc	ra,0xffffe
    800042b8:	ffc080e7          	jalr	-4(ra) # 800022b0 <_ZN7Console4putcEc>
        while (td->buffer->getCnt() > 0) {
    800042bc:	02093783          	ld	a5,32(s2)
    800042c0:	0087b503          	ld	a0,8(a5)
    800042c4:	00001097          	auipc	ra,0x1
    800042c8:	674080e7          	jalr	1652(ra) # 80005938 <_ZN9BufferCPP6getCntEv>
    800042cc:	fca04ae3          	bgtz	a0,800042a0 <_ZN8Consumer3runEv+0x74>
        td->sem->signal();
    800042d0:	02093783          	ld	a5,32(s2)
    800042d4:	0107b503          	ld	a0,16(a5)
    800042d8:	ffffe097          	auipc	ra,0xffffe
    800042dc:	f14080e7          	jalr	-236(ra) # 800021ec <_ZN9Semaphore6signalEv>
    }
    800042e0:	02813083          	ld	ra,40(sp)
    800042e4:	02013403          	ld	s0,32(sp)
    800042e8:	01813483          	ld	s1,24(sp)
    800042ec:	01013903          	ld	s2,16(sp)
    800042f0:	00813983          	ld	s3,8(sp)
    800042f4:	03010113          	addi	sp,sp,48
    800042f8:	00008067          	ret

00000000800042fc <_ZN8ConsumerD1Ev>:
class Consumer : public Thread {
    800042fc:	ff010113          	addi	sp,sp,-16
    80004300:	00113423          	sd	ra,8(sp)
    80004304:	00813023          	sd	s0,0(sp)
    80004308:	01010413          	addi	s0,sp,16
    8000430c:	00007797          	auipc	a5,0x7
    80004310:	4b478793          	addi	a5,a5,1204 # 8000b7c0 <_ZTV8Consumer+0x10>
    80004314:	00f53023          	sd	a5,0(a0)
    80004318:	ffffe097          	auipc	ra,0xffffe
    8000431c:	a20080e7          	jalr	-1504(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80004320:	00813083          	ld	ra,8(sp)
    80004324:	00013403          	ld	s0,0(sp)
    80004328:	01010113          	addi	sp,sp,16
    8000432c:	00008067          	ret

0000000080004330 <_ZN8ConsumerD0Ev>:
    80004330:	fe010113          	addi	sp,sp,-32
    80004334:	00113c23          	sd	ra,24(sp)
    80004338:	00813823          	sd	s0,16(sp)
    8000433c:	00913423          	sd	s1,8(sp)
    80004340:	02010413          	addi	s0,sp,32
    80004344:	00050493          	mv	s1,a0
    80004348:	00007797          	auipc	a5,0x7
    8000434c:	47878793          	addi	a5,a5,1144 # 8000b7c0 <_ZTV8Consumer+0x10>
    80004350:	00f53023          	sd	a5,0(a0)
    80004354:	ffffe097          	auipc	ra,0xffffe
    80004358:	9e4080e7          	jalr	-1564(ra) # 80001d38 <_ZN6ThreadD1Ev>
    8000435c:	00048513          	mv	a0,s1
    80004360:	ffffe097          	auipc	ra,0xffffe
    80004364:	aec080e7          	jalr	-1300(ra) # 80001e4c <_ZdlPv>
    80004368:	01813083          	ld	ra,24(sp)
    8000436c:	01013403          	ld	s0,16(sp)
    80004370:	00813483          	ld	s1,8(sp)
    80004374:	02010113          	addi	sp,sp,32
    80004378:	00008067          	ret

000000008000437c <_ZN16ProducerKeyboradD1Ev>:
class ProducerKeyborad : public Thread {
    8000437c:	ff010113          	addi	sp,sp,-16
    80004380:	00113423          	sd	ra,8(sp)
    80004384:	00813023          	sd	s0,0(sp)
    80004388:	01010413          	addi	s0,sp,16
    8000438c:	00007797          	auipc	a5,0x7
    80004390:	3e478793          	addi	a5,a5,996 # 8000b770 <_ZTV16ProducerKeyborad+0x10>
    80004394:	00f53023          	sd	a5,0(a0)
    80004398:	ffffe097          	auipc	ra,0xffffe
    8000439c:	9a0080e7          	jalr	-1632(ra) # 80001d38 <_ZN6ThreadD1Ev>
    800043a0:	00813083          	ld	ra,8(sp)
    800043a4:	00013403          	ld	s0,0(sp)
    800043a8:	01010113          	addi	sp,sp,16
    800043ac:	00008067          	ret

00000000800043b0 <_ZN16ProducerKeyboradD0Ev>:
    800043b0:	fe010113          	addi	sp,sp,-32
    800043b4:	00113c23          	sd	ra,24(sp)
    800043b8:	00813823          	sd	s0,16(sp)
    800043bc:	00913423          	sd	s1,8(sp)
    800043c0:	02010413          	addi	s0,sp,32
    800043c4:	00050493          	mv	s1,a0
    800043c8:	00007797          	auipc	a5,0x7
    800043cc:	3a878793          	addi	a5,a5,936 # 8000b770 <_ZTV16ProducerKeyborad+0x10>
    800043d0:	00f53023          	sd	a5,0(a0)
    800043d4:	ffffe097          	auipc	ra,0xffffe
    800043d8:	964080e7          	jalr	-1692(ra) # 80001d38 <_ZN6ThreadD1Ev>
    800043dc:	00048513          	mv	a0,s1
    800043e0:	ffffe097          	auipc	ra,0xffffe
    800043e4:	a6c080e7          	jalr	-1428(ra) # 80001e4c <_ZdlPv>
    800043e8:	01813083          	ld	ra,24(sp)
    800043ec:	01013403          	ld	s0,16(sp)
    800043f0:	00813483          	ld	s1,8(sp)
    800043f4:	02010113          	addi	sp,sp,32
    800043f8:	00008067          	ret

00000000800043fc <_ZN8ProducerD1Ev>:
class Producer : public Thread {
    800043fc:	ff010113          	addi	sp,sp,-16
    80004400:	00113423          	sd	ra,8(sp)
    80004404:	00813023          	sd	s0,0(sp)
    80004408:	01010413          	addi	s0,sp,16
    8000440c:	00007797          	auipc	a5,0x7
    80004410:	38c78793          	addi	a5,a5,908 # 8000b798 <_ZTV8Producer+0x10>
    80004414:	00f53023          	sd	a5,0(a0)
    80004418:	ffffe097          	auipc	ra,0xffffe
    8000441c:	920080e7          	jalr	-1760(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80004420:	00813083          	ld	ra,8(sp)
    80004424:	00013403          	ld	s0,0(sp)
    80004428:	01010113          	addi	sp,sp,16
    8000442c:	00008067          	ret

0000000080004430 <_ZN8ProducerD0Ev>:
    80004430:	fe010113          	addi	sp,sp,-32
    80004434:	00113c23          	sd	ra,24(sp)
    80004438:	00813823          	sd	s0,16(sp)
    8000443c:	00913423          	sd	s1,8(sp)
    80004440:	02010413          	addi	s0,sp,32
    80004444:	00050493          	mv	s1,a0
    80004448:	00007797          	auipc	a5,0x7
    8000444c:	35078793          	addi	a5,a5,848 # 8000b798 <_ZTV8Producer+0x10>
    80004450:	00f53023          	sd	a5,0(a0)
    80004454:	ffffe097          	auipc	ra,0xffffe
    80004458:	8e4080e7          	jalr	-1820(ra) # 80001d38 <_ZN6ThreadD1Ev>
    8000445c:	00048513          	mv	a0,s1
    80004460:	ffffe097          	auipc	ra,0xffffe
    80004464:	9ec080e7          	jalr	-1556(ra) # 80001e4c <_ZdlPv>
    80004468:	01813083          	ld	ra,24(sp)
    8000446c:	01013403          	ld	s0,16(sp)
    80004470:	00813483          	ld	s1,8(sp)
    80004474:	02010113          	addi	sp,sp,32
    80004478:	00008067          	ret

000000008000447c <_ZN16ProducerKeyborad3runEv>:
    void run() override {
    8000447c:	fe010113          	addi	sp,sp,-32
    80004480:	00113c23          	sd	ra,24(sp)
    80004484:	00813823          	sd	s0,16(sp)
    80004488:	00913423          	sd	s1,8(sp)
    8000448c:	02010413          	addi	s0,sp,32
    80004490:	00050493          	mv	s1,a0
        while ((key = getc()) != 0x1b) {
    80004494:	ffffd097          	auipc	ra,0xffffd
    80004498:	fac080e7          	jalr	-84(ra) # 80001440 <_Z4getcv>
    8000449c:	0005059b          	sext.w	a1,a0
    800044a0:	01b00793          	li	a5,27
    800044a4:	00f58c63          	beq	a1,a5,800044bc <_ZN16ProducerKeyborad3runEv+0x40>
            td->buffer->put(key);
    800044a8:	0204b783          	ld	a5,32(s1)
    800044ac:	0087b503          	ld	a0,8(a5)
    800044b0:	00001097          	auipc	ra,0x1
    800044b4:	36c080e7          	jalr	876(ra) # 8000581c <_ZN9BufferCPP3putEi>
        while ((key = getc()) != 0x1b) {
    800044b8:	fddff06f          	j	80004494 <_ZN16ProducerKeyborad3runEv+0x18>
        threadEnd = 1;
    800044bc:	00100793          	li	a5,1
    800044c0:	00007717          	auipc	a4,0x7
    800044c4:	4af72023          	sw	a5,1184(a4) # 8000b960 <_ZL9threadEnd>
        td->buffer->put('!');
    800044c8:	0204b783          	ld	a5,32(s1)
    800044cc:	02100593          	li	a1,33
    800044d0:	0087b503          	ld	a0,8(a5)
    800044d4:	00001097          	auipc	ra,0x1
    800044d8:	348080e7          	jalr	840(ra) # 8000581c <_ZN9BufferCPP3putEi>
        td->sem->signal();
    800044dc:	0204b783          	ld	a5,32(s1)
    800044e0:	0107b503          	ld	a0,16(a5)
    800044e4:	ffffe097          	auipc	ra,0xffffe
    800044e8:	d08080e7          	jalr	-760(ra) # 800021ec <_ZN9Semaphore6signalEv>
    }
    800044ec:	01813083          	ld	ra,24(sp)
    800044f0:	01013403          	ld	s0,16(sp)
    800044f4:	00813483          	ld	s1,8(sp)
    800044f8:	02010113          	addi	sp,sp,32
    800044fc:	00008067          	ret

0000000080004500 <_ZN8Producer3runEv>:
    void run() override {
    80004500:	fe010113          	addi	sp,sp,-32
    80004504:	00113c23          	sd	ra,24(sp)
    80004508:	00813823          	sd	s0,16(sp)
    8000450c:	00913423          	sd	s1,8(sp)
    80004510:	01213023          	sd	s2,0(sp)
    80004514:	02010413          	addi	s0,sp,32
    80004518:	00050493          	mv	s1,a0
        int i = 0;
    8000451c:	00000913          	li	s2,0
        while (!threadEnd) {
    80004520:	00007797          	auipc	a5,0x7
    80004524:	4407a783          	lw	a5,1088(a5) # 8000b960 <_ZL9threadEnd>
    80004528:	04079263          	bnez	a5,8000456c <_ZN8Producer3runEv+0x6c>
            td->buffer->put(td->id + '0');
    8000452c:	0204b783          	ld	a5,32(s1)
    80004530:	0007a583          	lw	a1,0(a5)
    80004534:	0305859b          	addiw	a1,a1,48
    80004538:	0087b503          	ld	a0,8(a5)
    8000453c:	00001097          	auipc	ra,0x1
    80004540:	2e0080e7          	jalr	736(ra) # 8000581c <_ZN9BufferCPP3putEi>
            i++;
    80004544:	0019071b          	addiw	a4,s2,1
    80004548:	0007091b          	sext.w	s2,a4
            Thread::sleep((i + td->id) % 5);
    8000454c:	0204b783          	ld	a5,32(s1)
    80004550:	0007a783          	lw	a5,0(a5)
    80004554:	00e787bb          	addw	a5,a5,a4
    80004558:	00500513          	li	a0,5
    8000455c:	02a7e53b          	remw	a0,a5,a0
    80004560:	ffffe097          	auipc	ra,0xffffe
    80004564:	c00080e7          	jalr	-1024(ra) # 80002160 <_ZN6Thread5sleepEm>
        while (!threadEnd) {
    80004568:	fb9ff06f          	j	80004520 <_ZN8Producer3runEv+0x20>
        td->sem->signal();
    8000456c:	0204b783          	ld	a5,32(s1)
    80004570:	0107b503          	ld	a0,16(a5)
    80004574:	ffffe097          	auipc	ra,0xffffe
    80004578:	c78080e7          	jalr	-904(ra) # 800021ec <_ZN9Semaphore6signalEv>
    }
    8000457c:	01813083          	ld	ra,24(sp)
    80004580:	01013403          	ld	s0,16(sp)
    80004584:	00813483          	ld	s1,8(sp)
    80004588:	00013903          	ld	s2,0(sp)
    8000458c:	02010113          	addi	sp,sp,32
    80004590:	00008067          	ret

0000000080004594 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80004594:	fe010113          	addi	sp,sp,-32
    80004598:	00113c23          	sd	ra,24(sp)
    8000459c:	00813823          	sd	s0,16(sp)
    800045a0:	00913423          	sd	s1,8(sp)
    800045a4:	01213023          	sd	s2,0(sp)
    800045a8:	02010413          	addi	s0,sp,32
    800045ac:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    800045b0:	00100793          	li	a5,1
    800045b4:	02a7f863          	bgeu	a5,a0,800045e4 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    800045b8:	00a00793          	li	a5,10
    800045bc:	02f577b3          	remu	a5,a0,a5
    800045c0:	02078e63          	beqz	a5,800045fc <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    800045c4:	fff48513          	addi	a0,s1,-1
    800045c8:	00000097          	auipc	ra,0x0
    800045cc:	fcc080e7          	jalr	-52(ra) # 80004594 <_ZL9fibonaccim>
    800045d0:	00050913          	mv	s2,a0
    800045d4:	ffe48513          	addi	a0,s1,-2
    800045d8:	00000097          	auipc	ra,0x0
    800045dc:	fbc080e7          	jalr	-68(ra) # 80004594 <_ZL9fibonaccim>
    800045e0:	00a90533          	add	a0,s2,a0
}
    800045e4:	01813083          	ld	ra,24(sp)
    800045e8:	01013403          	ld	s0,16(sp)
    800045ec:	00813483          	ld	s1,8(sp)
    800045f0:	00013903          	ld	s2,0(sp)
    800045f4:	02010113          	addi	sp,sp,32
    800045f8:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    800045fc:	ffffd097          	auipc	ra,0xffffd
    80004600:	c7c080e7          	jalr	-900(ra) # 80001278 <_Z15thread_dispatchv>
    80004604:	fc1ff06f          	j	800045c4 <_ZL9fibonaccim+0x30>

0000000080004608 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80004608:	fe010113          	addi	sp,sp,-32
    8000460c:	00113c23          	sd	ra,24(sp)
    80004610:	00813823          	sd	s0,16(sp)
    80004614:	00913423          	sd	s1,8(sp)
    80004618:	01213023          	sd	s2,0(sp)
    8000461c:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80004620:	00a00493          	li	s1,10
    80004624:	0400006f          	j	80004664 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004628:	00005517          	auipc	a0,0x5
    8000462c:	a3850513          	addi	a0,a0,-1480 # 80009060 <CONSOLE_STATUS+0x50>
    80004630:	00001097          	auipc	ra,0x1
    80004634:	dc8080e7          	jalr	-568(ra) # 800053f8 <_Z11printStringPKc>
    80004638:	00000613          	li	a2,0
    8000463c:	00a00593          	li	a1,10
    80004640:	00048513          	mv	a0,s1
    80004644:	00001097          	auipc	ra,0x1
    80004648:	f64080e7          	jalr	-156(ra) # 800055a8 <_Z8printIntiii>
    8000464c:	00005517          	auipc	a0,0x5
    80004650:	efc50513          	addi	a0,a0,-260 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80004654:	00001097          	auipc	ra,0x1
    80004658:	da4080e7          	jalr	-604(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 13; i++) {
    8000465c:	0014849b          	addiw	s1,s1,1
    80004660:	0ff4f493          	andi	s1,s1,255
    80004664:	00c00793          	li	a5,12
    80004668:	fc97f0e3          	bgeu	a5,s1,80004628 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    8000466c:	00005517          	auipc	a0,0x5
    80004670:	d0450513          	addi	a0,a0,-764 # 80009370 <_ZZ13kprintIntegermE6digits+0x130>
    80004674:	00001097          	auipc	ra,0x1
    80004678:	d84080e7          	jalr	-636(ra) # 800053f8 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    8000467c:	00500313          	li	t1,5
    thread_dispatch();
    80004680:	ffffd097          	auipc	ra,0xffffd
    80004684:	bf8080e7          	jalr	-1032(ra) # 80001278 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80004688:	01000513          	li	a0,16
    8000468c:	00000097          	auipc	ra,0x0
    80004690:	f08080e7          	jalr	-248(ra) # 80004594 <_ZL9fibonaccim>
    80004694:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80004698:	00005517          	auipc	a0,0x5
    8000469c:	9e050513          	addi	a0,a0,-1568 # 80009078 <CONSOLE_STATUS+0x68>
    800046a0:	00001097          	auipc	ra,0x1
    800046a4:	d58080e7          	jalr	-680(ra) # 800053f8 <_Z11printStringPKc>
    800046a8:	00000613          	li	a2,0
    800046ac:	00a00593          	li	a1,10
    800046b0:	0009051b          	sext.w	a0,s2
    800046b4:	00001097          	auipc	ra,0x1
    800046b8:	ef4080e7          	jalr	-268(ra) # 800055a8 <_Z8printIntiii>
    800046bc:	00005517          	auipc	a0,0x5
    800046c0:	e8c50513          	addi	a0,a0,-372 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800046c4:	00001097          	auipc	ra,0x1
    800046c8:	d34080e7          	jalr	-716(ra) # 800053f8 <_Z11printStringPKc>
    800046cc:	0400006f          	j	8000470c <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    800046d0:	00005517          	auipc	a0,0x5
    800046d4:	99050513          	addi	a0,a0,-1648 # 80009060 <CONSOLE_STATUS+0x50>
    800046d8:	00001097          	auipc	ra,0x1
    800046dc:	d20080e7          	jalr	-736(ra) # 800053f8 <_Z11printStringPKc>
    800046e0:	00000613          	li	a2,0
    800046e4:	00a00593          	li	a1,10
    800046e8:	00048513          	mv	a0,s1
    800046ec:	00001097          	auipc	ra,0x1
    800046f0:	ebc080e7          	jalr	-324(ra) # 800055a8 <_Z8printIntiii>
    800046f4:	00005517          	auipc	a0,0x5
    800046f8:	e5450513          	addi	a0,a0,-428 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800046fc:	00001097          	auipc	ra,0x1
    80004700:	cfc080e7          	jalr	-772(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80004704:	0014849b          	addiw	s1,s1,1
    80004708:	0ff4f493          	andi	s1,s1,255
    8000470c:	00f00793          	li	a5,15
    80004710:	fc97f0e3          	bgeu	a5,s1,800046d0 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80004714:	00005517          	auipc	a0,0x5
    80004718:	c6c50513          	addi	a0,a0,-916 # 80009380 <_ZZ13kprintIntegermE6digits+0x140>
    8000471c:	00001097          	auipc	ra,0x1
    80004720:	cdc080e7          	jalr	-804(ra) # 800053f8 <_Z11printStringPKc>
    finishedD = true;
    80004724:	00100793          	li	a5,1
    80004728:	00007717          	auipc	a4,0x7
    8000472c:	24f70423          	sb	a5,584(a4) # 8000b970 <_ZL9finishedD>
    thread_dispatch();
    80004730:	ffffd097          	auipc	ra,0xffffd
    80004734:	b48080e7          	jalr	-1208(ra) # 80001278 <_Z15thread_dispatchv>
}
    80004738:	01813083          	ld	ra,24(sp)
    8000473c:	01013403          	ld	s0,16(sp)
    80004740:	00813483          	ld	s1,8(sp)
    80004744:	00013903          	ld	s2,0(sp)
    80004748:	02010113          	addi	sp,sp,32
    8000474c:	00008067          	ret

0000000080004750 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80004750:	fe010113          	addi	sp,sp,-32
    80004754:	00113c23          	sd	ra,24(sp)
    80004758:	00813823          	sd	s0,16(sp)
    8000475c:	00913423          	sd	s1,8(sp)
    80004760:	01213023          	sd	s2,0(sp)
    80004764:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80004768:	00000493          	li	s1,0
    8000476c:	0400006f          	j	800047ac <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80004770:	00005517          	auipc	a0,0x5
    80004774:	8c050513          	addi	a0,a0,-1856 # 80009030 <CONSOLE_STATUS+0x20>
    80004778:	00001097          	auipc	ra,0x1
    8000477c:	c80080e7          	jalr	-896(ra) # 800053f8 <_Z11printStringPKc>
    80004780:	00000613          	li	a2,0
    80004784:	00a00593          	li	a1,10
    80004788:	00048513          	mv	a0,s1
    8000478c:	00001097          	auipc	ra,0x1
    80004790:	e1c080e7          	jalr	-484(ra) # 800055a8 <_Z8printIntiii>
    80004794:	00005517          	auipc	a0,0x5
    80004798:	db450513          	addi	a0,a0,-588 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    8000479c:	00001097          	auipc	ra,0x1
    800047a0:	c5c080e7          	jalr	-932(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 3; i++) {
    800047a4:	0014849b          	addiw	s1,s1,1
    800047a8:	0ff4f493          	andi	s1,s1,255
    800047ac:	00200793          	li	a5,2
    800047b0:	fc97f0e3          	bgeu	a5,s1,80004770 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    800047b4:	00005517          	auipc	a0,0x5
    800047b8:	bac50513          	addi	a0,a0,-1108 # 80009360 <_ZZ13kprintIntegermE6digits+0x120>
    800047bc:	00001097          	auipc	ra,0x1
    800047c0:	c3c080e7          	jalr	-964(ra) # 800053f8 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    800047c4:	00700313          	li	t1,7
    thread_dispatch();
    800047c8:	ffffd097          	auipc	ra,0xffffd
    800047cc:	ab0080e7          	jalr	-1360(ra) # 80001278 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    800047d0:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    800047d4:	00005517          	auipc	a0,0x5
    800047d8:	87450513          	addi	a0,a0,-1932 # 80009048 <CONSOLE_STATUS+0x38>
    800047dc:	00001097          	auipc	ra,0x1
    800047e0:	c1c080e7          	jalr	-996(ra) # 800053f8 <_Z11printStringPKc>
    800047e4:	00000613          	li	a2,0
    800047e8:	00a00593          	li	a1,10
    800047ec:	0009051b          	sext.w	a0,s2
    800047f0:	00001097          	auipc	ra,0x1
    800047f4:	db8080e7          	jalr	-584(ra) # 800055a8 <_Z8printIntiii>
    800047f8:	00005517          	auipc	a0,0x5
    800047fc:	d5050513          	addi	a0,a0,-688 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80004800:	00001097          	auipc	ra,0x1
    80004804:	bf8080e7          	jalr	-1032(ra) # 800053f8 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80004808:	00c00513          	li	a0,12
    8000480c:	00000097          	auipc	ra,0x0
    80004810:	d88080e7          	jalr	-632(ra) # 80004594 <_ZL9fibonaccim>
    80004814:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80004818:	00005517          	auipc	a0,0x5
    8000481c:	83850513          	addi	a0,a0,-1992 # 80009050 <CONSOLE_STATUS+0x40>
    80004820:	00001097          	auipc	ra,0x1
    80004824:	bd8080e7          	jalr	-1064(ra) # 800053f8 <_Z11printStringPKc>
    80004828:	00000613          	li	a2,0
    8000482c:	00a00593          	li	a1,10
    80004830:	0009051b          	sext.w	a0,s2
    80004834:	00001097          	auipc	ra,0x1
    80004838:	d74080e7          	jalr	-652(ra) # 800055a8 <_Z8printIntiii>
    8000483c:	00005517          	auipc	a0,0x5
    80004840:	d0c50513          	addi	a0,a0,-756 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80004844:	00001097          	auipc	ra,0x1
    80004848:	bb4080e7          	jalr	-1100(ra) # 800053f8 <_Z11printStringPKc>
    8000484c:	0400006f          	j	8000488c <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80004850:	00004517          	auipc	a0,0x4
    80004854:	7e050513          	addi	a0,a0,2016 # 80009030 <CONSOLE_STATUS+0x20>
    80004858:	00001097          	auipc	ra,0x1
    8000485c:	ba0080e7          	jalr	-1120(ra) # 800053f8 <_Z11printStringPKc>
    80004860:	00000613          	li	a2,0
    80004864:	00a00593          	li	a1,10
    80004868:	00048513          	mv	a0,s1
    8000486c:	00001097          	auipc	ra,0x1
    80004870:	d3c080e7          	jalr	-708(ra) # 800055a8 <_Z8printIntiii>
    80004874:	00005517          	auipc	a0,0x5
    80004878:	cd450513          	addi	a0,a0,-812 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    8000487c:	00001097          	auipc	ra,0x1
    80004880:	b7c080e7          	jalr	-1156(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80004884:	0014849b          	addiw	s1,s1,1
    80004888:	0ff4f493          	andi	s1,s1,255
    8000488c:	00500793          	li	a5,5
    80004890:	fc97f0e3          	bgeu	a5,s1,80004850 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    80004894:	00005517          	auipc	a0,0x5
    80004898:	aac50513          	addi	a0,a0,-1364 # 80009340 <_ZZ13kprintIntegermE6digits+0x100>
    8000489c:	00001097          	auipc	ra,0x1
    800048a0:	b5c080e7          	jalr	-1188(ra) # 800053f8 <_Z11printStringPKc>
    finishedC = true;
    800048a4:	00100793          	li	a5,1
    800048a8:	00007717          	auipc	a4,0x7
    800048ac:	0cf704a3          	sb	a5,201(a4) # 8000b971 <_ZL9finishedC>
    thread_dispatch();
    800048b0:	ffffd097          	auipc	ra,0xffffd
    800048b4:	9c8080e7          	jalr	-1592(ra) # 80001278 <_Z15thread_dispatchv>
}
    800048b8:	01813083          	ld	ra,24(sp)
    800048bc:	01013403          	ld	s0,16(sp)
    800048c0:	00813483          	ld	s1,8(sp)
    800048c4:	00013903          	ld	s2,0(sp)
    800048c8:	02010113          	addi	sp,sp,32
    800048cc:	00008067          	ret

00000000800048d0 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    800048d0:	fe010113          	addi	sp,sp,-32
    800048d4:	00113c23          	sd	ra,24(sp)
    800048d8:	00813823          	sd	s0,16(sp)
    800048dc:	00913423          	sd	s1,8(sp)
    800048e0:	01213023          	sd	s2,0(sp)
    800048e4:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    800048e8:	00000913          	li	s2,0
    800048ec:	0380006f          	j	80004924 <_ZL11workerBodyBPv+0x54>
            thread_dispatch();
    800048f0:	ffffd097          	auipc	ra,0xffffd
    800048f4:	988080e7          	jalr	-1656(ra) # 80001278 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800048f8:	00148493          	addi	s1,s1,1
    800048fc:	000027b7          	lui	a5,0x2
    80004900:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004904:	0097ee63          	bltu	a5,s1,80004920 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004908:	00000713          	li	a4,0
    8000490c:	000077b7          	lui	a5,0x7
    80004910:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004914:	fce7eee3          	bltu	a5,a4,800048f0 <_ZL11workerBodyBPv+0x20>
    80004918:	00170713          	addi	a4,a4,1
    8000491c:	ff1ff06f          	j	8000490c <_ZL11workerBodyBPv+0x3c>
    for (uint64 i = 0; i < 16; i++) {
    80004920:	00190913          	addi	s2,s2,1
    80004924:	00f00793          	li	a5,15
    80004928:	0527e063          	bltu	a5,s2,80004968 <_ZL11workerBodyBPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    8000492c:	00004517          	auipc	a0,0x4
    80004930:	6fc50513          	addi	a0,a0,1788 # 80009028 <CONSOLE_STATUS+0x18>
    80004934:	00001097          	auipc	ra,0x1
    80004938:	ac4080e7          	jalr	-1340(ra) # 800053f8 <_Z11printStringPKc>
    8000493c:	00000613          	li	a2,0
    80004940:	00a00593          	li	a1,10
    80004944:	0009051b          	sext.w	a0,s2
    80004948:	00001097          	auipc	ra,0x1
    8000494c:	c60080e7          	jalr	-928(ra) # 800055a8 <_Z8printIntiii>
    80004950:	00005517          	auipc	a0,0x5
    80004954:	bf850513          	addi	a0,a0,-1032 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80004958:	00001097          	auipc	ra,0x1
    8000495c:	aa0080e7          	jalr	-1376(ra) # 800053f8 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004960:	00000493          	li	s1,0
    80004964:	f99ff06f          	j	800048fc <_ZL11workerBodyBPv+0x2c>
    printString("B finished!\n");
    80004968:	00005517          	auipc	a0,0x5
    8000496c:	9e850513          	addi	a0,a0,-1560 # 80009350 <_ZZ13kprintIntegermE6digits+0x110>
    80004970:	00001097          	auipc	ra,0x1
    80004974:	a88080e7          	jalr	-1400(ra) # 800053f8 <_Z11printStringPKc>
    finishedB = true;
    80004978:	00100793          	li	a5,1
    8000497c:	00007717          	auipc	a4,0x7
    80004980:	fef70b23          	sb	a5,-10(a4) # 8000b972 <_ZL9finishedB>
    thread_dispatch();
    80004984:	ffffd097          	auipc	ra,0xffffd
    80004988:	8f4080e7          	jalr	-1804(ra) # 80001278 <_Z15thread_dispatchv>
}
    8000498c:	01813083          	ld	ra,24(sp)
    80004990:	01013403          	ld	s0,16(sp)
    80004994:	00813483          	ld	s1,8(sp)
    80004998:	00013903          	ld	s2,0(sp)
    8000499c:	02010113          	addi	sp,sp,32
    800049a0:	00008067          	ret

00000000800049a4 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    800049a4:	fe010113          	addi	sp,sp,-32
    800049a8:	00113c23          	sd	ra,24(sp)
    800049ac:	00813823          	sd	s0,16(sp)
    800049b0:	00913423          	sd	s1,8(sp)
    800049b4:	01213023          	sd	s2,0(sp)
    800049b8:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    800049bc:	00000913          	li	s2,0
    800049c0:	0380006f          	j	800049f8 <_ZL11workerBodyAPv+0x54>
            thread_dispatch();
    800049c4:	ffffd097          	auipc	ra,0xffffd
    800049c8:	8b4080e7          	jalr	-1868(ra) # 80001278 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800049cc:	00148493          	addi	s1,s1,1
    800049d0:	000027b7          	lui	a5,0x2
    800049d4:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800049d8:	0097ee63          	bltu	a5,s1,800049f4 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800049dc:	00000713          	li	a4,0
    800049e0:	000077b7          	lui	a5,0x7
    800049e4:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800049e8:	fce7eee3          	bltu	a5,a4,800049c4 <_ZL11workerBodyAPv+0x20>
    800049ec:	00170713          	addi	a4,a4,1
    800049f0:	ff1ff06f          	j	800049e0 <_ZL11workerBodyAPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    800049f4:	00190913          	addi	s2,s2,1
    800049f8:	00900793          	li	a5,9
    800049fc:	0527e063          	bltu	a5,s2,80004a3c <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80004a00:	00004517          	auipc	a0,0x4
    80004a04:	62050513          	addi	a0,a0,1568 # 80009020 <CONSOLE_STATUS+0x10>
    80004a08:	00001097          	auipc	ra,0x1
    80004a0c:	9f0080e7          	jalr	-1552(ra) # 800053f8 <_Z11printStringPKc>
    80004a10:	00000613          	li	a2,0
    80004a14:	00a00593          	li	a1,10
    80004a18:	0009051b          	sext.w	a0,s2
    80004a1c:	00001097          	auipc	ra,0x1
    80004a20:	b8c080e7          	jalr	-1140(ra) # 800055a8 <_Z8printIntiii>
    80004a24:	00005517          	auipc	a0,0x5
    80004a28:	b2450513          	addi	a0,a0,-1244 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80004a2c:	00001097          	auipc	ra,0x1
    80004a30:	9cc080e7          	jalr	-1588(ra) # 800053f8 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004a34:	00000493          	li	s1,0
    80004a38:	f99ff06f          	j	800049d0 <_ZL11workerBodyAPv+0x2c>
    printString("A finished!\n");
    80004a3c:	00005517          	auipc	a0,0x5
    80004a40:	90450513          	addi	a0,a0,-1788 # 80009340 <_ZZ13kprintIntegermE6digits+0x100>
    80004a44:	00001097          	auipc	ra,0x1
    80004a48:	9b4080e7          	jalr	-1612(ra) # 800053f8 <_Z11printStringPKc>
    finishedA = true;
    80004a4c:	00100793          	li	a5,1
    80004a50:	00007717          	auipc	a4,0x7
    80004a54:	f2f701a3          	sb	a5,-221(a4) # 8000b973 <_ZL9finishedA>
}
    80004a58:	01813083          	ld	ra,24(sp)
    80004a5c:	01013403          	ld	s0,16(sp)
    80004a60:	00813483          	ld	s1,8(sp)
    80004a64:	00013903          	ld	s2,0(sp)
    80004a68:	02010113          	addi	sp,sp,32
    80004a6c:	00008067          	ret

0000000080004a70 <_Z18Threads_C_API_testv>:


void Threads_C_API_test() {
    80004a70:	fd010113          	addi	sp,sp,-48
    80004a74:	02113423          	sd	ra,40(sp)
    80004a78:	02813023          	sd	s0,32(sp)
    80004a7c:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    80004a80:	00000613          	li	a2,0
    80004a84:	00000597          	auipc	a1,0x0
    80004a88:	f2058593          	addi	a1,a1,-224 # 800049a4 <_ZL11workerBodyAPv>
    80004a8c:	fd040513          	addi	a0,s0,-48
    80004a90:	ffffc097          	auipc	ra,0xffffc
    80004a94:	764080e7          	jalr	1892(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80004a98:	00005517          	auipc	a0,0x5
    80004a9c:	8f850513          	addi	a0,a0,-1800 # 80009390 <_ZZ13kprintIntegermE6digits+0x150>
    80004aa0:	00001097          	auipc	ra,0x1
    80004aa4:	958080e7          	jalr	-1704(ra) # 800053f8 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80004aa8:	00000613          	li	a2,0
    80004aac:	00000597          	auipc	a1,0x0
    80004ab0:	e2458593          	addi	a1,a1,-476 # 800048d0 <_ZL11workerBodyBPv>
    80004ab4:	fd840513          	addi	a0,s0,-40
    80004ab8:	ffffc097          	auipc	ra,0xffffc
    80004abc:	73c080e7          	jalr	1852(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80004ac0:	00005517          	auipc	a0,0x5
    80004ac4:	8e850513          	addi	a0,a0,-1816 # 800093a8 <_ZZ13kprintIntegermE6digits+0x168>
    80004ac8:	00001097          	auipc	ra,0x1
    80004acc:	930080e7          	jalr	-1744(ra) # 800053f8 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80004ad0:	00000613          	li	a2,0
    80004ad4:	00000597          	auipc	a1,0x0
    80004ad8:	c7c58593          	addi	a1,a1,-900 # 80004750 <_ZL11workerBodyCPv>
    80004adc:	fe040513          	addi	a0,s0,-32
    80004ae0:	ffffc097          	auipc	ra,0xffffc
    80004ae4:	714080e7          	jalr	1812(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80004ae8:	00005517          	auipc	a0,0x5
    80004aec:	8d850513          	addi	a0,a0,-1832 # 800093c0 <_ZZ13kprintIntegermE6digits+0x180>
    80004af0:	00001097          	auipc	ra,0x1
    80004af4:	908080e7          	jalr	-1784(ra) # 800053f8 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80004af8:	00000613          	li	a2,0
    80004afc:	00000597          	auipc	a1,0x0
    80004b00:	b0c58593          	addi	a1,a1,-1268 # 80004608 <_ZL11workerBodyDPv>
    80004b04:	fe840513          	addi	a0,s0,-24
    80004b08:	ffffc097          	auipc	ra,0xffffc
    80004b0c:	6ec080e7          	jalr	1772(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80004b10:	00005517          	auipc	a0,0x5
    80004b14:	8c850513          	addi	a0,a0,-1848 # 800093d8 <_ZZ13kprintIntegermE6digits+0x198>
    80004b18:	00001097          	auipc	ra,0x1
    80004b1c:	8e0080e7          	jalr	-1824(ra) # 800053f8 <_Z11printStringPKc>
    80004b20:	00c0006f          	j	80004b2c <_Z18Threads_C_API_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80004b24:	ffffc097          	auipc	ra,0xffffc
    80004b28:	754080e7          	jalr	1876(ra) # 80001278 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80004b2c:	00007797          	auipc	a5,0x7
    80004b30:	e477c783          	lbu	a5,-441(a5) # 8000b973 <_ZL9finishedA>
    80004b34:	fe0788e3          	beqz	a5,80004b24 <_Z18Threads_C_API_testv+0xb4>
    80004b38:	00007797          	auipc	a5,0x7
    80004b3c:	e3a7c783          	lbu	a5,-454(a5) # 8000b972 <_ZL9finishedB>
    80004b40:	fe0782e3          	beqz	a5,80004b24 <_Z18Threads_C_API_testv+0xb4>
    80004b44:	00007797          	auipc	a5,0x7
    80004b48:	e2d7c783          	lbu	a5,-467(a5) # 8000b971 <_ZL9finishedC>
    80004b4c:	fc078ce3          	beqz	a5,80004b24 <_Z18Threads_C_API_testv+0xb4>
    80004b50:	00007797          	auipc	a5,0x7
    80004b54:	e207c783          	lbu	a5,-480(a5) # 8000b970 <_ZL9finishedD>
    80004b58:	fc0786e3          	beqz	a5,80004b24 <_Z18Threads_C_API_testv+0xb4>
    }

}
    80004b5c:	02813083          	ld	ra,40(sp)
    80004b60:	02013403          	ld	s0,32(sp)
    80004b64:	03010113          	addi	sp,sp,48
    80004b68:	00008067          	ret

0000000080004b6c <_ZN16ProducerKeyboard16producerKeyboardEPv>:
    void run() override {
        producerKeyboard(td);
    }
};

void ProducerKeyboard::producerKeyboard(void *arg) {
    80004b6c:	fd010113          	addi	sp,sp,-48
    80004b70:	02113423          	sd	ra,40(sp)
    80004b74:	02813023          	sd	s0,32(sp)
    80004b78:	00913c23          	sd	s1,24(sp)
    80004b7c:	01213823          	sd	s2,16(sp)
    80004b80:	01313423          	sd	s3,8(sp)
    80004b84:	03010413          	addi	s0,sp,48
    80004b88:	00050993          	mv	s3,a0
    80004b8c:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int key;
    int i = 0;
    80004b90:	00000913          	li	s2,0
    80004b94:	00c0006f          	j	80004ba0 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x34>
    while ((key = getc()) != 0x1b) {
        data->buffer->put(key);
        i++;

        if (i % (10 * data->id) == 0) {
            Thread::dispatch();
    80004b98:	ffffd097          	auipc	ra,0xffffd
    80004b9c:	574080e7          	jalr	1396(ra) # 8000210c <_ZN6Thread8dispatchEv>
    while ((key = getc()) != 0x1b) {
    80004ba0:	ffffd097          	auipc	ra,0xffffd
    80004ba4:	8a0080e7          	jalr	-1888(ra) # 80001440 <_Z4getcv>
    80004ba8:	0005059b          	sext.w	a1,a0
    80004bac:	01b00793          	li	a5,27
    80004bb0:	02f58a63          	beq	a1,a5,80004be4 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x78>
        data->buffer->put(key);
    80004bb4:	0084b503          	ld	a0,8(s1)
    80004bb8:	00001097          	auipc	ra,0x1
    80004bbc:	c64080e7          	jalr	-924(ra) # 8000581c <_ZN9BufferCPP3putEi>
        i++;
    80004bc0:	0019071b          	addiw	a4,s2,1
    80004bc4:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80004bc8:	0004a683          	lw	a3,0(s1)
    80004bcc:	0026979b          	slliw	a5,a3,0x2
    80004bd0:	00d787bb          	addw	a5,a5,a3
    80004bd4:	0017979b          	slliw	a5,a5,0x1
    80004bd8:	02f767bb          	remw	a5,a4,a5
    80004bdc:	fc0792e3          	bnez	a5,80004ba0 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x34>
    80004be0:	fb9ff06f          	j	80004b98 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x2c>
        }
    }

    threadEnd = 1;
    80004be4:	00100793          	li	a5,1
    80004be8:	00007717          	auipc	a4,0x7
    80004bec:	d8f72823          	sw	a5,-624(a4) # 8000b978 <_ZL9threadEnd>
    td->buffer->put('!');
    80004bf0:	0209b783          	ld	a5,32(s3)
    80004bf4:	02100593          	li	a1,33
    80004bf8:	0087b503          	ld	a0,8(a5)
    80004bfc:	00001097          	auipc	ra,0x1
    80004c00:	c20080e7          	jalr	-992(ra) # 8000581c <_ZN9BufferCPP3putEi>

    data->wait->signal();
    80004c04:	0104b503          	ld	a0,16(s1)
    80004c08:	ffffd097          	auipc	ra,0xffffd
    80004c0c:	5e4080e7          	jalr	1508(ra) # 800021ec <_ZN9Semaphore6signalEv>
}
    80004c10:	02813083          	ld	ra,40(sp)
    80004c14:	02013403          	ld	s0,32(sp)
    80004c18:	01813483          	ld	s1,24(sp)
    80004c1c:	01013903          	ld	s2,16(sp)
    80004c20:	00813983          	ld	s3,8(sp)
    80004c24:	03010113          	addi	sp,sp,48
    80004c28:	00008067          	ret

0000000080004c2c <_ZN12ProducerSync8producerEPv>:
    void run() override {
        producer(td);
    }
};

void ProducerSync::producer(void *arg) {
    80004c2c:	fe010113          	addi	sp,sp,-32
    80004c30:	00113c23          	sd	ra,24(sp)
    80004c34:	00813823          	sd	s0,16(sp)
    80004c38:	00913423          	sd	s1,8(sp)
    80004c3c:	01213023          	sd	s2,0(sp)
    80004c40:	02010413          	addi	s0,sp,32
    80004c44:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80004c48:	00000913          	li	s2,0
    80004c4c:	00c0006f          	j	80004c58 <_ZN12ProducerSync8producerEPv+0x2c>
    while (!threadEnd) {
        data->buffer->put(data->id + '0');
        i++;

        if (i % (10 * data->id) == 0) {
            Thread::dispatch();
    80004c50:	ffffd097          	auipc	ra,0xffffd
    80004c54:	4bc080e7          	jalr	1212(ra) # 8000210c <_ZN6Thread8dispatchEv>
    while (!threadEnd) {
    80004c58:	00007797          	auipc	a5,0x7
    80004c5c:	d207a783          	lw	a5,-736(a5) # 8000b978 <_ZL9threadEnd>
    80004c60:	02079e63          	bnez	a5,80004c9c <_ZN12ProducerSync8producerEPv+0x70>
        data->buffer->put(data->id + '0');
    80004c64:	0004a583          	lw	a1,0(s1)
    80004c68:	0305859b          	addiw	a1,a1,48
    80004c6c:	0084b503          	ld	a0,8(s1)
    80004c70:	00001097          	auipc	ra,0x1
    80004c74:	bac080e7          	jalr	-1108(ra) # 8000581c <_ZN9BufferCPP3putEi>
        i++;
    80004c78:	0019071b          	addiw	a4,s2,1
    80004c7c:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80004c80:	0004a683          	lw	a3,0(s1)
    80004c84:	0026979b          	slliw	a5,a3,0x2
    80004c88:	00d787bb          	addw	a5,a5,a3
    80004c8c:	0017979b          	slliw	a5,a5,0x1
    80004c90:	02f767bb          	remw	a5,a4,a5
    80004c94:	fc0792e3          	bnez	a5,80004c58 <_ZN12ProducerSync8producerEPv+0x2c>
    80004c98:	fb9ff06f          	j	80004c50 <_ZN12ProducerSync8producerEPv+0x24>
        }
    }

    data->wait->signal();
    80004c9c:	0104b503          	ld	a0,16(s1)
    80004ca0:	ffffd097          	auipc	ra,0xffffd
    80004ca4:	54c080e7          	jalr	1356(ra) # 800021ec <_ZN9Semaphore6signalEv>
}
    80004ca8:	01813083          	ld	ra,24(sp)
    80004cac:	01013403          	ld	s0,16(sp)
    80004cb0:	00813483          	ld	s1,8(sp)
    80004cb4:	00013903          	ld	s2,0(sp)
    80004cb8:	02010113          	addi	sp,sp,32
    80004cbc:	00008067          	ret

0000000080004cc0 <_ZN12ConsumerSync8consumerEPv>:
    void run() override {
        consumer(td);
    }
};

void ConsumerSync::consumer(void *arg) {
    80004cc0:	fd010113          	addi	sp,sp,-48
    80004cc4:	02113423          	sd	ra,40(sp)
    80004cc8:	02813023          	sd	s0,32(sp)
    80004ccc:	00913c23          	sd	s1,24(sp)
    80004cd0:	01213823          	sd	s2,16(sp)
    80004cd4:	01313423          	sd	s3,8(sp)
    80004cd8:	01413023          	sd	s4,0(sp)
    80004cdc:	03010413          	addi	s0,sp,48
    80004ce0:	00050993          	mv	s3,a0
    80004ce4:	00058913          	mv	s2,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80004ce8:	00000a13          	li	s4,0
    80004cec:	01c0006f          	j	80004d08 <_ZN12ConsumerSync8consumerEPv+0x48>
        i++;

        putc(key);

        if (i % (5 * data->id) == 0) {
            Thread::dispatch();
    80004cf0:	ffffd097          	auipc	ra,0xffffd
    80004cf4:	41c080e7          	jalr	1052(ra) # 8000210c <_ZN6Thread8dispatchEv>
    80004cf8:	0500006f          	j	80004d48 <_ZN12ConsumerSync8consumerEPv+0x88>
        }

        if (i % 80 == 0) {
            putc('\n');
    80004cfc:	00a00513          	li	a0,10
    80004d00:	ffffc097          	auipc	ra,0xffffc
    80004d04:	77c080e7          	jalr	1916(ra) # 8000147c <_Z4putcc>
    while (!threadEnd) {
    80004d08:	00007797          	auipc	a5,0x7
    80004d0c:	c707a783          	lw	a5,-912(a5) # 8000b978 <_ZL9threadEnd>
    80004d10:	06079263          	bnez	a5,80004d74 <_ZN12ConsumerSync8consumerEPv+0xb4>
        int key = data->buffer->get();
    80004d14:	00893503          	ld	a0,8(s2)
    80004d18:	00001097          	auipc	ra,0x1
    80004d1c:	b94080e7          	jalr	-1132(ra) # 800058ac <_ZN9BufferCPP3getEv>
        i++;
    80004d20:	001a049b          	addiw	s1,s4,1
    80004d24:	00048a1b          	sext.w	s4,s1
        putc(key);
    80004d28:	0ff57513          	andi	a0,a0,255
    80004d2c:	ffffc097          	auipc	ra,0xffffc
    80004d30:	750080e7          	jalr	1872(ra) # 8000147c <_Z4putcc>
        if (i % (5 * data->id) == 0) {
    80004d34:	00092703          	lw	a4,0(s2)
    80004d38:	0027179b          	slliw	a5,a4,0x2
    80004d3c:	00e787bb          	addw	a5,a5,a4
    80004d40:	02f4e7bb          	remw	a5,s1,a5
    80004d44:	fa0786e3          	beqz	a5,80004cf0 <_ZN12ConsumerSync8consumerEPv+0x30>
        if (i % 80 == 0) {
    80004d48:	05000793          	li	a5,80
    80004d4c:	02f4e4bb          	remw	s1,s1,a5
    80004d50:	fa049ce3          	bnez	s1,80004d08 <_ZN12ConsumerSync8consumerEPv+0x48>
    80004d54:	fa9ff06f          	j	80004cfc <_ZN12ConsumerSync8consumerEPv+0x3c>
        }
    }


    while (td->buffer->getCnt() > 0) {
        int key = td->buffer->get();
    80004d58:	0209b783          	ld	a5,32(s3)
    80004d5c:	0087b503          	ld	a0,8(a5)
    80004d60:	00001097          	auipc	ra,0x1
    80004d64:	b4c080e7          	jalr	-1204(ra) # 800058ac <_ZN9BufferCPP3getEv>
        Console::putc(key);
    80004d68:	0ff57513          	andi	a0,a0,255
    80004d6c:	ffffd097          	auipc	ra,0xffffd
    80004d70:	544080e7          	jalr	1348(ra) # 800022b0 <_ZN7Console4putcEc>
    while (td->buffer->getCnt() > 0) {
    80004d74:	0209b783          	ld	a5,32(s3)
    80004d78:	0087b503          	ld	a0,8(a5)
    80004d7c:	00001097          	auipc	ra,0x1
    80004d80:	bbc080e7          	jalr	-1092(ra) # 80005938 <_ZN9BufferCPP6getCntEv>
    80004d84:	fca04ae3          	bgtz	a0,80004d58 <_ZN12ConsumerSync8consumerEPv+0x98>
    }

    data->wait->signal();
    80004d88:	01093503          	ld	a0,16(s2)
    80004d8c:	ffffd097          	auipc	ra,0xffffd
    80004d90:	460080e7          	jalr	1120(ra) # 800021ec <_ZN9Semaphore6signalEv>
}
    80004d94:	02813083          	ld	ra,40(sp)
    80004d98:	02013403          	ld	s0,32(sp)
    80004d9c:	01813483          	ld	s1,24(sp)
    80004da0:	01013903          	ld	s2,16(sp)
    80004da4:	00813983          	ld	s3,8(sp)
    80004da8:	00013a03          	ld	s4,0(sp)
    80004dac:	03010113          	addi	sp,sp,48
    80004db0:	00008067          	ret

0000000080004db4 <_Z29producerConsumer_CPP_Sync_APIv>:

void producerConsumer_CPP_Sync_API() {
    80004db4:	f8010113          	addi	sp,sp,-128
    80004db8:	06113c23          	sd	ra,120(sp)
    80004dbc:	06813823          	sd	s0,112(sp)
    80004dc0:	06913423          	sd	s1,104(sp)
    80004dc4:	07213023          	sd	s2,96(sp)
    80004dc8:	05313c23          	sd	s3,88(sp)
    80004dcc:	05413823          	sd	s4,80(sp)
    80004dd0:	05513423          	sd	s5,72(sp)
    80004dd4:	05613023          	sd	s6,64(sp)
    80004dd8:	03713c23          	sd	s7,56(sp)
    80004ddc:	03813823          	sd	s8,48(sp)
    80004de0:	03913423          	sd	s9,40(sp)
    80004de4:	08010413          	addi	s0,sp,128
    for (int i = 0; i < threadNum; i++) {
        delete threads[i];
    }
    delete consumerThread;
    delete waitForAll;
    delete buffer;
    80004de8:	00010b93          	mv	s7,sp
    printString("Unesite broj proizvodjaca?\n");
    80004dec:	00004517          	auipc	a0,0x4
    80004df0:	46c50513          	addi	a0,a0,1132 # 80009258 <_ZZ13kprintIntegermE6digits+0x18>
    80004df4:	00000097          	auipc	ra,0x0
    80004df8:	604080e7          	jalr	1540(ra) # 800053f8 <_Z11printStringPKc>
    getString(input, 30);
    80004dfc:	01e00593          	li	a1,30
    80004e00:	f8040493          	addi	s1,s0,-128
    80004e04:	00048513          	mv	a0,s1
    80004e08:	00000097          	auipc	ra,0x0
    80004e0c:	678080e7          	jalr	1656(ra) # 80005480 <_Z9getStringPci>
    threadNum = stringToInt(input);
    80004e10:	00048513          	mv	a0,s1
    80004e14:	00000097          	auipc	ra,0x0
    80004e18:	744080e7          	jalr	1860(ra) # 80005558 <_Z11stringToIntPKc>
    80004e1c:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80004e20:	00004517          	auipc	a0,0x4
    80004e24:	45850513          	addi	a0,a0,1112 # 80009278 <_ZZ13kprintIntegermE6digits+0x38>
    80004e28:	00000097          	auipc	ra,0x0
    80004e2c:	5d0080e7          	jalr	1488(ra) # 800053f8 <_Z11printStringPKc>
    getString(input, 30);
    80004e30:	01e00593          	li	a1,30
    80004e34:	00048513          	mv	a0,s1
    80004e38:	00000097          	auipc	ra,0x0
    80004e3c:	648080e7          	jalr	1608(ra) # 80005480 <_Z9getStringPci>
    n = stringToInt(input);
    80004e40:	00048513          	mv	a0,s1
    80004e44:	00000097          	auipc	ra,0x0
    80004e48:	714080e7          	jalr	1812(ra) # 80005558 <_Z11stringToIntPKc>
    80004e4c:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    80004e50:	00004517          	auipc	a0,0x4
    80004e54:	44850513          	addi	a0,a0,1096 # 80009298 <_ZZ13kprintIntegermE6digits+0x58>
    80004e58:	00000097          	auipc	ra,0x0
    80004e5c:	5a0080e7          	jalr	1440(ra) # 800053f8 <_Z11printStringPKc>
    80004e60:	00000613          	li	a2,0
    80004e64:	00a00593          	li	a1,10
    80004e68:	00090513          	mv	a0,s2
    80004e6c:	00000097          	auipc	ra,0x0
    80004e70:	73c080e7          	jalr	1852(ra) # 800055a8 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    80004e74:	00004517          	auipc	a0,0x4
    80004e78:	43c50513          	addi	a0,a0,1084 # 800092b0 <_ZZ13kprintIntegermE6digits+0x70>
    80004e7c:	00000097          	auipc	ra,0x0
    80004e80:	57c080e7          	jalr	1404(ra) # 800053f8 <_Z11printStringPKc>
    80004e84:	00000613          	li	a2,0
    80004e88:	00a00593          	li	a1,10
    80004e8c:	00048513          	mv	a0,s1
    80004e90:	00000097          	auipc	ra,0x0
    80004e94:	718080e7          	jalr	1816(ra) # 800055a8 <_Z8printIntiii>
    printString(".\n");
    80004e98:	00004517          	auipc	a0,0x4
    80004e9c:	43050513          	addi	a0,a0,1072 # 800092c8 <_ZZ13kprintIntegermE6digits+0x88>
    80004ea0:	00000097          	auipc	ra,0x0
    80004ea4:	558080e7          	jalr	1368(ra) # 800053f8 <_Z11printStringPKc>
    if(threadNum > n) {
    80004ea8:	0324c463          	blt	s1,s2,80004ed0 <_Z29producerConsumer_CPP_Sync_APIv+0x11c>
    } else if (threadNum < 1) {
    80004eac:	03205c63          	blez	s2,80004ee4 <_Z29producerConsumer_CPP_Sync_APIv+0x130>
    BufferCPP *buffer = new BufferCPP(n);
    80004eb0:	03800513          	li	a0,56
    80004eb4:	ffffd097          	auipc	ra,0xffffd
    80004eb8:	f48080e7          	jalr	-184(ra) # 80001dfc <_Znwm>
    80004ebc:	00050a93          	mv	s5,a0
    80004ec0:	00048593          	mv	a1,s1
    80004ec4:	00001097          	auipc	ra,0x1
    80004ec8:	804080e7          	jalr	-2044(ra) # 800056c8 <_ZN9BufferCPPC1Ei>
    80004ecc:	0300006f          	j	80004efc <_Z29producerConsumer_CPP_Sync_APIv+0x148>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80004ed0:	00004517          	auipc	a0,0x4
    80004ed4:	40050513          	addi	a0,a0,1024 # 800092d0 <_ZZ13kprintIntegermE6digits+0x90>
    80004ed8:	00000097          	auipc	ra,0x0
    80004edc:	520080e7          	jalr	1312(ra) # 800053f8 <_Z11printStringPKc>
        return;
    80004ee0:	0140006f          	j	80004ef4 <_Z29producerConsumer_CPP_Sync_APIv+0x140>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80004ee4:	00004517          	auipc	a0,0x4
    80004ee8:	42c50513          	addi	a0,a0,1068 # 80009310 <_ZZ13kprintIntegermE6digits+0xd0>
    80004eec:	00000097          	auipc	ra,0x0
    80004ef0:	50c080e7          	jalr	1292(ra) # 800053f8 <_Z11printStringPKc>
        return;
    80004ef4:	000b8113          	mv	sp,s7
    80004ef8:	2380006f          	j	80005130 <_Z29producerConsumer_CPP_Sync_APIv+0x37c>
    waitForAll = new Semaphore(0);
    80004efc:	01000513          	li	a0,16
    80004f00:	ffffd097          	auipc	ra,0xffffd
    80004f04:	efc080e7          	jalr	-260(ra) # 80001dfc <_Znwm>
    80004f08:	00050493          	mv	s1,a0
    80004f0c:	00000593          	li	a1,0
    80004f10:	ffffd097          	auipc	ra,0xffffd
    80004f14:	278080e7          	jalr	632(ra) # 80002188 <_ZN9SemaphoreC1Ej>
    80004f18:	00007797          	auipc	a5,0x7
    80004f1c:	a697b423          	sd	s1,-1432(a5) # 8000b980 <_ZL10waitForAll>
    Thread* threads[threadNum];
    80004f20:	00391793          	slli	a5,s2,0x3
    80004f24:	00f78793          	addi	a5,a5,15
    80004f28:	ff07f793          	andi	a5,a5,-16
    80004f2c:	40f10133          	sub	sp,sp,a5
    80004f30:	00010993          	mv	s3,sp
    struct thread_data data[threadNum + 1];
    80004f34:	0019071b          	addiw	a4,s2,1
    80004f38:	00171793          	slli	a5,a4,0x1
    80004f3c:	00e787b3          	add	a5,a5,a4
    80004f40:	00379793          	slli	a5,a5,0x3
    80004f44:	00f78793          	addi	a5,a5,15
    80004f48:	ff07f793          	andi	a5,a5,-16
    80004f4c:	40f10133          	sub	sp,sp,a5
    80004f50:	00010a13          	mv	s4,sp
    data[threadNum].id = threadNum;
    80004f54:	00191c13          	slli	s8,s2,0x1
    80004f58:	012c07b3          	add	a5,s8,s2
    80004f5c:	00379793          	slli	a5,a5,0x3
    80004f60:	00fa07b3          	add	a5,s4,a5
    80004f64:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    80004f68:	0157b423          	sd	s5,8(a5)
    data[threadNum].wait = waitForAll;
    80004f6c:	0097b823          	sd	s1,16(a5)
    consumerThread = new ConsumerSync(data+threadNum);
    80004f70:	02800513          	li	a0,40
    80004f74:	ffffd097          	auipc	ra,0xffffd
    80004f78:	e88080e7          	jalr	-376(ra) # 80001dfc <_Znwm>
    80004f7c:	00050b13          	mv	s6,a0
    80004f80:	012c0c33          	add	s8,s8,s2
    80004f84:	003c1c13          	slli	s8,s8,0x3
    80004f88:	018a0c33          	add	s8,s4,s8
    ConsumerSync(thread_data* _td):Thread(), td(_td) {}
    80004f8c:	ffffd097          	auipc	ra,0xffffd
    80004f90:	080080e7          	jalr	128(ra) # 8000200c <_ZN6ThreadC1Ev>
    80004f94:	00007797          	auipc	a5,0x7
    80004f98:	8a478793          	addi	a5,a5,-1884 # 8000b838 <_ZTV12ConsumerSync+0x10>
    80004f9c:	00fb3023          	sd	a5,0(s6)
    80004fa0:	038b3023          	sd	s8,32(s6)
    consumerThread->start();
    80004fa4:	000b0513          	mv	a0,s6
    80004fa8:	ffffd097          	auipc	ra,0xffffd
    80004fac:	09c080e7          	jalr	156(ra) # 80002044 <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    80004fb0:	00000493          	li	s1,0
    80004fb4:	0380006f          	j	80004fec <_Z29producerConsumer_CPP_Sync_APIv+0x238>
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    80004fb8:	00007797          	auipc	a5,0x7
    80004fbc:	85878793          	addi	a5,a5,-1960 # 8000b810 <_ZTV12ProducerSync+0x10>
    80004fc0:	00fcb023          	sd	a5,0(s9)
    80004fc4:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerSync(data+i);
    80004fc8:	00349793          	slli	a5,s1,0x3
    80004fcc:	00f987b3          	add	a5,s3,a5
    80004fd0:	0197b023          	sd	s9,0(a5)
        threads[i]->start();
    80004fd4:	00349793          	slli	a5,s1,0x3
    80004fd8:	00f987b3          	add	a5,s3,a5
    80004fdc:	0007b503          	ld	a0,0(a5)
    80004fe0:	ffffd097          	auipc	ra,0xffffd
    80004fe4:	064080e7          	jalr	100(ra) # 80002044 <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    80004fe8:	0014849b          	addiw	s1,s1,1
    80004fec:	0b24d063          	bge	s1,s2,8000508c <_Z29producerConsumer_CPP_Sync_APIv+0x2d8>
        data[i].id = i;
    80004ff0:	00149793          	slli	a5,s1,0x1
    80004ff4:	009787b3          	add	a5,a5,s1
    80004ff8:	00379793          	slli	a5,a5,0x3
    80004ffc:	00fa07b3          	add	a5,s4,a5
    80005000:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    80005004:	0157b423          	sd	s5,8(a5)
        data[i].wait = waitForAll;
    80005008:	00007717          	auipc	a4,0x7
    8000500c:	97873703          	ld	a4,-1672(a4) # 8000b980 <_ZL10waitForAll>
    80005010:	00e7b823          	sd	a4,16(a5)
        if(i>0) {
    80005014:	02905863          	blez	s1,80005044 <_Z29producerConsumer_CPP_Sync_APIv+0x290>
            threads[i] = new ProducerSync(data+i);
    80005018:	02800513          	li	a0,40
    8000501c:	ffffd097          	auipc	ra,0xffffd
    80005020:	de0080e7          	jalr	-544(ra) # 80001dfc <_Znwm>
    80005024:	00050c93          	mv	s9,a0
    80005028:	00149c13          	slli	s8,s1,0x1
    8000502c:	009c0c33          	add	s8,s8,s1
    80005030:	003c1c13          	slli	s8,s8,0x3
    80005034:	018a0c33          	add	s8,s4,s8
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    80005038:	ffffd097          	auipc	ra,0xffffd
    8000503c:	fd4080e7          	jalr	-44(ra) # 8000200c <_ZN6ThreadC1Ev>
    80005040:	f79ff06f          	j	80004fb8 <_Z29producerConsumer_CPP_Sync_APIv+0x204>
            threads[i] = new ProducerKeyboard(data+i);
    80005044:	02800513          	li	a0,40
    80005048:	ffffd097          	auipc	ra,0xffffd
    8000504c:	db4080e7          	jalr	-588(ra) # 80001dfc <_Znwm>
    80005050:	00050c93          	mv	s9,a0
    80005054:	00149c13          	slli	s8,s1,0x1
    80005058:	009c0c33          	add	s8,s8,s1
    8000505c:	003c1c13          	slli	s8,s8,0x3
    80005060:	018a0c33          	add	s8,s4,s8
    ProducerKeyboard(thread_data* _td):Thread(), td(_td) {}
    80005064:	ffffd097          	auipc	ra,0xffffd
    80005068:	fa8080e7          	jalr	-88(ra) # 8000200c <_ZN6ThreadC1Ev>
    8000506c:	00006797          	auipc	a5,0x6
    80005070:	77c78793          	addi	a5,a5,1916 # 8000b7e8 <_ZTV16ProducerKeyboard+0x10>
    80005074:	00fcb023          	sd	a5,0(s9)
    80005078:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerKeyboard(data+i);
    8000507c:	00349793          	slli	a5,s1,0x3
    80005080:	00f987b3          	add	a5,s3,a5
    80005084:	0197b023          	sd	s9,0(a5)
    80005088:	f4dff06f          	j	80004fd4 <_Z29producerConsumer_CPP_Sync_APIv+0x220>
    Thread::dispatch();
    8000508c:	ffffd097          	auipc	ra,0xffffd
    80005090:	080080e7          	jalr	128(ra) # 8000210c <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80005094:	00000493          	li	s1,0
    80005098:	00994e63          	blt	s2,s1,800050b4 <_Z29producerConsumer_CPP_Sync_APIv+0x300>
        waitForAll->wait();
    8000509c:	00007517          	auipc	a0,0x7
    800050a0:	8e453503          	ld	a0,-1820(a0) # 8000b980 <_ZL10waitForAll>
    800050a4:	ffffd097          	auipc	ra,0xffffd
    800050a8:	11c080e7          	jalr	284(ra) # 800021c0 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    800050ac:	0014849b          	addiw	s1,s1,1
    800050b0:	fe9ff06f          	j	80005098 <_Z29producerConsumer_CPP_Sync_APIv+0x2e4>
    for (int i = 0; i < threadNum; i++) {
    800050b4:	00000493          	li	s1,0
    800050b8:	0080006f          	j	800050c0 <_Z29producerConsumer_CPP_Sync_APIv+0x30c>
    800050bc:	0014849b          	addiw	s1,s1,1
    800050c0:	0324d263          	bge	s1,s2,800050e4 <_Z29producerConsumer_CPP_Sync_APIv+0x330>
        delete threads[i];
    800050c4:	00349793          	slli	a5,s1,0x3
    800050c8:	00f987b3          	add	a5,s3,a5
    800050cc:	0007b503          	ld	a0,0(a5)
    800050d0:	fe0506e3          	beqz	a0,800050bc <_Z29producerConsumer_CPP_Sync_APIv+0x308>
    800050d4:	00053783          	ld	a5,0(a0)
    800050d8:	0087b783          	ld	a5,8(a5)
    800050dc:	000780e7          	jalr	a5
    800050e0:	fddff06f          	j	800050bc <_Z29producerConsumer_CPP_Sync_APIv+0x308>
    delete consumerThread;
    800050e4:	000b0a63          	beqz	s6,800050f8 <_Z29producerConsumer_CPP_Sync_APIv+0x344>
    800050e8:	000b3783          	ld	a5,0(s6)
    800050ec:	0087b783          	ld	a5,8(a5)
    800050f0:	000b0513          	mv	a0,s6
    800050f4:	000780e7          	jalr	a5
    delete waitForAll;
    800050f8:	00007517          	auipc	a0,0x7
    800050fc:	88853503          	ld	a0,-1912(a0) # 8000b980 <_ZL10waitForAll>
    80005100:	00050863          	beqz	a0,80005110 <_Z29producerConsumer_CPP_Sync_APIv+0x35c>
    80005104:	00053783          	ld	a5,0(a0)
    80005108:	0087b783          	ld	a5,8(a5)
    8000510c:	000780e7          	jalr	a5
    delete buffer;
    80005110:	000a8e63          	beqz	s5,8000512c <_Z29producerConsumer_CPP_Sync_APIv+0x378>
    80005114:	000a8513          	mv	a0,s5
    80005118:	00001097          	auipc	ra,0x1
    8000511c:	8a8080e7          	jalr	-1880(ra) # 800059c0 <_ZN9BufferCPPD1Ev>
    80005120:	000a8513          	mv	a0,s5
    80005124:	ffffd097          	auipc	ra,0xffffd
    80005128:	d28080e7          	jalr	-728(ra) # 80001e4c <_ZdlPv>
    8000512c:	000b8113          	mv	sp,s7

}
    80005130:	f8040113          	addi	sp,s0,-128
    80005134:	07813083          	ld	ra,120(sp)
    80005138:	07013403          	ld	s0,112(sp)
    8000513c:	06813483          	ld	s1,104(sp)
    80005140:	06013903          	ld	s2,96(sp)
    80005144:	05813983          	ld	s3,88(sp)
    80005148:	05013a03          	ld	s4,80(sp)
    8000514c:	04813a83          	ld	s5,72(sp)
    80005150:	04013b03          	ld	s6,64(sp)
    80005154:	03813b83          	ld	s7,56(sp)
    80005158:	03013c03          	ld	s8,48(sp)
    8000515c:	02813c83          	ld	s9,40(sp)
    80005160:	08010113          	addi	sp,sp,128
    80005164:	00008067          	ret
    80005168:	00050493          	mv	s1,a0
    BufferCPP *buffer = new BufferCPP(n);
    8000516c:	000a8513          	mv	a0,s5
    80005170:	ffffd097          	auipc	ra,0xffffd
    80005174:	cdc080e7          	jalr	-804(ra) # 80001e4c <_ZdlPv>
    80005178:	00048513          	mv	a0,s1
    8000517c:	00008097          	auipc	ra,0x8
    80005180:	8ec080e7          	jalr	-1812(ra) # 8000ca68 <_Unwind_Resume>
    80005184:	00050913          	mv	s2,a0
    waitForAll = new Semaphore(0);
    80005188:	00048513          	mv	a0,s1
    8000518c:	ffffd097          	auipc	ra,0xffffd
    80005190:	cc0080e7          	jalr	-832(ra) # 80001e4c <_ZdlPv>
    80005194:	00090513          	mv	a0,s2
    80005198:	00008097          	auipc	ra,0x8
    8000519c:	8d0080e7          	jalr	-1840(ra) # 8000ca68 <_Unwind_Resume>
    800051a0:	00050493          	mv	s1,a0
    consumerThread = new ConsumerSync(data+threadNum);
    800051a4:	000b0513          	mv	a0,s6
    800051a8:	ffffd097          	auipc	ra,0xffffd
    800051ac:	ca4080e7          	jalr	-860(ra) # 80001e4c <_ZdlPv>
    800051b0:	00048513          	mv	a0,s1
    800051b4:	00008097          	auipc	ra,0x8
    800051b8:	8b4080e7          	jalr	-1868(ra) # 8000ca68 <_Unwind_Resume>
    800051bc:	00050493          	mv	s1,a0
            threads[i] = new ProducerSync(data+i);
    800051c0:	000c8513          	mv	a0,s9
    800051c4:	ffffd097          	auipc	ra,0xffffd
    800051c8:	c88080e7          	jalr	-888(ra) # 80001e4c <_ZdlPv>
    800051cc:	00048513          	mv	a0,s1
    800051d0:	00008097          	auipc	ra,0x8
    800051d4:	898080e7          	jalr	-1896(ra) # 8000ca68 <_Unwind_Resume>
    800051d8:	00050493          	mv	s1,a0
            threads[i] = new ProducerKeyboard(data+i);
    800051dc:	000c8513          	mv	a0,s9
    800051e0:	ffffd097          	auipc	ra,0xffffd
    800051e4:	c6c080e7          	jalr	-916(ra) # 80001e4c <_ZdlPv>
    800051e8:	00048513          	mv	a0,s1
    800051ec:	00008097          	auipc	ra,0x8
    800051f0:	87c080e7          	jalr	-1924(ra) # 8000ca68 <_Unwind_Resume>

00000000800051f4 <_ZN12ConsumerSyncD1Ev>:
class ConsumerSync:public Thread {
    800051f4:	ff010113          	addi	sp,sp,-16
    800051f8:	00113423          	sd	ra,8(sp)
    800051fc:	00813023          	sd	s0,0(sp)
    80005200:	01010413          	addi	s0,sp,16
    80005204:	00006797          	auipc	a5,0x6
    80005208:	63478793          	addi	a5,a5,1588 # 8000b838 <_ZTV12ConsumerSync+0x10>
    8000520c:	00f53023          	sd	a5,0(a0)
    80005210:	ffffd097          	auipc	ra,0xffffd
    80005214:	b28080e7          	jalr	-1240(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80005218:	00813083          	ld	ra,8(sp)
    8000521c:	00013403          	ld	s0,0(sp)
    80005220:	01010113          	addi	sp,sp,16
    80005224:	00008067          	ret

0000000080005228 <_ZN12ConsumerSyncD0Ev>:
    80005228:	fe010113          	addi	sp,sp,-32
    8000522c:	00113c23          	sd	ra,24(sp)
    80005230:	00813823          	sd	s0,16(sp)
    80005234:	00913423          	sd	s1,8(sp)
    80005238:	02010413          	addi	s0,sp,32
    8000523c:	00050493          	mv	s1,a0
    80005240:	00006797          	auipc	a5,0x6
    80005244:	5f878793          	addi	a5,a5,1528 # 8000b838 <_ZTV12ConsumerSync+0x10>
    80005248:	00f53023          	sd	a5,0(a0)
    8000524c:	ffffd097          	auipc	ra,0xffffd
    80005250:	aec080e7          	jalr	-1300(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80005254:	00048513          	mv	a0,s1
    80005258:	ffffd097          	auipc	ra,0xffffd
    8000525c:	bf4080e7          	jalr	-1036(ra) # 80001e4c <_ZdlPv>
    80005260:	01813083          	ld	ra,24(sp)
    80005264:	01013403          	ld	s0,16(sp)
    80005268:	00813483          	ld	s1,8(sp)
    8000526c:	02010113          	addi	sp,sp,32
    80005270:	00008067          	ret

0000000080005274 <_ZN12ProducerSyncD1Ev>:
class ProducerSync:public Thread {
    80005274:	ff010113          	addi	sp,sp,-16
    80005278:	00113423          	sd	ra,8(sp)
    8000527c:	00813023          	sd	s0,0(sp)
    80005280:	01010413          	addi	s0,sp,16
    80005284:	00006797          	auipc	a5,0x6
    80005288:	58c78793          	addi	a5,a5,1420 # 8000b810 <_ZTV12ProducerSync+0x10>
    8000528c:	00f53023          	sd	a5,0(a0)
    80005290:	ffffd097          	auipc	ra,0xffffd
    80005294:	aa8080e7          	jalr	-1368(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80005298:	00813083          	ld	ra,8(sp)
    8000529c:	00013403          	ld	s0,0(sp)
    800052a0:	01010113          	addi	sp,sp,16
    800052a4:	00008067          	ret

00000000800052a8 <_ZN12ProducerSyncD0Ev>:
    800052a8:	fe010113          	addi	sp,sp,-32
    800052ac:	00113c23          	sd	ra,24(sp)
    800052b0:	00813823          	sd	s0,16(sp)
    800052b4:	00913423          	sd	s1,8(sp)
    800052b8:	02010413          	addi	s0,sp,32
    800052bc:	00050493          	mv	s1,a0
    800052c0:	00006797          	auipc	a5,0x6
    800052c4:	55078793          	addi	a5,a5,1360 # 8000b810 <_ZTV12ProducerSync+0x10>
    800052c8:	00f53023          	sd	a5,0(a0)
    800052cc:	ffffd097          	auipc	ra,0xffffd
    800052d0:	a6c080e7          	jalr	-1428(ra) # 80001d38 <_ZN6ThreadD1Ev>
    800052d4:	00048513          	mv	a0,s1
    800052d8:	ffffd097          	auipc	ra,0xffffd
    800052dc:	b74080e7          	jalr	-1164(ra) # 80001e4c <_ZdlPv>
    800052e0:	01813083          	ld	ra,24(sp)
    800052e4:	01013403          	ld	s0,16(sp)
    800052e8:	00813483          	ld	s1,8(sp)
    800052ec:	02010113          	addi	sp,sp,32
    800052f0:	00008067          	ret

00000000800052f4 <_ZN16ProducerKeyboardD1Ev>:
class ProducerKeyboard:public Thread {
    800052f4:	ff010113          	addi	sp,sp,-16
    800052f8:	00113423          	sd	ra,8(sp)
    800052fc:	00813023          	sd	s0,0(sp)
    80005300:	01010413          	addi	s0,sp,16
    80005304:	00006797          	auipc	a5,0x6
    80005308:	4e478793          	addi	a5,a5,1252 # 8000b7e8 <_ZTV16ProducerKeyboard+0x10>
    8000530c:	00f53023          	sd	a5,0(a0)
    80005310:	ffffd097          	auipc	ra,0xffffd
    80005314:	a28080e7          	jalr	-1496(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80005318:	00813083          	ld	ra,8(sp)
    8000531c:	00013403          	ld	s0,0(sp)
    80005320:	01010113          	addi	sp,sp,16
    80005324:	00008067          	ret

0000000080005328 <_ZN16ProducerKeyboardD0Ev>:
    80005328:	fe010113          	addi	sp,sp,-32
    8000532c:	00113c23          	sd	ra,24(sp)
    80005330:	00813823          	sd	s0,16(sp)
    80005334:	00913423          	sd	s1,8(sp)
    80005338:	02010413          	addi	s0,sp,32
    8000533c:	00050493          	mv	s1,a0
    80005340:	00006797          	auipc	a5,0x6
    80005344:	4a878793          	addi	a5,a5,1192 # 8000b7e8 <_ZTV16ProducerKeyboard+0x10>
    80005348:	00f53023          	sd	a5,0(a0)
    8000534c:	ffffd097          	auipc	ra,0xffffd
    80005350:	9ec080e7          	jalr	-1556(ra) # 80001d38 <_ZN6ThreadD1Ev>
    80005354:	00048513          	mv	a0,s1
    80005358:	ffffd097          	auipc	ra,0xffffd
    8000535c:	af4080e7          	jalr	-1292(ra) # 80001e4c <_ZdlPv>
    80005360:	01813083          	ld	ra,24(sp)
    80005364:	01013403          	ld	s0,16(sp)
    80005368:	00813483          	ld	s1,8(sp)
    8000536c:	02010113          	addi	sp,sp,32
    80005370:	00008067          	ret

0000000080005374 <_ZN16ProducerKeyboard3runEv>:
    void run() override {
    80005374:	ff010113          	addi	sp,sp,-16
    80005378:	00113423          	sd	ra,8(sp)
    8000537c:	00813023          	sd	s0,0(sp)
    80005380:	01010413          	addi	s0,sp,16
        producerKeyboard(td);
    80005384:	02053583          	ld	a1,32(a0)
    80005388:	fffff097          	auipc	ra,0xfffff
    8000538c:	7e4080e7          	jalr	2020(ra) # 80004b6c <_ZN16ProducerKeyboard16producerKeyboardEPv>
    }
    80005390:	00813083          	ld	ra,8(sp)
    80005394:	00013403          	ld	s0,0(sp)
    80005398:	01010113          	addi	sp,sp,16
    8000539c:	00008067          	ret

00000000800053a0 <_ZN12ProducerSync3runEv>:
    void run() override {
    800053a0:	ff010113          	addi	sp,sp,-16
    800053a4:	00113423          	sd	ra,8(sp)
    800053a8:	00813023          	sd	s0,0(sp)
    800053ac:	01010413          	addi	s0,sp,16
        producer(td);
    800053b0:	02053583          	ld	a1,32(a0)
    800053b4:	00000097          	auipc	ra,0x0
    800053b8:	878080e7          	jalr	-1928(ra) # 80004c2c <_ZN12ProducerSync8producerEPv>
    }
    800053bc:	00813083          	ld	ra,8(sp)
    800053c0:	00013403          	ld	s0,0(sp)
    800053c4:	01010113          	addi	sp,sp,16
    800053c8:	00008067          	ret

00000000800053cc <_ZN12ConsumerSync3runEv>:
    void run() override {
    800053cc:	ff010113          	addi	sp,sp,-16
    800053d0:	00113423          	sd	ra,8(sp)
    800053d4:	00813023          	sd	s0,0(sp)
    800053d8:	01010413          	addi	s0,sp,16
        consumer(td);
    800053dc:	02053583          	ld	a1,32(a0)
    800053e0:	00000097          	auipc	ra,0x0
    800053e4:	8e0080e7          	jalr	-1824(ra) # 80004cc0 <_ZN12ConsumerSync8consumerEPv>
    }
    800053e8:	00813083          	ld	ra,8(sp)
    800053ec:	00013403          	ld	s0,0(sp)
    800053f0:	01010113          	addi	sp,sp,16
    800053f4:	00008067          	ret

00000000800053f8 <_Z11printStringPKc>:

#define LOCK() while(copy_and_swap(lockPrint, 0, 1)) thread_dispatch()
#define UNLOCK() while(copy_and_swap(lockPrint, 1, 0))

void printString(char const *string)
{
    800053f8:	fe010113          	addi	sp,sp,-32
    800053fc:	00113c23          	sd	ra,24(sp)
    80005400:	00813823          	sd	s0,16(sp)
    80005404:	00913423          	sd	s1,8(sp)
    80005408:	02010413          	addi	s0,sp,32
    8000540c:	00050493          	mv	s1,a0
    LOCK();
    80005410:	00100613          	li	a2,1
    80005414:	00000593          	li	a1,0
    80005418:	00006517          	auipc	a0,0x6
    8000541c:	57050513          	addi	a0,a0,1392 # 8000b988 <lockPrint>
    80005420:	ffffc097          	auipc	ra,0xffffc
    80005424:	d14080e7          	jalr	-748(ra) # 80001134 <copy_and_swap>
    80005428:	00050863          	beqz	a0,80005438 <_Z11printStringPKc+0x40>
    8000542c:	ffffc097          	auipc	ra,0xffffc
    80005430:	e4c080e7          	jalr	-436(ra) # 80001278 <_Z15thread_dispatchv>
    80005434:	fddff06f          	j	80005410 <_Z11printStringPKc+0x18>
    while (*string != '\0')
    80005438:	0004c503          	lbu	a0,0(s1)
    8000543c:	00050a63          	beqz	a0,80005450 <_Z11printStringPKc+0x58>
    {
        putc(*string);
    80005440:	ffffc097          	auipc	ra,0xffffc
    80005444:	03c080e7          	jalr	60(ra) # 8000147c <_Z4putcc>
        string++;
    80005448:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    8000544c:	fedff06f          	j	80005438 <_Z11printStringPKc+0x40>
    }
    UNLOCK();
    80005450:	00000613          	li	a2,0
    80005454:	00100593          	li	a1,1
    80005458:	00006517          	auipc	a0,0x6
    8000545c:	53050513          	addi	a0,a0,1328 # 8000b988 <lockPrint>
    80005460:	ffffc097          	auipc	ra,0xffffc
    80005464:	cd4080e7          	jalr	-812(ra) # 80001134 <copy_and_swap>
    80005468:	fe0514e3          	bnez	a0,80005450 <_Z11printStringPKc+0x58>
}
    8000546c:	01813083          	ld	ra,24(sp)
    80005470:	01013403          	ld	s0,16(sp)
    80005474:	00813483          	ld	s1,8(sp)
    80005478:	02010113          	addi	sp,sp,32
    8000547c:	00008067          	ret

0000000080005480 <_Z9getStringPci>:

char* getString(char *buf, int max) {
    80005480:	fd010113          	addi	sp,sp,-48
    80005484:	02113423          	sd	ra,40(sp)
    80005488:	02813023          	sd	s0,32(sp)
    8000548c:	00913c23          	sd	s1,24(sp)
    80005490:	01213823          	sd	s2,16(sp)
    80005494:	01313423          	sd	s3,8(sp)
    80005498:	01413023          	sd	s4,0(sp)
    8000549c:	03010413          	addi	s0,sp,48
    800054a0:	00050993          	mv	s3,a0
    800054a4:	00058a13          	mv	s4,a1
    LOCK();
    800054a8:	00100613          	li	a2,1
    800054ac:	00000593          	li	a1,0
    800054b0:	00006517          	auipc	a0,0x6
    800054b4:	4d850513          	addi	a0,a0,1240 # 8000b988 <lockPrint>
    800054b8:	ffffc097          	auipc	ra,0xffffc
    800054bc:	c7c080e7          	jalr	-900(ra) # 80001134 <copy_and_swap>
    800054c0:	00050863          	beqz	a0,800054d0 <_Z9getStringPci+0x50>
    800054c4:	ffffc097          	auipc	ra,0xffffc
    800054c8:	db4080e7          	jalr	-588(ra) # 80001278 <_Z15thread_dispatchv>
    800054cc:	fddff06f          	j	800054a8 <_Z9getStringPci+0x28>
    int i, cc;
    char c;

    for(i=0; i+1 < max; ){
    800054d0:	00000913          	li	s2,0
    800054d4:	00090493          	mv	s1,s2
    800054d8:	0019091b          	addiw	s2,s2,1
    800054dc:	03495a63          	bge	s2,s4,80005510 <_Z9getStringPci+0x90>
        cc = getc();
    800054e0:	ffffc097          	auipc	ra,0xffffc
    800054e4:	f60080e7          	jalr	-160(ra) # 80001440 <_Z4getcv>
        if(cc < 1)
    800054e8:	02050463          	beqz	a0,80005510 <_Z9getStringPci+0x90>
            break;
        c = cc;
        buf[i++] = c;
    800054ec:	009984b3          	add	s1,s3,s1
    800054f0:	00a48023          	sb	a0,0(s1)
        if(c == '\n' || c == '\r')
    800054f4:	00a00793          	li	a5,10
    800054f8:	00f50a63          	beq	a0,a5,8000550c <_Z9getStringPci+0x8c>
    800054fc:	00d00793          	li	a5,13
    80005500:	fcf51ae3          	bne	a0,a5,800054d4 <_Z9getStringPci+0x54>
        buf[i++] = c;
    80005504:	00090493          	mv	s1,s2
    80005508:	0080006f          	j	80005510 <_Z9getStringPci+0x90>
    8000550c:	00090493          	mv	s1,s2
            break;
    }
    buf[i] = '\0';
    80005510:	009984b3          	add	s1,s3,s1
    80005514:	00048023          	sb	zero,0(s1)

    UNLOCK();
    80005518:	00000613          	li	a2,0
    8000551c:	00100593          	li	a1,1
    80005520:	00006517          	auipc	a0,0x6
    80005524:	46850513          	addi	a0,a0,1128 # 8000b988 <lockPrint>
    80005528:	ffffc097          	auipc	ra,0xffffc
    8000552c:	c0c080e7          	jalr	-1012(ra) # 80001134 <copy_and_swap>
    80005530:	fe0514e3          	bnez	a0,80005518 <_Z9getStringPci+0x98>
    return buf;
}
    80005534:	00098513          	mv	a0,s3
    80005538:	02813083          	ld	ra,40(sp)
    8000553c:	02013403          	ld	s0,32(sp)
    80005540:	01813483          	ld	s1,24(sp)
    80005544:	01013903          	ld	s2,16(sp)
    80005548:	00813983          	ld	s3,8(sp)
    8000554c:	00013a03          	ld	s4,0(sp)
    80005550:	03010113          	addi	sp,sp,48
    80005554:	00008067          	ret

0000000080005558 <_Z11stringToIntPKc>:

int stringToInt(const char *s) {
    80005558:	ff010113          	addi	sp,sp,-16
    8000555c:	00813423          	sd	s0,8(sp)
    80005560:	01010413          	addi	s0,sp,16
    80005564:	00050693          	mv	a3,a0
    int n;

    n = 0;
    80005568:	00000513          	li	a0,0
    while ('0' <= *s && *s <= '9')
    8000556c:	0006c603          	lbu	a2,0(a3)
    80005570:	fd06071b          	addiw	a4,a2,-48
    80005574:	0ff77713          	andi	a4,a4,255
    80005578:	00900793          	li	a5,9
    8000557c:	02e7e063          	bltu	a5,a4,8000559c <_Z11stringToIntPKc+0x44>
        n = n * 10 + *s++ - '0';
    80005580:	0025179b          	slliw	a5,a0,0x2
    80005584:	00a787bb          	addw	a5,a5,a0
    80005588:	0017979b          	slliw	a5,a5,0x1
    8000558c:	00168693          	addi	a3,a3,1
    80005590:	00c787bb          	addw	a5,a5,a2
    80005594:	fd07851b          	addiw	a0,a5,-48
    while ('0' <= *s && *s <= '9')
    80005598:	fd5ff06f          	j	8000556c <_Z11stringToIntPKc+0x14>
    return n;
}
    8000559c:	00813403          	ld	s0,8(sp)
    800055a0:	01010113          	addi	sp,sp,16
    800055a4:	00008067          	ret

00000000800055a8 <_Z8printIntiii>:

char digits[] = "0123456789ABCDEF";

void printInt(int xx, int base, int sgn)
{
    800055a8:	fc010113          	addi	sp,sp,-64
    800055ac:	02113c23          	sd	ra,56(sp)
    800055b0:	02813823          	sd	s0,48(sp)
    800055b4:	02913423          	sd	s1,40(sp)
    800055b8:	03213023          	sd	s2,32(sp)
    800055bc:	01313c23          	sd	s3,24(sp)
    800055c0:	04010413          	addi	s0,sp,64
    800055c4:	00050493          	mv	s1,a0
    800055c8:	00058913          	mv	s2,a1
    800055cc:	00060993          	mv	s3,a2
    LOCK();
    800055d0:	00100613          	li	a2,1
    800055d4:	00000593          	li	a1,0
    800055d8:	00006517          	auipc	a0,0x6
    800055dc:	3b050513          	addi	a0,a0,944 # 8000b988 <lockPrint>
    800055e0:	ffffc097          	auipc	ra,0xffffc
    800055e4:	b54080e7          	jalr	-1196(ra) # 80001134 <copy_and_swap>
    800055e8:	00050863          	beqz	a0,800055f8 <_Z8printIntiii+0x50>
    800055ec:	ffffc097          	auipc	ra,0xffffc
    800055f0:	c8c080e7          	jalr	-884(ra) # 80001278 <_Z15thread_dispatchv>
    800055f4:	fddff06f          	j	800055d0 <_Z8printIntiii+0x28>
    char buf[16];
    int i, neg;
    uint x;

    neg = 0;
    if(sgn && xx < 0){
    800055f8:	00098463          	beqz	s3,80005600 <_Z8printIntiii+0x58>
    800055fc:	0804c463          	bltz	s1,80005684 <_Z8printIntiii+0xdc>
        neg = 1;
        x = -xx;
    } else {
        x = xx;
    80005600:	0004851b          	sext.w	a0,s1
    neg = 0;
    80005604:	00000593          	li	a1,0
    }

    i = 0;
    80005608:	00000493          	li	s1,0
    do{
        buf[i++] = digits[x % base];
    8000560c:	0009079b          	sext.w	a5,s2
    80005610:	0325773b          	remuw	a4,a0,s2
    80005614:	00048613          	mv	a2,s1
    80005618:	0014849b          	addiw	s1,s1,1
    8000561c:	02071693          	slli	a3,a4,0x20
    80005620:	0206d693          	srli	a3,a3,0x20
    80005624:	00006717          	auipc	a4,0x6
    80005628:	22c70713          	addi	a4,a4,556 # 8000b850 <digits>
    8000562c:	00d70733          	add	a4,a4,a3
    80005630:	00074683          	lbu	a3,0(a4)
    80005634:	fd040713          	addi	a4,s0,-48
    80005638:	00c70733          	add	a4,a4,a2
    8000563c:	fed70823          	sb	a3,-16(a4)
    }while((x /= base) != 0);
    80005640:	0005071b          	sext.w	a4,a0
    80005644:	0325553b          	divuw	a0,a0,s2
    80005648:	fcf772e3          	bgeu	a4,a5,8000560c <_Z8printIntiii+0x64>
    if(neg)
    8000564c:	00058c63          	beqz	a1,80005664 <_Z8printIntiii+0xbc>
        buf[i++] = '-';
    80005650:	fd040793          	addi	a5,s0,-48
    80005654:	009784b3          	add	s1,a5,s1
    80005658:	02d00793          	li	a5,45
    8000565c:	fef48823          	sb	a5,-16(s1)
    80005660:	0026049b          	addiw	s1,a2,2

    while(--i >= 0)
    80005664:	fff4849b          	addiw	s1,s1,-1
    80005668:	0204c463          	bltz	s1,80005690 <_Z8printIntiii+0xe8>
        putc(buf[i]);
    8000566c:	fd040793          	addi	a5,s0,-48
    80005670:	009787b3          	add	a5,a5,s1
    80005674:	ff07c503          	lbu	a0,-16(a5)
    80005678:	ffffc097          	auipc	ra,0xffffc
    8000567c:	e04080e7          	jalr	-508(ra) # 8000147c <_Z4putcc>
    80005680:	fe5ff06f          	j	80005664 <_Z8printIntiii+0xbc>
        x = -xx;
    80005684:	4090053b          	negw	a0,s1
        neg = 1;
    80005688:	00100593          	li	a1,1
        x = -xx;
    8000568c:	f7dff06f          	j	80005608 <_Z8printIntiii+0x60>

    UNLOCK();
    80005690:	00000613          	li	a2,0
    80005694:	00100593          	li	a1,1
    80005698:	00006517          	auipc	a0,0x6
    8000569c:	2f050513          	addi	a0,a0,752 # 8000b988 <lockPrint>
    800056a0:	ffffc097          	auipc	ra,0xffffc
    800056a4:	a94080e7          	jalr	-1388(ra) # 80001134 <copy_and_swap>
    800056a8:	fe0514e3          	bnez	a0,80005690 <_Z8printIntiii+0xe8>
    800056ac:	03813083          	ld	ra,56(sp)
    800056b0:	03013403          	ld	s0,48(sp)
    800056b4:	02813483          	ld	s1,40(sp)
    800056b8:	02013903          	ld	s2,32(sp)
    800056bc:	01813983          	ld	s3,24(sp)
    800056c0:	04010113          	addi	sp,sp,64
    800056c4:	00008067          	ret

00000000800056c8 <_ZN9BufferCPPC1Ei>:
#include "buffer_CPP_API.hpp"

BufferCPP::BufferCPP(int _cap) : cap(_cap + 1), head(0), tail(0) {
    800056c8:	fd010113          	addi	sp,sp,-48
    800056cc:	02113423          	sd	ra,40(sp)
    800056d0:	02813023          	sd	s0,32(sp)
    800056d4:	00913c23          	sd	s1,24(sp)
    800056d8:	01213823          	sd	s2,16(sp)
    800056dc:	01313423          	sd	s3,8(sp)
    800056e0:	03010413          	addi	s0,sp,48
    800056e4:	00050493          	mv	s1,a0
    800056e8:	00058913          	mv	s2,a1
    800056ec:	0015879b          	addiw	a5,a1,1
    800056f0:	0007851b          	sext.w	a0,a5
    800056f4:	00f4a023          	sw	a5,0(s1)
    800056f8:	0004a823          	sw	zero,16(s1)
    800056fc:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    80005700:	00251513          	slli	a0,a0,0x2
    80005704:	ffffc097          	auipc	ra,0xffffc
    80005708:	a6c080e7          	jalr	-1428(ra) # 80001170 <_Z9mem_allocm>
    8000570c:	00a4b423          	sd	a0,8(s1)
    itemAvailable = new Semaphore(0);
    80005710:	01000513          	li	a0,16
    80005714:	ffffc097          	auipc	ra,0xffffc
    80005718:	6e8080e7          	jalr	1768(ra) # 80001dfc <_Znwm>
    8000571c:	00050993          	mv	s3,a0
    80005720:	00000593          	li	a1,0
    80005724:	ffffd097          	auipc	ra,0xffffd
    80005728:	a64080e7          	jalr	-1436(ra) # 80002188 <_ZN9SemaphoreC1Ej>
    8000572c:	0334b023          	sd	s3,32(s1)
    spaceAvailable = new Semaphore(_cap);
    80005730:	01000513          	li	a0,16
    80005734:	ffffc097          	auipc	ra,0xffffc
    80005738:	6c8080e7          	jalr	1736(ra) # 80001dfc <_Znwm>
    8000573c:	00050993          	mv	s3,a0
    80005740:	00090593          	mv	a1,s2
    80005744:	ffffd097          	auipc	ra,0xffffd
    80005748:	a44080e7          	jalr	-1468(ra) # 80002188 <_ZN9SemaphoreC1Ej>
    8000574c:	0134bc23          	sd	s3,24(s1)
    mutexHead = new Semaphore(1);
    80005750:	01000513          	li	a0,16
    80005754:	ffffc097          	auipc	ra,0xffffc
    80005758:	6a8080e7          	jalr	1704(ra) # 80001dfc <_Znwm>
    8000575c:	00050913          	mv	s2,a0
    80005760:	00100593          	li	a1,1
    80005764:	ffffd097          	auipc	ra,0xffffd
    80005768:	a24080e7          	jalr	-1500(ra) # 80002188 <_ZN9SemaphoreC1Ej>
    8000576c:	0324b423          	sd	s2,40(s1)
    mutexTail = new Semaphore(1);
    80005770:	01000513          	li	a0,16
    80005774:	ffffc097          	auipc	ra,0xffffc
    80005778:	688080e7          	jalr	1672(ra) # 80001dfc <_Znwm>
    8000577c:	00050913          	mv	s2,a0
    80005780:	00100593          	li	a1,1
    80005784:	ffffd097          	auipc	ra,0xffffd
    80005788:	a04080e7          	jalr	-1532(ra) # 80002188 <_ZN9SemaphoreC1Ej>
    8000578c:	0324b823          	sd	s2,48(s1)
}
    80005790:	02813083          	ld	ra,40(sp)
    80005794:	02013403          	ld	s0,32(sp)
    80005798:	01813483          	ld	s1,24(sp)
    8000579c:	01013903          	ld	s2,16(sp)
    800057a0:	00813983          	ld	s3,8(sp)
    800057a4:	03010113          	addi	sp,sp,48
    800057a8:	00008067          	ret
    800057ac:	00050493          	mv	s1,a0
    itemAvailable = new Semaphore(0);
    800057b0:	00098513          	mv	a0,s3
    800057b4:	ffffc097          	auipc	ra,0xffffc
    800057b8:	698080e7          	jalr	1688(ra) # 80001e4c <_ZdlPv>
    800057bc:	00048513          	mv	a0,s1
    800057c0:	00007097          	auipc	ra,0x7
    800057c4:	2a8080e7          	jalr	680(ra) # 8000ca68 <_Unwind_Resume>
    800057c8:	00050493          	mv	s1,a0
    spaceAvailable = new Semaphore(_cap);
    800057cc:	00098513          	mv	a0,s3
    800057d0:	ffffc097          	auipc	ra,0xffffc
    800057d4:	67c080e7          	jalr	1660(ra) # 80001e4c <_ZdlPv>
    800057d8:	00048513          	mv	a0,s1
    800057dc:	00007097          	auipc	ra,0x7
    800057e0:	28c080e7          	jalr	652(ra) # 8000ca68 <_Unwind_Resume>
    800057e4:	00050493          	mv	s1,a0
    mutexHead = new Semaphore(1);
    800057e8:	00090513          	mv	a0,s2
    800057ec:	ffffc097          	auipc	ra,0xffffc
    800057f0:	660080e7          	jalr	1632(ra) # 80001e4c <_ZdlPv>
    800057f4:	00048513          	mv	a0,s1
    800057f8:	00007097          	auipc	ra,0x7
    800057fc:	270080e7          	jalr	624(ra) # 8000ca68 <_Unwind_Resume>
    80005800:	00050493          	mv	s1,a0
    mutexTail = new Semaphore(1);
    80005804:	00090513          	mv	a0,s2
    80005808:	ffffc097          	auipc	ra,0xffffc
    8000580c:	644080e7          	jalr	1604(ra) # 80001e4c <_ZdlPv>
    80005810:	00048513          	mv	a0,s1
    80005814:	00007097          	auipc	ra,0x7
    80005818:	254080e7          	jalr	596(ra) # 8000ca68 <_Unwind_Resume>

000000008000581c <_ZN9BufferCPP3putEi>:
    delete mutexTail;
    delete mutexHead;

}

void BufferCPP::put(int val) {
    8000581c:	fe010113          	addi	sp,sp,-32
    80005820:	00113c23          	sd	ra,24(sp)
    80005824:	00813823          	sd	s0,16(sp)
    80005828:	00913423          	sd	s1,8(sp)
    8000582c:	01213023          	sd	s2,0(sp)
    80005830:	02010413          	addi	s0,sp,32
    80005834:	00050493          	mv	s1,a0
    80005838:	00058913          	mv	s2,a1
    spaceAvailable->wait();
    8000583c:	01853503          	ld	a0,24(a0)
    80005840:	ffffd097          	auipc	ra,0xffffd
    80005844:	980080e7          	jalr	-1664(ra) # 800021c0 <_ZN9Semaphore4waitEv>

    mutexTail->wait();
    80005848:	0304b503          	ld	a0,48(s1)
    8000584c:	ffffd097          	auipc	ra,0xffffd
    80005850:	974080e7          	jalr	-1676(ra) # 800021c0 <_ZN9Semaphore4waitEv>
    buffer[tail] = val;
    80005854:	0084b783          	ld	a5,8(s1)
    80005858:	0144a703          	lw	a4,20(s1)
    8000585c:	00271713          	slli	a4,a4,0x2
    80005860:	00e787b3          	add	a5,a5,a4
    80005864:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    80005868:	0144a783          	lw	a5,20(s1)
    8000586c:	0017879b          	addiw	a5,a5,1
    80005870:	0004a703          	lw	a4,0(s1)
    80005874:	02e7e7bb          	remw	a5,a5,a4
    80005878:	00f4aa23          	sw	a5,20(s1)
    mutexTail->signal();
    8000587c:	0304b503          	ld	a0,48(s1)
    80005880:	ffffd097          	auipc	ra,0xffffd
    80005884:	96c080e7          	jalr	-1684(ra) # 800021ec <_ZN9Semaphore6signalEv>

    itemAvailable->signal();
    80005888:	0204b503          	ld	a0,32(s1)
    8000588c:	ffffd097          	auipc	ra,0xffffd
    80005890:	960080e7          	jalr	-1696(ra) # 800021ec <_ZN9Semaphore6signalEv>

}
    80005894:	01813083          	ld	ra,24(sp)
    80005898:	01013403          	ld	s0,16(sp)
    8000589c:	00813483          	ld	s1,8(sp)
    800058a0:	00013903          	ld	s2,0(sp)
    800058a4:	02010113          	addi	sp,sp,32
    800058a8:	00008067          	ret

00000000800058ac <_ZN9BufferCPP3getEv>:

int BufferCPP::get() {
    800058ac:	fe010113          	addi	sp,sp,-32
    800058b0:	00113c23          	sd	ra,24(sp)
    800058b4:	00813823          	sd	s0,16(sp)
    800058b8:	00913423          	sd	s1,8(sp)
    800058bc:	01213023          	sd	s2,0(sp)
    800058c0:	02010413          	addi	s0,sp,32
    800058c4:	00050493          	mv	s1,a0
    itemAvailable->wait();
    800058c8:	02053503          	ld	a0,32(a0)
    800058cc:	ffffd097          	auipc	ra,0xffffd
    800058d0:	8f4080e7          	jalr	-1804(ra) # 800021c0 <_ZN9Semaphore4waitEv>

    mutexHead->wait();
    800058d4:	0284b503          	ld	a0,40(s1)
    800058d8:	ffffd097          	auipc	ra,0xffffd
    800058dc:	8e8080e7          	jalr	-1816(ra) # 800021c0 <_ZN9Semaphore4waitEv>

    int ret = buffer[head];
    800058e0:	0084b703          	ld	a4,8(s1)
    800058e4:	0104a783          	lw	a5,16(s1)
    800058e8:	00279693          	slli	a3,a5,0x2
    800058ec:	00d70733          	add	a4,a4,a3
    800058f0:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    800058f4:	0017879b          	addiw	a5,a5,1
    800058f8:	0004a703          	lw	a4,0(s1)
    800058fc:	02e7e7bb          	remw	a5,a5,a4
    80005900:	00f4a823          	sw	a5,16(s1)
    mutexHead->signal();
    80005904:	0284b503          	ld	a0,40(s1)
    80005908:	ffffd097          	auipc	ra,0xffffd
    8000590c:	8e4080e7          	jalr	-1820(ra) # 800021ec <_ZN9Semaphore6signalEv>

    spaceAvailable->signal();
    80005910:	0184b503          	ld	a0,24(s1)
    80005914:	ffffd097          	auipc	ra,0xffffd
    80005918:	8d8080e7          	jalr	-1832(ra) # 800021ec <_ZN9Semaphore6signalEv>

    return ret;
}
    8000591c:	00090513          	mv	a0,s2
    80005920:	01813083          	ld	ra,24(sp)
    80005924:	01013403          	ld	s0,16(sp)
    80005928:	00813483          	ld	s1,8(sp)
    8000592c:	00013903          	ld	s2,0(sp)
    80005930:	02010113          	addi	sp,sp,32
    80005934:	00008067          	ret

0000000080005938 <_ZN9BufferCPP6getCntEv>:

int BufferCPP::getCnt() {
    80005938:	fe010113          	addi	sp,sp,-32
    8000593c:	00113c23          	sd	ra,24(sp)
    80005940:	00813823          	sd	s0,16(sp)
    80005944:	00913423          	sd	s1,8(sp)
    80005948:	01213023          	sd	s2,0(sp)
    8000594c:	02010413          	addi	s0,sp,32
    80005950:	00050493          	mv	s1,a0
    int ret;

    mutexHead->wait();
    80005954:	02853503          	ld	a0,40(a0)
    80005958:	ffffd097          	auipc	ra,0xffffd
    8000595c:	868080e7          	jalr	-1944(ra) # 800021c0 <_ZN9Semaphore4waitEv>
    mutexTail->wait();
    80005960:	0304b503          	ld	a0,48(s1)
    80005964:	ffffd097          	auipc	ra,0xffffd
    80005968:	85c080e7          	jalr	-1956(ra) # 800021c0 <_ZN9Semaphore4waitEv>

    if (tail >= head) {
    8000596c:	0144a783          	lw	a5,20(s1)
    80005970:	0104a903          	lw	s2,16(s1)
    80005974:	0327ce63          	blt	a5,s2,800059b0 <_ZN9BufferCPP6getCntEv+0x78>
        ret = tail - head;
    80005978:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    mutexTail->signal();
    8000597c:	0304b503          	ld	a0,48(s1)
    80005980:	ffffd097          	auipc	ra,0xffffd
    80005984:	86c080e7          	jalr	-1940(ra) # 800021ec <_ZN9Semaphore6signalEv>
    mutexHead->signal();
    80005988:	0284b503          	ld	a0,40(s1)
    8000598c:	ffffd097          	auipc	ra,0xffffd
    80005990:	860080e7          	jalr	-1952(ra) # 800021ec <_ZN9Semaphore6signalEv>

    return ret;
}
    80005994:	00090513          	mv	a0,s2
    80005998:	01813083          	ld	ra,24(sp)
    8000599c:	01013403          	ld	s0,16(sp)
    800059a0:	00813483          	ld	s1,8(sp)
    800059a4:	00013903          	ld	s2,0(sp)
    800059a8:	02010113          	addi	sp,sp,32
    800059ac:	00008067          	ret
        ret = cap - head + tail;
    800059b0:	0004a703          	lw	a4,0(s1)
    800059b4:	4127093b          	subw	s2,a4,s2
    800059b8:	00f9093b          	addw	s2,s2,a5
    800059bc:	fc1ff06f          	j	8000597c <_ZN9BufferCPP6getCntEv+0x44>

00000000800059c0 <_ZN9BufferCPPD1Ev>:
BufferCPP::~BufferCPP() {
    800059c0:	fe010113          	addi	sp,sp,-32
    800059c4:	00113c23          	sd	ra,24(sp)
    800059c8:	00813823          	sd	s0,16(sp)
    800059cc:	00913423          	sd	s1,8(sp)
    800059d0:	02010413          	addi	s0,sp,32
    800059d4:	00050493          	mv	s1,a0
    Console::putc('\n');
    800059d8:	00a00513          	li	a0,10
    800059dc:	ffffd097          	auipc	ra,0xffffd
    800059e0:	8d4080e7          	jalr	-1836(ra) # 800022b0 <_ZN7Console4putcEc>
    printString("Buffer deleted!\n");
    800059e4:	00004517          	auipc	a0,0x4
    800059e8:	a0c50513          	addi	a0,a0,-1524 # 800093f0 <_ZZ13kprintIntegermE6digits+0x1b0>
    800059ec:	00000097          	auipc	ra,0x0
    800059f0:	a0c080e7          	jalr	-1524(ra) # 800053f8 <_Z11printStringPKc>
    while (getCnt()) {
    800059f4:	00048513          	mv	a0,s1
    800059f8:	00000097          	auipc	ra,0x0
    800059fc:	f40080e7          	jalr	-192(ra) # 80005938 <_ZN9BufferCPP6getCntEv>
    80005a00:	02050c63          	beqz	a0,80005a38 <_ZN9BufferCPPD1Ev+0x78>
        char ch = buffer[head];
    80005a04:	0084b783          	ld	a5,8(s1)
    80005a08:	0104a703          	lw	a4,16(s1)
    80005a0c:	00271713          	slli	a4,a4,0x2
    80005a10:	00e787b3          	add	a5,a5,a4
        Console::putc(ch);
    80005a14:	0007c503          	lbu	a0,0(a5)
    80005a18:	ffffd097          	auipc	ra,0xffffd
    80005a1c:	898080e7          	jalr	-1896(ra) # 800022b0 <_ZN7Console4putcEc>
        head = (head + 1) % cap;
    80005a20:	0104a783          	lw	a5,16(s1)
    80005a24:	0017879b          	addiw	a5,a5,1
    80005a28:	0004a703          	lw	a4,0(s1)
    80005a2c:	02e7e7bb          	remw	a5,a5,a4
    80005a30:	00f4a823          	sw	a5,16(s1)
    while (getCnt()) {
    80005a34:	fc1ff06f          	j	800059f4 <_ZN9BufferCPPD1Ev+0x34>
    Console::putc('!');
    80005a38:	02100513          	li	a0,33
    80005a3c:	ffffd097          	auipc	ra,0xffffd
    80005a40:	874080e7          	jalr	-1932(ra) # 800022b0 <_ZN7Console4putcEc>
    Console::putc('\n');
    80005a44:	00a00513          	li	a0,10
    80005a48:	ffffd097          	auipc	ra,0xffffd
    80005a4c:	868080e7          	jalr	-1944(ra) # 800022b0 <_ZN7Console4putcEc>
    mem_free(buffer);
    80005a50:	0084b503          	ld	a0,8(s1)
    80005a54:	ffffb097          	auipc	ra,0xffffb
    80005a58:	758080e7          	jalr	1880(ra) # 800011ac <_Z8mem_freePv>
    delete itemAvailable;
    80005a5c:	0204b503          	ld	a0,32(s1)
    80005a60:	00050863          	beqz	a0,80005a70 <_ZN9BufferCPPD1Ev+0xb0>
    80005a64:	00053783          	ld	a5,0(a0)
    80005a68:	0087b783          	ld	a5,8(a5)
    80005a6c:	000780e7          	jalr	a5
    delete spaceAvailable;
    80005a70:	0184b503          	ld	a0,24(s1)
    80005a74:	00050863          	beqz	a0,80005a84 <_ZN9BufferCPPD1Ev+0xc4>
    80005a78:	00053783          	ld	a5,0(a0)
    80005a7c:	0087b783          	ld	a5,8(a5)
    80005a80:	000780e7          	jalr	a5
    delete mutexTail;
    80005a84:	0304b503          	ld	a0,48(s1)
    80005a88:	00050863          	beqz	a0,80005a98 <_ZN9BufferCPPD1Ev+0xd8>
    80005a8c:	00053783          	ld	a5,0(a0)
    80005a90:	0087b783          	ld	a5,8(a5)
    80005a94:	000780e7          	jalr	a5
    delete mutexHead;
    80005a98:	0284b503          	ld	a0,40(s1)
    80005a9c:	00050863          	beqz	a0,80005aac <_ZN9BufferCPPD1Ev+0xec>
    80005aa0:	00053783          	ld	a5,0(a0)
    80005aa4:	0087b783          	ld	a5,8(a5)
    80005aa8:	000780e7          	jalr	a5
}
    80005aac:	01813083          	ld	ra,24(sp)
    80005ab0:	01013403          	ld	s0,16(sp)
    80005ab4:	00813483          	ld	s1,8(sp)
    80005ab8:	02010113          	addi	sp,sp,32
    80005abc:	00008067          	ret

0000000080005ac0 <_Z8userMainv>:
#include "../test/ConsumerProducer_CPP_API_test.hpp"
#include "System_Mode_test.hpp"

#endif

void userMain() {
    80005ac0:	fe010113          	addi	sp,sp,-32
    80005ac4:	00113c23          	sd	ra,24(sp)
    80005ac8:	00813823          	sd	s0,16(sp)
    80005acc:	00913423          	sd	s1,8(sp)
    80005ad0:	02010413          	addi	s0,sp,32
    printString("Unesite broj testa? [1-7]\n");
    80005ad4:	00004517          	auipc	a0,0x4
    80005ad8:	93450513          	addi	a0,a0,-1740 # 80009408 <_ZZ13kprintIntegermE6digits+0x1c8>
    80005adc:	00000097          	auipc	ra,0x0
    80005ae0:	91c080e7          	jalr	-1764(ra) # 800053f8 <_Z11printStringPKc>
    int test = getc() - '0';
    80005ae4:	ffffc097          	auipc	ra,0xffffc
    80005ae8:	95c080e7          	jalr	-1700(ra) # 80001440 <_Z4getcv>
    80005aec:	fd05049b          	addiw	s1,a0,-48
    getc(); // Enter posle broja
    80005af0:	ffffc097          	auipc	ra,0xffffc
    80005af4:	950080e7          	jalr	-1712(ra) # 80001440 <_Z4getcv>
            printString("Nije navedeno da je zadatak 4 implementiran\n");
            return;
        }
    }

    switch (test) {
    80005af8:	00700793          	li	a5,7
    80005afc:	1097e263          	bltu	a5,s1,80005c00 <_Z8userMainv+0x140>
    80005b00:	00249493          	slli	s1,s1,0x2
    80005b04:	00004717          	auipc	a4,0x4
    80005b08:	b5c70713          	addi	a4,a4,-1188 # 80009660 <_ZZ13kprintIntegermE6digits+0x420>
    80005b0c:	00e484b3          	add	s1,s1,a4
    80005b10:	0004a783          	lw	a5,0(s1)
    80005b14:	00e787b3          	add	a5,a5,a4
    80005b18:	00078067          	jr	a5
        case 1:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_C_API_test();
    80005b1c:	fffff097          	auipc	ra,0xfffff
    80005b20:	f54080e7          	jalr	-172(ra) # 80004a70 <_Z18Threads_C_API_testv>
            printString("TEST 1 (zadatak 2, niti C API i sinhrona promena konteksta)\n");
    80005b24:	00004517          	auipc	a0,0x4
    80005b28:	90450513          	addi	a0,a0,-1788 # 80009428 <_ZZ13kprintIntegermE6digits+0x1e8>
    80005b2c:	00000097          	auipc	ra,0x0
    80005b30:	8cc080e7          	jalr	-1844(ra) # 800053f8 <_Z11printStringPKc>
#endif
            break;
        default:
            printString("Niste uneli odgovarajuci broj za test\n");
    }
    80005b34:	01813083          	ld	ra,24(sp)
    80005b38:	01013403          	ld	s0,16(sp)
    80005b3c:	00813483          	ld	s1,8(sp)
    80005b40:	02010113          	addi	sp,sp,32
    80005b44:	00008067          	ret
            Threads_CPP_API_test();
    80005b48:	ffffe097          	auipc	ra,0xffffe
    80005b4c:	e08080e7          	jalr	-504(ra) # 80003950 <_Z20Threads_CPP_API_testv>
            printString("TEST 2 (zadatak 2., niti CPP API i sinhrona promena konteksta)\n");
    80005b50:	00004517          	auipc	a0,0x4
    80005b54:	91850513          	addi	a0,a0,-1768 # 80009468 <_ZZ13kprintIntegermE6digits+0x228>
    80005b58:	00000097          	auipc	ra,0x0
    80005b5c:	8a0080e7          	jalr	-1888(ra) # 800053f8 <_Z11printStringPKc>
            break;
    80005b60:	fd5ff06f          	j	80005b34 <_Z8userMainv+0x74>
            producerConsumer_C_API();
    80005b64:	ffffd097          	auipc	ra,0xffffd
    80005b68:	640080e7          	jalr	1600(ra) # 800031a4 <_Z22producerConsumer_C_APIv>
            printString("TEST 3 (zadatak 3., kompletan C API sa semaforima, sinhrona promena konteksta)\n");
    80005b6c:	00004517          	auipc	a0,0x4
    80005b70:	93c50513          	addi	a0,a0,-1732 # 800094a8 <_ZZ13kprintIntegermE6digits+0x268>
    80005b74:	00000097          	auipc	ra,0x0
    80005b78:	884080e7          	jalr	-1916(ra) # 800053f8 <_Z11printStringPKc>
            break;
    80005b7c:	fb9ff06f          	j	80005b34 <_Z8userMainv+0x74>
            producerConsumer_CPP_Sync_API();
    80005b80:	fffff097          	auipc	ra,0xfffff
    80005b84:	234080e7          	jalr	564(ra) # 80004db4 <_Z29producerConsumer_CPP_Sync_APIv>
            printString("TEST 4 (zadatak 3., kompletan CPP API sa semaforima, sinhrona promena konteksta)\n");
    80005b88:	00004517          	auipc	a0,0x4
    80005b8c:	97050513          	addi	a0,a0,-1680 # 800094f8 <_ZZ13kprintIntegermE6digits+0x2b8>
    80005b90:	00000097          	auipc	ra,0x0
    80005b94:	868080e7          	jalr	-1944(ra) # 800053f8 <_Z11printStringPKc>
            break;
    80005b98:	f9dff06f          	j	80005b34 <_Z8userMainv+0x74>
            testSleeping();
    80005b9c:	00000097          	auipc	ra,0x0
    80005ba0:	11c080e7          	jalr	284(ra) # 80005cb8 <_Z12testSleepingv>
            printString("TEST 5 (zadatak 4., thread_sleep test C API)\n");
    80005ba4:	00004517          	auipc	a0,0x4
    80005ba8:	9ac50513          	addi	a0,a0,-1620 # 80009550 <_ZZ13kprintIntegermE6digits+0x310>
    80005bac:	00000097          	auipc	ra,0x0
    80005bb0:	84c080e7          	jalr	-1972(ra) # 800053f8 <_Z11printStringPKc>
            break;
    80005bb4:	f81ff06f          	j	80005b34 <_Z8userMainv+0x74>
            testConsumerProducer();
    80005bb8:	ffffe097          	auipc	ra,0xffffe
    80005bbc:	258080e7          	jalr	600(ra) # 80003e10 <_Z20testConsumerProducerv>
            printString("TEST 6 (zadatak 4. CPP API i asinhrona promena konteksta)\n");
    80005bc0:	00004517          	auipc	a0,0x4
    80005bc4:	9c050513          	addi	a0,a0,-1600 # 80009580 <_ZZ13kprintIntegermE6digits+0x340>
    80005bc8:	00000097          	auipc	ra,0x0
    80005bcc:	830080e7          	jalr	-2000(ra) # 800053f8 <_Z11printStringPKc>
            break;
    80005bd0:	f65ff06f          	j	80005b34 <_Z8userMainv+0x74>
            System_Mode_test();
    80005bd4:	00000097          	auipc	ra,0x0
    80005bd8:	658080e7          	jalr	1624(ra) # 8000622c <_Z16System_Mode_testv>
            printString("Test se nije uspesno zavrsio\n");
    80005bdc:	00004517          	auipc	a0,0x4
    80005be0:	9e450513          	addi	a0,a0,-1564 # 800095c0 <_ZZ13kprintIntegermE6digits+0x380>
    80005be4:	00000097          	auipc	ra,0x0
    80005be8:	814080e7          	jalr	-2028(ra) # 800053f8 <_Z11printStringPKc>
            printString("TEST 7 (zadatak 2., testiranje da li se korisnicki kod izvrsava u korisnickom rezimu)\n");
    80005bec:	00004517          	auipc	a0,0x4
    80005bf0:	9f450513          	addi	a0,a0,-1548 # 800095e0 <_ZZ13kprintIntegermE6digits+0x3a0>
    80005bf4:	00000097          	auipc	ra,0x0
    80005bf8:	804080e7          	jalr	-2044(ra) # 800053f8 <_Z11printStringPKc>
            break;
    80005bfc:	f39ff06f          	j	80005b34 <_Z8userMainv+0x74>
            printString("Niste uneli odgovarajuci broj za test\n");
    80005c00:	00004517          	auipc	a0,0x4
    80005c04:	a3850513          	addi	a0,a0,-1480 # 80009638 <_ZZ13kprintIntegermE6digits+0x3f8>
    80005c08:	fffff097          	auipc	ra,0xfffff
    80005c0c:	7f0080e7          	jalr	2032(ra) # 800053f8 <_Z11printStringPKc>
    80005c10:	f25ff06f          	j	80005b34 <_Z8userMainv+0x74>

0000000080005c14 <_ZL9sleepyRunPv>:

#include "printing.hpp"

static volatile bool finished[2];

static void sleepyRun(void *arg) {
    80005c14:	fe010113          	addi	sp,sp,-32
    80005c18:	00113c23          	sd	ra,24(sp)
    80005c1c:	00813823          	sd	s0,16(sp)
    80005c20:	00913423          	sd	s1,8(sp)
    80005c24:	01213023          	sd	s2,0(sp)
    80005c28:	02010413          	addi	s0,sp,32
    time_t sleep_time = *((time_t *) arg);
    80005c2c:	00053903          	ld	s2,0(a0)
    int i = 6;
    80005c30:	00600493          	li	s1,6
    while (--i > 0) {
    80005c34:	fff4849b          	addiw	s1,s1,-1
    80005c38:	04905463          	blez	s1,80005c80 <_ZL9sleepyRunPv+0x6c>

        printString("Hello ");
    80005c3c:	00004517          	auipc	a0,0x4
    80005c40:	a4450513          	addi	a0,a0,-1468 # 80009680 <_ZZ13kprintIntegermE6digits+0x440>
    80005c44:	fffff097          	auipc	ra,0xfffff
    80005c48:	7b4080e7          	jalr	1972(ra) # 800053f8 <_Z11printStringPKc>
        printInt(sleep_time);
    80005c4c:	00000613          	li	a2,0
    80005c50:	00a00593          	li	a1,10
    80005c54:	0009051b          	sext.w	a0,s2
    80005c58:	00000097          	auipc	ra,0x0
    80005c5c:	950080e7          	jalr	-1712(ra) # 800055a8 <_Z8printIntiii>
        printString(" !\n");
    80005c60:	00004517          	auipc	a0,0x4
    80005c64:	a2850513          	addi	a0,a0,-1496 # 80009688 <_ZZ13kprintIntegermE6digits+0x448>
    80005c68:	fffff097          	auipc	ra,0xfffff
    80005c6c:	790080e7          	jalr	1936(ra) # 800053f8 <_Z11printStringPKc>
        time_sleep(sleep_time);
    80005c70:	00090513          	mv	a0,s2
    80005c74:	ffffb097          	auipc	ra,0xffffb
    80005c78:	7b0080e7          	jalr	1968(ra) # 80001424 <_Z10time_sleepm>
    while (--i > 0) {
    80005c7c:	fb9ff06f          	j	80005c34 <_ZL9sleepyRunPv+0x20>
    }
    finished[sleep_time/10-1] = true;
    80005c80:	00a00793          	li	a5,10
    80005c84:	02f95933          	divu	s2,s2,a5
    80005c88:	fff90913          	addi	s2,s2,-1
    80005c8c:	00006797          	auipc	a5,0x6
    80005c90:	d0478793          	addi	a5,a5,-764 # 8000b990 <_ZL8finished>
    80005c94:	01278933          	add	s2,a5,s2
    80005c98:	00100793          	li	a5,1
    80005c9c:	00f90023          	sb	a5,0(s2)
}
    80005ca0:	01813083          	ld	ra,24(sp)
    80005ca4:	01013403          	ld	s0,16(sp)
    80005ca8:	00813483          	ld	s1,8(sp)
    80005cac:	00013903          	ld	s2,0(sp)
    80005cb0:	02010113          	addi	sp,sp,32
    80005cb4:	00008067          	ret

0000000080005cb8 <_Z12testSleepingv>:

void testSleeping() {
    80005cb8:	fc010113          	addi	sp,sp,-64
    80005cbc:	02113c23          	sd	ra,56(sp)
    80005cc0:	02813823          	sd	s0,48(sp)
    80005cc4:	02913423          	sd	s1,40(sp)
    80005cc8:	04010413          	addi	s0,sp,64
    const int sleepy_thread_count = 2;
    time_t sleep_times[sleepy_thread_count] = {10, 20};
    80005ccc:	00a00793          	li	a5,10
    80005cd0:	fcf43823          	sd	a5,-48(s0)
    80005cd4:	01400793          	li	a5,20
    80005cd8:	fcf43c23          	sd	a5,-40(s0)
    thread_t sleepyThread[sleepy_thread_count];

    for (int i = 0; i < sleepy_thread_count; i++) {
    80005cdc:	00000493          	li	s1,0
    80005ce0:	02c0006f          	j	80005d0c <_Z12testSleepingv+0x54>
        thread_create(&sleepyThread[i], sleepyRun, sleep_times + i);
    80005ce4:	00349793          	slli	a5,s1,0x3
    80005ce8:	fd040613          	addi	a2,s0,-48
    80005cec:	00f60633          	add	a2,a2,a5
    80005cf0:	00000597          	auipc	a1,0x0
    80005cf4:	f2458593          	addi	a1,a1,-220 # 80005c14 <_ZL9sleepyRunPv>
    80005cf8:	fc040513          	addi	a0,s0,-64
    80005cfc:	00f50533          	add	a0,a0,a5
    80005d00:	ffffb097          	auipc	ra,0xffffb
    80005d04:	4f4080e7          	jalr	1268(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < sleepy_thread_count; i++) {
    80005d08:	0014849b          	addiw	s1,s1,1
    80005d0c:	00100793          	li	a5,1
    80005d10:	fc97dae3          	bge	a5,s1,80005ce4 <_Z12testSleepingv+0x2c>
    }

    while (!(finished[0] && finished[1])) {}
    80005d14:	00006797          	auipc	a5,0x6
    80005d18:	c7c7c783          	lbu	a5,-900(a5) # 8000b990 <_ZL8finished>
    80005d1c:	fe078ce3          	beqz	a5,80005d14 <_Z12testSleepingv+0x5c>
    80005d20:	00006797          	auipc	a5,0x6
    80005d24:	c717c783          	lbu	a5,-911(a5) # 8000b991 <_ZL8finished+0x1>
    80005d28:	fe0786e3          	beqz	a5,80005d14 <_Z12testSleepingv+0x5c>
}
    80005d2c:	03813083          	ld	ra,56(sp)
    80005d30:	03013403          	ld	s0,48(sp)
    80005d34:	02813483          	ld	s1,40(sp)
    80005d38:	04010113          	addi	sp,sp,64
    80005d3c:	00008067          	ret

0000000080005d40 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80005d40:	fe010113          	addi	sp,sp,-32
    80005d44:	00113c23          	sd	ra,24(sp)
    80005d48:	00813823          	sd	s0,16(sp)
    80005d4c:	00913423          	sd	s1,8(sp)
    80005d50:	01213023          	sd	s2,0(sp)
    80005d54:	02010413          	addi	s0,sp,32
    80005d58:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80005d5c:	00100793          	li	a5,1
    80005d60:	02a7f863          	bgeu	a5,a0,80005d90 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80005d64:	00a00793          	li	a5,10
    80005d68:	02f577b3          	remu	a5,a0,a5
    80005d6c:	02078e63          	beqz	a5,80005da8 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80005d70:	fff48513          	addi	a0,s1,-1
    80005d74:	00000097          	auipc	ra,0x0
    80005d78:	fcc080e7          	jalr	-52(ra) # 80005d40 <_ZL9fibonaccim>
    80005d7c:	00050913          	mv	s2,a0
    80005d80:	ffe48513          	addi	a0,s1,-2
    80005d84:	00000097          	auipc	ra,0x0
    80005d88:	fbc080e7          	jalr	-68(ra) # 80005d40 <_ZL9fibonaccim>
    80005d8c:	00a90533          	add	a0,s2,a0
}
    80005d90:	01813083          	ld	ra,24(sp)
    80005d94:	01013403          	ld	s0,16(sp)
    80005d98:	00813483          	ld	s1,8(sp)
    80005d9c:	00013903          	ld	s2,0(sp)
    80005da0:	02010113          	addi	sp,sp,32
    80005da4:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80005da8:	ffffb097          	auipc	ra,0xffffb
    80005dac:	4d0080e7          	jalr	1232(ra) # 80001278 <_Z15thread_dispatchv>
    80005db0:	fc1ff06f          	j	80005d70 <_ZL9fibonaccim+0x30>

0000000080005db4 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80005db4:	fe010113          	addi	sp,sp,-32
    80005db8:	00113c23          	sd	ra,24(sp)
    80005dbc:	00813823          	sd	s0,16(sp)
    80005dc0:	00913423          	sd	s1,8(sp)
    80005dc4:	01213023          	sd	s2,0(sp)
    80005dc8:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80005dcc:	00a00493          	li	s1,10
    80005dd0:	0400006f          	j	80005e10 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80005dd4:	00003517          	auipc	a0,0x3
    80005dd8:	28c50513          	addi	a0,a0,652 # 80009060 <CONSOLE_STATUS+0x50>
    80005ddc:	fffff097          	auipc	ra,0xfffff
    80005de0:	61c080e7          	jalr	1564(ra) # 800053f8 <_Z11printStringPKc>
    80005de4:	00000613          	li	a2,0
    80005de8:	00a00593          	li	a1,10
    80005dec:	00048513          	mv	a0,s1
    80005df0:	fffff097          	auipc	ra,0xfffff
    80005df4:	7b8080e7          	jalr	1976(ra) # 800055a8 <_Z8printIntiii>
    80005df8:	00003517          	auipc	a0,0x3
    80005dfc:	75050513          	addi	a0,a0,1872 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80005e00:	fffff097          	auipc	ra,0xfffff
    80005e04:	5f8080e7          	jalr	1528(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80005e08:	0014849b          	addiw	s1,s1,1
    80005e0c:	0ff4f493          	andi	s1,s1,255
    80005e10:	00c00793          	li	a5,12
    80005e14:	fc97f0e3          	bgeu	a5,s1,80005dd4 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    80005e18:	00003517          	auipc	a0,0x3
    80005e1c:	55850513          	addi	a0,a0,1368 # 80009370 <_ZZ13kprintIntegermE6digits+0x130>
    80005e20:	fffff097          	auipc	ra,0xfffff
    80005e24:	5d8080e7          	jalr	1496(ra) # 800053f8 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80005e28:	00500313          	li	t1,5
    thread_dispatch();
    80005e2c:	ffffb097          	auipc	ra,0xffffb
    80005e30:	44c080e7          	jalr	1100(ra) # 80001278 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80005e34:	01000513          	li	a0,16
    80005e38:	00000097          	auipc	ra,0x0
    80005e3c:	f08080e7          	jalr	-248(ra) # 80005d40 <_ZL9fibonaccim>
    80005e40:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80005e44:	00003517          	auipc	a0,0x3
    80005e48:	23450513          	addi	a0,a0,564 # 80009078 <CONSOLE_STATUS+0x68>
    80005e4c:	fffff097          	auipc	ra,0xfffff
    80005e50:	5ac080e7          	jalr	1452(ra) # 800053f8 <_Z11printStringPKc>
    80005e54:	00000613          	li	a2,0
    80005e58:	00a00593          	li	a1,10
    80005e5c:	0009051b          	sext.w	a0,s2
    80005e60:	fffff097          	auipc	ra,0xfffff
    80005e64:	748080e7          	jalr	1864(ra) # 800055a8 <_Z8printIntiii>
    80005e68:	00003517          	auipc	a0,0x3
    80005e6c:	6e050513          	addi	a0,a0,1760 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80005e70:	fffff097          	auipc	ra,0xfffff
    80005e74:	588080e7          	jalr	1416(ra) # 800053f8 <_Z11printStringPKc>
    80005e78:	0400006f          	j	80005eb8 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80005e7c:	00003517          	auipc	a0,0x3
    80005e80:	1e450513          	addi	a0,a0,484 # 80009060 <CONSOLE_STATUS+0x50>
    80005e84:	fffff097          	auipc	ra,0xfffff
    80005e88:	574080e7          	jalr	1396(ra) # 800053f8 <_Z11printStringPKc>
    80005e8c:	00000613          	li	a2,0
    80005e90:	00a00593          	li	a1,10
    80005e94:	00048513          	mv	a0,s1
    80005e98:	fffff097          	auipc	ra,0xfffff
    80005e9c:	710080e7          	jalr	1808(ra) # 800055a8 <_Z8printIntiii>
    80005ea0:	00003517          	auipc	a0,0x3
    80005ea4:	6a850513          	addi	a0,a0,1704 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80005ea8:	fffff097          	auipc	ra,0xfffff
    80005eac:	550080e7          	jalr	1360(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80005eb0:	0014849b          	addiw	s1,s1,1
    80005eb4:	0ff4f493          	andi	s1,s1,255
    80005eb8:	00f00793          	li	a5,15
    80005ebc:	fc97f0e3          	bgeu	a5,s1,80005e7c <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80005ec0:	00003517          	auipc	a0,0x3
    80005ec4:	4c050513          	addi	a0,a0,1216 # 80009380 <_ZZ13kprintIntegermE6digits+0x140>
    80005ec8:	fffff097          	auipc	ra,0xfffff
    80005ecc:	530080e7          	jalr	1328(ra) # 800053f8 <_Z11printStringPKc>
    finishedD = true;
    80005ed0:	00100793          	li	a5,1
    80005ed4:	00006717          	auipc	a4,0x6
    80005ed8:	aaf70f23          	sb	a5,-1346(a4) # 8000b992 <_ZL9finishedD>
    thread_dispatch();
    80005edc:	ffffb097          	auipc	ra,0xffffb
    80005ee0:	39c080e7          	jalr	924(ra) # 80001278 <_Z15thread_dispatchv>
}
    80005ee4:	01813083          	ld	ra,24(sp)
    80005ee8:	01013403          	ld	s0,16(sp)
    80005eec:	00813483          	ld	s1,8(sp)
    80005ef0:	00013903          	ld	s2,0(sp)
    80005ef4:	02010113          	addi	sp,sp,32
    80005ef8:	00008067          	ret

0000000080005efc <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80005efc:	fe010113          	addi	sp,sp,-32
    80005f00:	00113c23          	sd	ra,24(sp)
    80005f04:	00813823          	sd	s0,16(sp)
    80005f08:	00913423          	sd	s1,8(sp)
    80005f0c:	01213023          	sd	s2,0(sp)
    80005f10:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80005f14:	00000493          	li	s1,0
    80005f18:	0400006f          	j	80005f58 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80005f1c:	00003517          	auipc	a0,0x3
    80005f20:	11450513          	addi	a0,a0,276 # 80009030 <CONSOLE_STATUS+0x20>
    80005f24:	fffff097          	auipc	ra,0xfffff
    80005f28:	4d4080e7          	jalr	1236(ra) # 800053f8 <_Z11printStringPKc>
    80005f2c:	00000613          	li	a2,0
    80005f30:	00a00593          	li	a1,10
    80005f34:	00048513          	mv	a0,s1
    80005f38:	fffff097          	auipc	ra,0xfffff
    80005f3c:	670080e7          	jalr	1648(ra) # 800055a8 <_Z8printIntiii>
    80005f40:	00003517          	auipc	a0,0x3
    80005f44:	60850513          	addi	a0,a0,1544 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80005f48:	fffff097          	auipc	ra,0xfffff
    80005f4c:	4b0080e7          	jalr	1200(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80005f50:	0014849b          	addiw	s1,s1,1
    80005f54:	0ff4f493          	andi	s1,s1,255
    80005f58:	00200793          	li	a5,2
    80005f5c:	fc97f0e3          	bgeu	a5,s1,80005f1c <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80005f60:	00003517          	auipc	a0,0x3
    80005f64:	40050513          	addi	a0,a0,1024 # 80009360 <_ZZ13kprintIntegermE6digits+0x120>
    80005f68:	fffff097          	auipc	ra,0xfffff
    80005f6c:	490080e7          	jalr	1168(ra) # 800053f8 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80005f70:	00700313          	li	t1,7
    thread_dispatch();
    80005f74:	ffffb097          	auipc	ra,0xffffb
    80005f78:	304080e7          	jalr	772(ra) # 80001278 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80005f7c:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80005f80:	00003517          	auipc	a0,0x3
    80005f84:	0c850513          	addi	a0,a0,200 # 80009048 <CONSOLE_STATUS+0x38>
    80005f88:	fffff097          	auipc	ra,0xfffff
    80005f8c:	470080e7          	jalr	1136(ra) # 800053f8 <_Z11printStringPKc>
    80005f90:	00000613          	li	a2,0
    80005f94:	00a00593          	li	a1,10
    80005f98:	0009051b          	sext.w	a0,s2
    80005f9c:	fffff097          	auipc	ra,0xfffff
    80005fa0:	60c080e7          	jalr	1548(ra) # 800055a8 <_Z8printIntiii>
    80005fa4:	00003517          	auipc	a0,0x3
    80005fa8:	5a450513          	addi	a0,a0,1444 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80005fac:	fffff097          	auipc	ra,0xfffff
    80005fb0:	44c080e7          	jalr	1100(ra) # 800053f8 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80005fb4:	00c00513          	li	a0,12
    80005fb8:	00000097          	auipc	ra,0x0
    80005fbc:	d88080e7          	jalr	-632(ra) # 80005d40 <_ZL9fibonaccim>
    80005fc0:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80005fc4:	00003517          	auipc	a0,0x3
    80005fc8:	08c50513          	addi	a0,a0,140 # 80009050 <CONSOLE_STATUS+0x40>
    80005fcc:	fffff097          	auipc	ra,0xfffff
    80005fd0:	42c080e7          	jalr	1068(ra) # 800053f8 <_Z11printStringPKc>
    80005fd4:	00000613          	li	a2,0
    80005fd8:	00a00593          	li	a1,10
    80005fdc:	0009051b          	sext.w	a0,s2
    80005fe0:	fffff097          	auipc	ra,0xfffff
    80005fe4:	5c8080e7          	jalr	1480(ra) # 800055a8 <_Z8printIntiii>
    80005fe8:	00003517          	auipc	a0,0x3
    80005fec:	56050513          	addi	a0,a0,1376 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80005ff0:	fffff097          	auipc	ra,0xfffff
    80005ff4:	408080e7          	jalr	1032(ra) # 800053f8 <_Z11printStringPKc>
    80005ff8:	0400006f          	j	80006038 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80005ffc:	00003517          	auipc	a0,0x3
    80006000:	03450513          	addi	a0,a0,52 # 80009030 <CONSOLE_STATUS+0x20>
    80006004:	fffff097          	auipc	ra,0xfffff
    80006008:	3f4080e7          	jalr	1012(ra) # 800053f8 <_Z11printStringPKc>
    8000600c:	00000613          	li	a2,0
    80006010:	00a00593          	li	a1,10
    80006014:	00048513          	mv	a0,s1
    80006018:	fffff097          	auipc	ra,0xfffff
    8000601c:	590080e7          	jalr	1424(ra) # 800055a8 <_Z8printIntiii>
    80006020:	00003517          	auipc	a0,0x3
    80006024:	52850513          	addi	a0,a0,1320 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80006028:	fffff097          	auipc	ra,0xfffff
    8000602c:	3d0080e7          	jalr	976(ra) # 800053f8 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80006030:	0014849b          	addiw	s1,s1,1
    80006034:	0ff4f493          	andi	s1,s1,255
    80006038:	00500793          	li	a5,5
    8000603c:	fc97f0e3          	bgeu	a5,s1,80005ffc <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    80006040:	00003517          	auipc	a0,0x3
    80006044:	30050513          	addi	a0,a0,768 # 80009340 <_ZZ13kprintIntegermE6digits+0x100>
    80006048:	fffff097          	auipc	ra,0xfffff
    8000604c:	3b0080e7          	jalr	944(ra) # 800053f8 <_Z11printStringPKc>
    finishedC = true;
    80006050:	00100793          	li	a5,1
    80006054:	00006717          	auipc	a4,0x6
    80006058:	92f70fa3          	sb	a5,-1729(a4) # 8000b993 <_ZL9finishedC>
    thread_dispatch();
    8000605c:	ffffb097          	auipc	ra,0xffffb
    80006060:	21c080e7          	jalr	540(ra) # 80001278 <_Z15thread_dispatchv>
}
    80006064:	01813083          	ld	ra,24(sp)
    80006068:	01013403          	ld	s0,16(sp)
    8000606c:	00813483          	ld	s1,8(sp)
    80006070:	00013903          	ld	s2,0(sp)
    80006074:	02010113          	addi	sp,sp,32
    80006078:	00008067          	ret

000000008000607c <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    8000607c:	fe010113          	addi	sp,sp,-32
    80006080:	00113c23          	sd	ra,24(sp)
    80006084:	00813823          	sd	s0,16(sp)
    80006088:	00913423          	sd	s1,8(sp)
    8000608c:	01213023          	sd	s2,0(sp)
    80006090:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80006094:	00000913          	li	s2,0
    80006098:	0400006f          	j	800060d8 <_ZL11workerBodyBPv+0x5c>
            thread_dispatch();
    8000609c:	ffffb097          	auipc	ra,0xffffb
    800060a0:	1dc080e7          	jalr	476(ra) # 80001278 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800060a4:	00148493          	addi	s1,s1,1
    800060a8:	000027b7          	lui	a5,0x2
    800060ac:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800060b0:	0097ee63          	bltu	a5,s1,800060cc <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800060b4:	00000713          	li	a4,0
    800060b8:	000077b7          	lui	a5,0x7
    800060bc:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800060c0:	fce7eee3          	bltu	a5,a4,8000609c <_ZL11workerBodyBPv+0x20>
    800060c4:	00170713          	addi	a4,a4,1
    800060c8:	ff1ff06f          	j	800060b8 <_ZL11workerBodyBPv+0x3c>
        if (i == 10) {
    800060cc:	00a00793          	li	a5,10
    800060d0:	04f90663          	beq	s2,a5,8000611c <_ZL11workerBodyBPv+0xa0>
    for (uint64 i = 0; i < 16; i++) {
    800060d4:	00190913          	addi	s2,s2,1
    800060d8:	00f00793          	li	a5,15
    800060dc:	0527e463          	bltu	a5,s2,80006124 <_ZL11workerBodyBPv+0xa8>
        printString("B: i="); printInt(i); printString("\n");
    800060e0:	00003517          	auipc	a0,0x3
    800060e4:	f4850513          	addi	a0,a0,-184 # 80009028 <CONSOLE_STATUS+0x18>
    800060e8:	fffff097          	auipc	ra,0xfffff
    800060ec:	310080e7          	jalr	784(ra) # 800053f8 <_Z11printStringPKc>
    800060f0:	00000613          	li	a2,0
    800060f4:	00a00593          	li	a1,10
    800060f8:	0009051b          	sext.w	a0,s2
    800060fc:	fffff097          	auipc	ra,0xfffff
    80006100:	4ac080e7          	jalr	1196(ra) # 800055a8 <_Z8printIntiii>
    80006104:	00003517          	auipc	a0,0x3
    80006108:	44450513          	addi	a0,a0,1092 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    8000610c:	fffff097          	auipc	ra,0xfffff
    80006110:	2ec080e7          	jalr	748(ra) # 800053f8 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80006114:	00000493          	li	s1,0
    80006118:	f91ff06f          	j	800060a8 <_ZL11workerBodyBPv+0x2c>
            asm volatile("csrr t6, sepc");
    8000611c:	14102ff3          	csrr	t6,sepc
    80006120:	fb5ff06f          	j	800060d4 <_ZL11workerBodyBPv+0x58>
    printString("B finished!\n");
    80006124:	00003517          	auipc	a0,0x3
    80006128:	22c50513          	addi	a0,a0,556 # 80009350 <_ZZ13kprintIntegermE6digits+0x110>
    8000612c:	fffff097          	auipc	ra,0xfffff
    80006130:	2cc080e7          	jalr	716(ra) # 800053f8 <_Z11printStringPKc>
    finishedB = true;
    80006134:	00100793          	li	a5,1
    80006138:	00006717          	auipc	a4,0x6
    8000613c:	84f70e23          	sb	a5,-1956(a4) # 8000b994 <_ZL9finishedB>
    thread_dispatch();
    80006140:	ffffb097          	auipc	ra,0xffffb
    80006144:	138080e7          	jalr	312(ra) # 80001278 <_Z15thread_dispatchv>
}
    80006148:	01813083          	ld	ra,24(sp)
    8000614c:	01013403          	ld	s0,16(sp)
    80006150:	00813483          	ld	s1,8(sp)
    80006154:	00013903          	ld	s2,0(sp)
    80006158:	02010113          	addi	sp,sp,32
    8000615c:	00008067          	ret

0000000080006160 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    80006160:	fe010113          	addi	sp,sp,-32
    80006164:	00113c23          	sd	ra,24(sp)
    80006168:	00813823          	sd	s0,16(sp)
    8000616c:	00913423          	sd	s1,8(sp)
    80006170:	01213023          	sd	s2,0(sp)
    80006174:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80006178:	00000913          	li	s2,0
    8000617c:	0380006f          	j	800061b4 <_ZL11workerBodyAPv+0x54>
            thread_dispatch();
    80006180:	ffffb097          	auipc	ra,0xffffb
    80006184:	0f8080e7          	jalr	248(ra) # 80001278 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80006188:	00148493          	addi	s1,s1,1
    8000618c:	000027b7          	lui	a5,0x2
    80006190:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80006194:	0097ee63          	bltu	a5,s1,800061b0 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80006198:	00000713          	li	a4,0
    8000619c:	000077b7          	lui	a5,0x7
    800061a0:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800061a4:	fce7eee3          	bltu	a5,a4,80006180 <_ZL11workerBodyAPv+0x20>
    800061a8:	00170713          	addi	a4,a4,1
    800061ac:	ff1ff06f          	j	8000619c <_ZL11workerBodyAPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    800061b0:	00190913          	addi	s2,s2,1
    800061b4:	00900793          	li	a5,9
    800061b8:	0527e063          	bltu	a5,s2,800061f8 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    800061bc:	00003517          	auipc	a0,0x3
    800061c0:	e6450513          	addi	a0,a0,-412 # 80009020 <CONSOLE_STATUS+0x10>
    800061c4:	fffff097          	auipc	ra,0xfffff
    800061c8:	234080e7          	jalr	564(ra) # 800053f8 <_Z11printStringPKc>
    800061cc:	00000613          	li	a2,0
    800061d0:	00a00593          	li	a1,10
    800061d4:	0009051b          	sext.w	a0,s2
    800061d8:	fffff097          	auipc	ra,0xfffff
    800061dc:	3d0080e7          	jalr	976(ra) # 800055a8 <_Z8printIntiii>
    800061e0:	00003517          	auipc	a0,0x3
    800061e4:	36850513          	addi	a0,a0,872 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800061e8:	fffff097          	auipc	ra,0xfffff
    800061ec:	210080e7          	jalr	528(ra) # 800053f8 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800061f0:	00000493          	li	s1,0
    800061f4:	f99ff06f          	j	8000618c <_ZL11workerBodyAPv+0x2c>
    printString("A finished!\n");
    800061f8:	00003517          	auipc	a0,0x3
    800061fc:	14850513          	addi	a0,a0,328 # 80009340 <_ZZ13kprintIntegermE6digits+0x100>
    80006200:	fffff097          	auipc	ra,0xfffff
    80006204:	1f8080e7          	jalr	504(ra) # 800053f8 <_Z11printStringPKc>
    finishedA = true;
    80006208:	00100793          	li	a5,1
    8000620c:	00005717          	auipc	a4,0x5
    80006210:	78f704a3          	sb	a5,1929(a4) # 8000b995 <_ZL9finishedA>
}
    80006214:	01813083          	ld	ra,24(sp)
    80006218:	01013403          	ld	s0,16(sp)
    8000621c:	00813483          	ld	s1,8(sp)
    80006220:	00013903          	ld	s2,0(sp)
    80006224:	02010113          	addi	sp,sp,32
    80006228:	00008067          	ret

000000008000622c <_Z16System_Mode_testv>:


void System_Mode_test() {
    8000622c:	fd010113          	addi	sp,sp,-48
    80006230:	02113423          	sd	ra,40(sp)
    80006234:	02813023          	sd	s0,32(sp)
    80006238:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    8000623c:	00000613          	li	a2,0
    80006240:	00000597          	auipc	a1,0x0
    80006244:	f2058593          	addi	a1,a1,-224 # 80006160 <_ZL11workerBodyAPv>
    80006248:	fd040513          	addi	a0,s0,-48
    8000624c:	ffffb097          	auipc	ra,0xffffb
    80006250:	fa8080e7          	jalr	-88(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80006254:	00003517          	auipc	a0,0x3
    80006258:	13c50513          	addi	a0,a0,316 # 80009390 <_ZZ13kprintIntegermE6digits+0x150>
    8000625c:	fffff097          	auipc	ra,0xfffff
    80006260:	19c080e7          	jalr	412(ra) # 800053f8 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80006264:	00000613          	li	a2,0
    80006268:	00000597          	auipc	a1,0x0
    8000626c:	e1458593          	addi	a1,a1,-492 # 8000607c <_ZL11workerBodyBPv>
    80006270:	fd840513          	addi	a0,s0,-40
    80006274:	ffffb097          	auipc	ra,0xffffb
    80006278:	f80080e7          	jalr	-128(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    8000627c:	00003517          	auipc	a0,0x3
    80006280:	12c50513          	addi	a0,a0,300 # 800093a8 <_ZZ13kprintIntegermE6digits+0x168>
    80006284:	fffff097          	auipc	ra,0xfffff
    80006288:	174080e7          	jalr	372(ra) # 800053f8 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    8000628c:	00000613          	li	a2,0
    80006290:	00000597          	auipc	a1,0x0
    80006294:	c6c58593          	addi	a1,a1,-916 # 80005efc <_ZL11workerBodyCPv>
    80006298:	fe040513          	addi	a0,s0,-32
    8000629c:	ffffb097          	auipc	ra,0xffffb
    800062a0:	f58080e7          	jalr	-168(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    800062a4:	00003517          	auipc	a0,0x3
    800062a8:	11c50513          	addi	a0,a0,284 # 800093c0 <_ZZ13kprintIntegermE6digits+0x180>
    800062ac:	fffff097          	auipc	ra,0xfffff
    800062b0:	14c080e7          	jalr	332(ra) # 800053f8 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    800062b4:	00000613          	li	a2,0
    800062b8:	00000597          	auipc	a1,0x0
    800062bc:	afc58593          	addi	a1,a1,-1284 # 80005db4 <_ZL11workerBodyDPv>
    800062c0:	fe840513          	addi	a0,s0,-24
    800062c4:	ffffb097          	auipc	ra,0xffffb
    800062c8:	f30080e7          	jalr	-208(ra) # 800011f4 <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    800062cc:	00003517          	auipc	a0,0x3
    800062d0:	10c50513          	addi	a0,a0,268 # 800093d8 <_ZZ13kprintIntegermE6digits+0x198>
    800062d4:	fffff097          	auipc	ra,0xfffff
    800062d8:	124080e7          	jalr	292(ra) # 800053f8 <_Z11printStringPKc>
    800062dc:	00c0006f          	j	800062e8 <_Z16System_Mode_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    800062e0:	ffffb097          	auipc	ra,0xffffb
    800062e4:	f98080e7          	jalr	-104(ra) # 80001278 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    800062e8:	00005797          	auipc	a5,0x5
    800062ec:	6ad7c783          	lbu	a5,1709(a5) # 8000b995 <_ZL9finishedA>
    800062f0:	fe0788e3          	beqz	a5,800062e0 <_Z16System_Mode_testv+0xb4>
    800062f4:	00005797          	auipc	a5,0x5
    800062f8:	6a07c783          	lbu	a5,1696(a5) # 8000b994 <_ZL9finishedB>
    800062fc:	fe0782e3          	beqz	a5,800062e0 <_Z16System_Mode_testv+0xb4>
    80006300:	00005797          	auipc	a5,0x5
    80006304:	6937c783          	lbu	a5,1683(a5) # 8000b993 <_ZL9finishedC>
    80006308:	fc078ce3          	beqz	a5,800062e0 <_Z16System_Mode_testv+0xb4>
    8000630c:	00005797          	auipc	a5,0x5
    80006310:	6867c783          	lbu	a5,1670(a5) # 8000b992 <_ZL9finishedD>
    80006314:	fc0786e3          	beqz	a5,800062e0 <_Z16System_Mode_testv+0xb4>
    }

}
    80006318:	02813083          	ld	ra,40(sp)
    8000631c:	02013403          	ld	s0,32(sp)
    80006320:	03010113          	addi	sp,sp,48
    80006324:	00008067          	ret

0000000080006328 <_ZN6BufferC1Ei>:
#include "buffer.hpp"

Buffer::Buffer(int _cap) : cap(_cap + 1), head(0), tail(0) {
    80006328:	fe010113          	addi	sp,sp,-32
    8000632c:	00113c23          	sd	ra,24(sp)
    80006330:	00813823          	sd	s0,16(sp)
    80006334:	00913423          	sd	s1,8(sp)
    80006338:	01213023          	sd	s2,0(sp)
    8000633c:	02010413          	addi	s0,sp,32
    80006340:	00050493          	mv	s1,a0
    80006344:	00058913          	mv	s2,a1
    80006348:	0015879b          	addiw	a5,a1,1
    8000634c:	0007851b          	sext.w	a0,a5
    80006350:	00f4a023          	sw	a5,0(s1)
    80006354:	0004a823          	sw	zero,16(s1)
    80006358:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    8000635c:	00251513          	slli	a0,a0,0x2
    80006360:	ffffb097          	auipc	ra,0xffffb
    80006364:	e10080e7          	jalr	-496(ra) # 80001170 <_Z9mem_allocm>
    80006368:	00a4b423          	sd	a0,8(s1)
    sem_open(&itemAvailable, 0);
    8000636c:	00000593          	li	a1,0
    80006370:	02048513          	addi	a0,s1,32
    80006374:	ffffb097          	auipc	ra,0xffffb
    80006378:	f3c080e7          	jalr	-196(ra) # 800012b0 <_Z8sem_openPP4_semj>
    sem_open(&spaceAvailable, _cap);
    8000637c:	00090593          	mv	a1,s2
    80006380:	01848513          	addi	a0,s1,24
    80006384:	ffffb097          	auipc	ra,0xffffb
    80006388:	f2c080e7          	jalr	-212(ra) # 800012b0 <_Z8sem_openPP4_semj>
    sem_open(&mutexHead, 1);
    8000638c:	00100593          	li	a1,1
    80006390:	02848513          	addi	a0,s1,40
    80006394:	ffffb097          	auipc	ra,0xffffb
    80006398:	f1c080e7          	jalr	-228(ra) # 800012b0 <_Z8sem_openPP4_semj>
    sem_open(&mutexTail, 1);
    8000639c:	00100593          	li	a1,1
    800063a0:	03048513          	addi	a0,s1,48
    800063a4:	ffffb097          	auipc	ra,0xffffb
    800063a8:	f0c080e7          	jalr	-244(ra) # 800012b0 <_Z8sem_openPP4_semj>
}
    800063ac:	01813083          	ld	ra,24(sp)
    800063b0:	01013403          	ld	s0,16(sp)
    800063b4:	00813483          	ld	s1,8(sp)
    800063b8:	00013903          	ld	s2,0(sp)
    800063bc:	02010113          	addi	sp,sp,32
    800063c0:	00008067          	ret

00000000800063c4 <_ZN6Buffer3putEi>:
    sem_close(spaceAvailable);
    sem_close(mutexTail);
    sem_close(mutexHead);
}

void Buffer::put(int val) {
    800063c4:	fe010113          	addi	sp,sp,-32
    800063c8:	00113c23          	sd	ra,24(sp)
    800063cc:	00813823          	sd	s0,16(sp)
    800063d0:	00913423          	sd	s1,8(sp)
    800063d4:	01213023          	sd	s2,0(sp)
    800063d8:	02010413          	addi	s0,sp,32
    800063dc:	00050493          	mv	s1,a0
    800063e0:	00058913          	mv	s2,a1
    sem_wait(spaceAvailable);
    800063e4:	01853503          	ld	a0,24(a0)
    800063e8:	ffffb097          	auipc	ra,0xffffb
    800063ec:	f44080e7          	jalr	-188(ra) # 8000132c <_Z8sem_waitP4_sem>

    sem_wait(mutexTail);
    800063f0:	0304b503          	ld	a0,48(s1)
    800063f4:	ffffb097          	auipc	ra,0xffffb
    800063f8:	f38080e7          	jalr	-200(ra) # 8000132c <_Z8sem_waitP4_sem>
    buffer[tail] = val;
    800063fc:	0084b783          	ld	a5,8(s1)
    80006400:	0144a703          	lw	a4,20(s1)
    80006404:	00271713          	slli	a4,a4,0x2
    80006408:	00e787b3          	add	a5,a5,a4
    8000640c:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    80006410:	0144a783          	lw	a5,20(s1)
    80006414:	0017879b          	addiw	a5,a5,1
    80006418:	0004a703          	lw	a4,0(s1)
    8000641c:	02e7e7bb          	remw	a5,a5,a4
    80006420:	00f4aa23          	sw	a5,20(s1)
    sem_signal(mutexTail);
    80006424:	0304b503          	ld	a0,48(s1)
    80006428:	ffffb097          	auipc	ra,0xffffb
    8000642c:	f40080e7          	jalr	-192(ra) # 80001368 <_Z10sem_signalP4_sem>

    sem_signal(itemAvailable);
    80006430:	0204b503          	ld	a0,32(s1)
    80006434:	ffffb097          	auipc	ra,0xffffb
    80006438:	f34080e7          	jalr	-204(ra) # 80001368 <_Z10sem_signalP4_sem>

}
    8000643c:	01813083          	ld	ra,24(sp)
    80006440:	01013403          	ld	s0,16(sp)
    80006444:	00813483          	ld	s1,8(sp)
    80006448:	00013903          	ld	s2,0(sp)
    8000644c:	02010113          	addi	sp,sp,32
    80006450:	00008067          	ret

0000000080006454 <_ZN6Buffer3getEv>:

int Buffer::get() {
    80006454:	fe010113          	addi	sp,sp,-32
    80006458:	00113c23          	sd	ra,24(sp)
    8000645c:	00813823          	sd	s0,16(sp)
    80006460:	00913423          	sd	s1,8(sp)
    80006464:	01213023          	sd	s2,0(sp)
    80006468:	02010413          	addi	s0,sp,32
    8000646c:	00050493          	mv	s1,a0
    sem_wait(itemAvailable);
    80006470:	02053503          	ld	a0,32(a0)
    80006474:	ffffb097          	auipc	ra,0xffffb
    80006478:	eb8080e7          	jalr	-328(ra) # 8000132c <_Z8sem_waitP4_sem>

    sem_wait(mutexHead);
    8000647c:	0284b503          	ld	a0,40(s1)
    80006480:	ffffb097          	auipc	ra,0xffffb
    80006484:	eac080e7          	jalr	-340(ra) # 8000132c <_Z8sem_waitP4_sem>

    int ret = buffer[head];
    80006488:	0084b703          	ld	a4,8(s1)
    8000648c:	0104a783          	lw	a5,16(s1)
    80006490:	00279693          	slli	a3,a5,0x2
    80006494:	00d70733          	add	a4,a4,a3
    80006498:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    8000649c:	0017879b          	addiw	a5,a5,1
    800064a0:	0004a703          	lw	a4,0(s1)
    800064a4:	02e7e7bb          	remw	a5,a5,a4
    800064a8:	00f4a823          	sw	a5,16(s1)
    sem_signal(mutexHead);
    800064ac:	0284b503          	ld	a0,40(s1)
    800064b0:	ffffb097          	auipc	ra,0xffffb
    800064b4:	eb8080e7          	jalr	-328(ra) # 80001368 <_Z10sem_signalP4_sem>

    sem_signal(spaceAvailable);
    800064b8:	0184b503          	ld	a0,24(s1)
    800064bc:	ffffb097          	auipc	ra,0xffffb
    800064c0:	eac080e7          	jalr	-340(ra) # 80001368 <_Z10sem_signalP4_sem>

    return ret;
}
    800064c4:	00090513          	mv	a0,s2
    800064c8:	01813083          	ld	ra,24(sp)
    800064cc:	01013403          	ld	s0,16(sp)
    800064d0:	00813483          	ld	s1,8(sp)
    800064d4:	00013903          	ld	s2,0(sp)
    800064d8:	02010113          	addi	sp,sp,32
    800064dc:	00008067          	ret

00000000800064e0 <_ZN6Buffer6getCntEv>:

int Buffer::getCnt() {
    800064e0:	fe010113          	addi	sp,sp,-32
    800064e4:	00113c23          	sd	ra,24(sp)
    800064e8:	00813823          	sd	s0,16(sp)
    800064ec:	00913423          	sd	s1,8(sp)
    800064f0:	01213023          	sd	s2,0(sp)
    800064f4:	02010413          	addi	s0,sp,32
    800064f8:	00050493          	mv	s1,a0
    int ret;

    sem_wait(mutexHead);
    800064fc:	02853503          	ld	a0,40(a0)
    80006500:	ffffb097          	auipc	ra,0xffffb
    80006504:	e2c080e7          	jalr	-468(ra) # 8000132c <_Z8sem_waitP4_sem>
    sem_wait(mutexTail);
    80006508:	0304b503          	ld	a0,48(s1)
    8000650c:	ffffb097          	auipc	ra,0xffffb
    80006510:	e20080e7          	jalr	-480(ra) # 8000132c <_Z8sem_waitP4_sem>

    if (tail >= head) {
    80006514:	0144a783          	lw	a5,20(s1)
    80006518:	0104a903          	lw	s2,16(s1)
    8000651c:	0327ce63          	blt	a5,s2,80006558 <_ZN6Buffer6getCntEv+0x78>
        ret = tail - head;
    80006520:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    sem_signal(mutexTail);
    80006524:	0304b503          	ld	a0,48(s1)
    80006528:	ffffb097          	auipc	ra,0xffffb
    8000652c:	e40080e7          	jalr	-448(ra) # 80001368 <_Z10sem_signalP4_sem>
    sem_signal(mutexHead);
    80006530:	0284b503          	ld	a0,40(s1)
    80006534:	ffffb097          	auipc	ra,0xffffb
    80006538:	e34080e7          	jalr	-460(ra) # 80001368 <_Z10sem_signalP4_sem>

    return ret;
}
    8000653c:	00090513          	mv	a0,s2
    80006540:	01813083          	ld	ra,24(sp)
    80006544:	01013403          	ld	s0,16(sp)
    80006548:	00813483          	ld	s1,8(sp)
    8000654c:	00013903          	ld	s2,0(sp)
    80006550:	02010113          	addi	sp,sp,32
    80006554:	00008067          	ret
        ret = cap - head + tail;
    80006558:	0004a703          	lw	a4,0(s1)
    8000655c:	4127093b          	subw	s2,a4,s2
    80006560:	00f9093b          	addw	s2,s2,a5
    80006564:	fc1ff06f          	j	80006524 <_ZN6Buffer6getCntEv+0x44>

0000000080006568 <_ZN6BufferD1Ev>:
Buffer::~Buffer() {
    80006568:	fe010113          	addi	sp,sp,-32
    8000656c:	00113c23          	sd	ra,24(sp)
    80006570:	00813823          	sd	s0,16(sp)
    80006574:	00913423          	sd	s1,8(sp)
    80006578:	02010413          	addi	s0,sp,32
    8000657c:	00050493          	mv	s1,a0
    putc('\n');
    80006580:	00a00513          	li	a0,10
    80006584:	ffffb097          	auipc	ra,0xffffb
    80006588:	ef8080e7          	jalr	-264(ra) # 8000147c <_Z4putcc>
    printString("Buffer deleted!\n");
    8000658c:	00003517          	auipc	a0,0x3
    80006590:	e6450513          	addi	a0,a0,-412 # 800093f0 <_ZZ13kprintIntegermE6digits+0x1b0>
    80006594:	fffff097          	auipc	ra,0xfffff
    80006598:	e64080e7          	jalr	-412(ra) # 800053f8 <_Z11printStringPKc>
    while (getCnt() > 0) {
    8000659c:	00048513          	mv	a0,s1
    800065a0:	00000097          	auipc	ra,0x0
    800065a4:	f40080e7          	jalr	-192(ra) # 800064e0 <_ZN6Buffer6getCntEv>
    800065a8:	02a05c63          	blez	a0,800065e0 <_ZN6BufferD1Ev+0x78>
        char ch = buffer[head];
    800065ac:	0084b783          	ld	a5,8(s1)
    800065b0:	0104a703          	lw	a4,16(s1)
    800065b4:	00271713          	slli	a4,a4,0x2
    800065b8:	00e787b3          	add	a5,a5,a4
        putc(ch);
    800065bc:	0007c503          	lbu	a0,0(a5)
    800065c0:	ffffb097          	auipc	ra,0xffffb
    800065c4:	ebc080e7          	jalr	-324(ra) # 8000147c <_Z4putcc>
        head = (head + 1) % cap;
    800065c8:	0104a783          	lw	a5,16(s1)
    800065cc:	0017879b          	addiw	a5,a5,1
    800065d0:	0004a703          	lw	a4,0(s1)
    800065d4:	02e7e7bb          	remw	a5,a5,a4
    800065d8:	00f4a823          	sw	a5,16(s1)
    while (getCnt() > 0) {
    800065dc:	fc1ff06f          	j	8000659c <_ZN6BufferD1Ev+0x34>
    putc('!');
    800065e0:	02100513          	li	a0,33
    800065e4:	ffffb097          	auipc	ra,0xffffb
    800065e8:	e98080e7          	jalr	-360(ra) # 8000147c <_Z4putcc>
    putc('\n');
    800065ec:	00a00513          	li	a0,10
    800065f0:	ffffb097          	auipc	ra,0xffffb
    800065f4:	e8c080e7          	jalr	-372(ra) # 8000147c <_Z4putcc>
    mem_free(buffer);
    800065f8:	0084b503          	ld	a0,8(s1)
    800065fc:	ffffb097          	auipc	ra,0xffffb
    80006600:	bb0080e7          	jalr	-1104(ra) # 800011ac <_Z8mem_freePv>
    sem_close(itemAvailable);
    80006604:	0204b503          	ld	a0,32(s1)
    80006608:	ffffb097          	auipc	ra,0xffffb
    8000660c:	ce8080e7          	jalr	-792(ra) # 800012f0 <_Z9sem_closeP4_sem>
    sem_close(spaceAvailable);
    80006610:	0184b503          	ld	a0,24(s1)
    80006614:	ffffb097          	auipc	ra,0xffffb
    80006618:	cdc080e7          	jalr	-804(ra) # 800012f0 <_Z9sem_closeP4_sem>
    sem_close(mutexTail);
    8000661c:	0304b503          	ld	a0,48(s1)
    80006620:	ffffb097          	auipc	ra,0xffffb
    80006624:	cd0080e7          	jalr	-816(ra) # 800012f0 <_Z9sem_closeP4_sem>
    sem_close(mutexHead);
    80006628:	0284b503          	ld	a0,40(s1)
    8000662c:	ffffb097          	auipc	ra,0xffffb
    80006630:	cc4080e7          	jalr	-828(ra) # 800012f0 <_Z9sem_closeP4_sem>
}
    80006634:	01813083          	ld	ra,24(sp)
    80006638:	01013403          	ld	s0,16(sp)
    8000663c:	00813483          	ld	s1,8(sp)
    80006640:	02010113          	addi	sp,sp,32
    80006644:	00008067          	ret

0000000080006648 <start>:
    80006648:	ff010113          	addi	sp,sp,-16
    8000664c:	00813423          	sd	s0,8(sp)
    80006650:	01010413          	addi	s0,sp,16
    80006654:	300027f3          	csrr	a5,mstatus
    80006658:	ffffe737          	lui	a4,0xffffe
    8000665c:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff1bff>
    80006660:	00e7f7b3          	and	a5,a5,a4
    80006664:	00001737          	lui	a4,0x1
    80006668:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    8000666c:	00e7e7b3          	or	a5,a5,a4
    80006670:	30079073          	csrw	mstatus,a5
    80006674:	00000797          	auipc	a5,0x0
    80006678:	16078793          	addi	a5,a5,352 # 800067d4 <system_main>
    8000667c:	34179073          	csrw	mepc,a5
    80006680:	00000793          	li	a5,0
    80006684:	18079073          	csrw	satp,a5
    80006688:	000107b7          	lui	a5,0x10
    8000668c:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80006690:	30279073          	csrw	medeleg,a5
    80006694:	30379073          	csrw	mideleg,a5
    80006698:	104027f3          	csrr	a5,sie
    8000669c:	2227e793          	ori	a5,a5,546
    800066a0:	10479073          	csrw	sie,a5
    800066a4:	fff00793          	li	a5,-1
    800066a8:	00a7d793          	srli	a5,a5,0xa
    800066ac:	3b079073          	csrw	pmpaddr0,a5
    800066b0:	00f00793          	li	a5,15
    800066b4:	3a079073          	csrw	pmpcfg0,a5
    800066b8:	f14027f3          	csrr	a5,mhartid
    800066bc:	0200c737          	lui	a4,0x200c
    800066c0:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800066c4:	0007869b          	sext.w	a3,a5
    800066c8:	00269713          	slli	a4,a3,0x2
    800066cc:	000f4637          	lui	a2,0xf4
    800066d0:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800066d4:	00d70733          	add	a4,a4,a3
    800066d8:	0037979b          	slliw	a5,a5,0x3
    800066dc:	020046b7          	lui	a3,0x2004
    800066e0:	00d787b3          	add	a5,a5,a3
    800066e4:	00c585b3          	add	a1,a1,a2
    800066e8:	00371693          	slli	a3,a4,0x3
    800066ec:	00005717          	auipc	a4,0x5
    800066f0:	2b470713          	addi	a4,a4,692 # 8000b9a0 <timer_scratch>
    800066f4:	00b7b023          	sd	a1,0(a5)
    800066f8:	00d70733          	add	a4,a4,a3
    800066fc:	00f73c23          	sd	a5,24(a4)
    80006700:	02c73023          	sd	a2,32(a4)
    80006704:	34071073          	csrw	mscratch,a4
    80006708:	00000797          	auipc	a5,0x0
    8000670c:	6e878793          	addi	a5,a5,1768 # 80006df0 <timervec>
    80006710:	30579073          	csrw	mtvec,a5
    80006714:	300027f3          	csrr	a5,mstatus
    80006718:	0087e793          	ori	a5,a5,8
    8000671c:	30079073          	csrw	mstatus,a5
    80006720:	304027f3          	csrr	a5,mie
    80006724:	0807e793          	ori	a5,a5,128
    80006728:	30479073          	csrw	mie,a5
    8000672c:	f14027f3          	csrr	a5,mhartid
    80006730:	0007879b          	sext.w	a5,a5
    80006734:	00078213          	mv	tp,a5
    80006738:	30200073          	mret
    8000673c:	00813403          	ld	s0,8(sp)
    80006740:	01010113          	addi	sp,sp,16
    80006744:	00008067          	ret

0000000080006748 <timerinit>:
    80006748:	ff010113          	addi	sp,sp,-16
    8000674c:	00813423          	sd	s0,8(sp)
    80006750:	01010413          	addi	s0,sp,16
    80006754:	f14027f3          	csrr	a5,mhartid
    80006758:	0200c737          	lui	a4,0x200c
    8000675c:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80006760:	0007869b          	sext.w	a3,a5
    80006764:	00269713          	slli	a4,a3,0x2
    80006768:	000f4637          	lui	a2,0xf4
    8000676c:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80006770:	00d70733          	add	a4,a4,a3
    80006774:	0037979b          	slliw	a5,a5,0x3
    80006778:	020046b7          	lui	a3,0x2004
    8000677c:	00d787b3          	add	a5,a5,a3
    80006780:	00c585b3          	add	a1,a1,a2
    80006784:	00371693          	slli	a3,a4,0x3
    80006788:	00005717          	auipc	a4,0x5
    8000678c:	21870713          	addi	a4,a4,536 # 8000b9a0 <timer_scratch>
    80006790:	00b7b023          	sd	a1,0(a5)
    80006794:	00d70733          	add	a4,a4,a3
    80006798:	00f73c23          	sd	a5,24(a4)
    8000679c:	02c73023          	sd	a2,32(a4)
    800067a0:	34071073          	csrw	mscratch,a4
    800067a4:	00000797          	auipc	a5,0x0
    800067a8:	64c78793          	addi	a5,a5,1612 # 80006df0 <timervec>
    800067ac:	30579073          	csrw	mtvec,a5
    800067b0:	300027f3          	csrr	a5,mstatus
    800067b4:	0087e793          	ori	a5,a5,8
    800067b8:	30079073          	csrw	mstatus,a5
    800067bc:	304027f3          	csrr	a5,mie
    800067c0:	0807e793          	ori	a5,a5,128
    800067c4:	30479073          	csrw	mie,a5
    800067c8:	00813403          	ld	s0,8(sp)
    800067cc:	01010113          	addi	sp,sp,16
    800067d0:	00008067          	ret

00000000800067d4 <system_main>:
    800067d4:	fe010113          	addi	sp,sp,-32
    800067d8:	00813823          	sd	s0,16(sp)
    800067dc:	00913423          	sd	s1,8(sp)
    800067e0:	00113c23          	sd	ra,24(sp)
    800067e4:	02010413          	addi	s0,sp,32
    800067e8:	00000097          	auipc	ra,0x0
    800067ec:	0c4080e7          	jalr	196(ra) # 800068ac <cpuid>
    800067f0:	00005497          	auipc	s1,0x5
    800067f4:	0d048493          	addi	s1,s1,208 # 8000b8c0 <started>
    800067f8:	02050263          	beqz	a0,8000681c <system_main+0x48>
    800067fc:	0004a783          	lw	a5,0(s1)
    80006800:	0007879b          	sext.w	a5,a5
    80006804:	fe078ce3          	beqz	a5,800067fc <system_main+0x28>
    80006808:	0ff0000f          	fence
    8000680c:	00003517          	auipc	a0,0x3
    80006810:	eb450513          	addi	a0,a0,-332 # 800096c0 <_ZZ13kprintIntegermE6digits+0x480>
    80006814:	00001097          	auipc	ra,0x1
    80006818:	a78080e7          	jalr	-1416(ra) # 8000728c <panic>
    8000681c:	00001097          	auipc	ra,0x1
    80006820:	9cc080e7          	jalr	-1588(ra) # 800071e8 <consoleinit>
    80006824:	00001097          	auipc	ra,0x1
    80006828:	158080e7          	jalr	344(ra) # 8000797c <printfinit>
    8000682c:	00003517          	auipc	a0,0x3
    80006830:	d1c50513          	addi	a0,a0,-740 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80006834:	00001097          	auipc	ra,0x1
    80006838:	ab4080e7          	jalr	-1356(ra) # 800072e8 <__printf>
    8000683c:	00003517          	auipc	a0,0x3
    80006840:	e5450513          	addi	a0,a0,-428 # 80009690 <_ZZ13kprintIntegermE6digits+0x450>
    80006844:	00001097          	auipc	ra,0x1
    80006848:	aa4080e7          	jalr	-1372(ra) # 800072e8 <__printf>
    8000684c:	00003517          	auipc	a0,0x3
    80006850:	cfc50513          	addi	a0,a0,-772 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    80006854:	00001097          	auipc	ra,0x1
    80006858:	a94080e7          	jalr	-1388(ra) # 800072e8 <__printf>
    8000685c:	00001097          	auipc	ra,0x1
    80006860:	4ac080e7          	jalr	1196(ra) # 80007d08 <kinit>
    80006864:	00000097          	auipc	ra,0x0
    80006868:	148080e7          	jalr	328(ra) # 800069ac <trapinit>
    8000686c:	00000097          	auipc	ra,0x0
    80006870:	16c080e7          	jalr	364(ra) # 800069d8 <trapinithart>
    80006874:	00000097          	auipc	ra,0x0
    80006878:	5bc080e7          	jalr	1468(ra) # 80006e30 <plicinit>
    8000687c:	00000097          	auipc	ra,0x0
    80006880:	5dc080e7          	jalr	1500(ra) # 80006e58 <plicinithart>
    80006884:	00000097          	auipc	ra,0x0
    80006888:	078080e7          	jalr	120(ra) # 800068fc <userinit>
    8000688c:	0ff0000f          	fence
    80006890:	00100793          	li	a5,1
    80006894:	00003517          	auipc	a0,0x3
    80006898:	e1450513          	addi	a0,a0,-492 # 800096a8 <_ZZ13kprintIntegermE6digits+0x468>
    8000689c:	00f4a023          	sw	a5,0(s1)
    800068a0:	00001097          	auipc	ra,0x1
    800068a4:	a48080e7          	jalr	-1464(ra) # 800072e8 <__printf>
    800068a8:	0000006f          	j	800068a8 <system_main+0xd4>

00000000800068ac <cpuid>:
    800068ac:	ff010113          	addi	sp,sp,-16
    800068b0:	00813423          	sd	s0,8(sp)
    800068b4:	01010413          	addi	s0,sp,16
    800068b8:	00020513          	mv	a0,tp
    800068bc:	00813403          	ld	s0,8(sp)
    800068c0:	0005051b          	sext.w	a0,a0
    800068c4:	01010113          	addi	sp,sp,16
    800068c8:	00008067          	ret

00000000800068cc <mycpu>:
    800068cc:	ff010113          	addi	sp,sp,-16
    800068d0:	00813423          	sd	s0,8(sp)
    800068d4:	01010413          	addi	s0,sp,16
    800068d8:	00020793          	mv	a5,tp
    800068dc:	00813403          	ld	s0,8(sp)
    800068e0:	0007879b          	sext.w	a5,a5
    800068e4:	00779793          	slli	a5,a5,0x7
    800068e8:	00006517          	auipc	a0,0x6
    800068ec:	0e850513          	addi	a0,a0,232 # 8000c9d0 <cpus>
    800068f0:	00f50533          	add	a0,a0,a5
    800068f4:	01010113          	addi	sp,sp,16
    800068f8:	00008067          	ret

00000000800068fc <userinit>:
    800068fc:	ff010113          	addi	sp,sp,-16
    80006900:	00813423          	sd	s0,8(sp)
    80006904:	01010413          	addi	s0,sp,16
    80006908:	00813403          	ld	s0,8(sp)
    8000690c:	01010113          	addi	sp,sp,16
    80006910:	ffffb317          	auipc	t1,0xffffb
    80006914:	02c30067          	jr	44(t1) # 8000193c <main>

0000000080006918 <either_copyout>:
    80006918:	ff010113          	addi	sp,sp,-16
    8000691c:	00813023          	sd	s0,0(sp)
    80006920:	00113423          	sd	ra,8(sp)
    80006924:	01010413          	addi	s0,sp,16
    80006928:	02051663          	bnez	a0,80006954 <either_copyout+0x3c>
    8000692c:	00058513          	mv	a0,a1
    80006930:	00060593          	mv	a1,a2
    80006934:	0006861b          	sext.w	a2,a3
    80006938:	00002097          	auipc	ra,0x2
    8000693c:	c5c080e7          	jalr	-932(ra) # 80008594 <__memmove>
    80006940:	00813083          	ld	ra,8(sp)
    80006944:	00013403          	ld	s0,0(sp)
    80006948:	00000513          	li	a0,0
    8000694c:	01010113          	addi	sp,sp,16
    80006950:	00008067          	ret
    80006954:	00003517          	auipc	a0,0x3
    80006958:	d9450513          	addi	a0,a0,-620 # 800096e8 <_ZZ13kprintIntegermE6digits+0x4a8>
    8000695c:	00001097          	auipc	ra,0x1
    80006960:	930080e7          	jalr	-1744(ra) # 8000728c <panic>

0000000080006964 <either_copyin>:
    80006964:	ff010113          	addi	sp,sp,-16
    80006968:	00813023          	sd	s0,0(sp)
    8000696c:	00113423          	sd	ra,8(sp)
    80006970:	01010413          	addi	s0,sp,16
    80006974:	02059463          	bnez	a1,8000699c <either_copyin+0x38>
    80006978:	00060593          	mv	a1,a2
    8000697c:	0006861b          	sext.w	a2,a3
    80006980:	00002097          	auipc	ra,0x2
    80006984:	c14080e7          	jalr	-1004(ra) # 80008594 <__memmove>
    80006988:	00813083          	ld	ra,8(sp)
    8000698c:	00013403          	ld	s0,0(sp)
    80006990:	00000513          	li	a0,0
    80006994:	01010113          	addi	sp,sp,16
    80006998:	00008067          	ret
    8000699c:	00003517          	auipc	a0,0x3
    800069a0:	d7450513          	addi	a0,a0,-652 # 80009710 <_ZZ13kprintIntegermE6digits+0x4d0>
    800069a4:	00001097          	auipc	ra,0x1
    800069a8:	8e8080e7          	jalr	-1816(ra) # 8000728c <panic>

00000000800069ac <trapinit>:
    800069ac:	ff010113          	addi	sp,sp,-16
    800069b0:	00813423          	sd	s0,8(sp)
    800069b4:	01010413          	addi	s0,sp,16
    800069b8:	00813403          	ld	s0,8(sp)
    800069bc:	00003597          	auipc	a1,0x3
    800069c0:	d7c58593          	addi	a1,a1,-644 # 80009738 <_ZZ13kprintIntegermE6digits+0x4f8>
    800069c4:	00006517          	auipc	a0,0x6
    800069c8:	08c50513          	addi	a0,a0,140 # 8000ca50 <tickslock>
    800069cc:	01010113          	addi	sp,sp,16
    800069d0:	00001317          	auipc	t1,0x1
    800069d4:	5c830067          	jr	1480(t1) # 80007f98 <initlock>

00000000800069d8 <trapinithart>:
    800069d8:	ff010113          	addi	sp,sp,-16
    800069dc:	00813423          	sd	s0,8(sp)
    800069e0:	01010413          	addi	s0,sp,16
    800069e4:	00000797          	auipc	a5,0x0
    800069e8:	2fc78793          	addi	a5,a5,764 # 80006ce0 <kernelvec>
    800069ec:	10579073          	csrw	stvec,a5
    800069f0:	00813403          	ld	s0,8(sp)
    800069f4:	01010113          	addi	sp,sp,16
    800069f8:	00008067          	ret

00000000800069fc <usertrap>:
    800069fc:	ff010113          	addi	sp,sp,-16
    80006a00:	00813423          	sd	s0,8(sp)
    80006a04:	01010413          	addi	s0,sp,16
    80006a08:	00813403          	ld	s0,8(sp)
    80006a0c:	01010113          	addi	sp,sp,16
    80006a10:	00008067          	ret

0000000080006a14 <usertrapret>:
    80006a14:	ff010113          	addi	sp,sp,-16
    80006a18:	00813423          	sd	s0,8(sp)
    80006a1c:	01010413          	addi	s0,sp,16
    80006a20:	00813403          	ld	s0,8(sp)
    80006a24:	01010113          	addi	sp,sp,16
    80006a28:	00008067          	ret

0000000080006a2c <kerneltrap>:
    80006a2c:	fe010113          	addi	sp,sp,-32
    80006a30:	00813823          	sd	s0,16(sp)
    80006a34:	00113c23          	sd	ra,24(sp)
    80006a38:	00913423          	sd	s1,8(sp)
    80006a3c:	02010413          	addi	s0,sp,32
    80006a40:	142025f3          	csrr	a1,scause
    80006a44:	100027f3          	csrr	a5,sstatus
    80006a48:	0027f793          	andi	a5,a5,2
    80006a4c:	10079c63          	bnez	a5,80006b64 <kerneltrap+0x138>
    80006a50:	142027f3          	csrr	a5,scause
    80006a54:	0207ce63          	bltz	a5,80006a90 <kerneltrap+0x64>
    80006a58:	00003517          	auipc	a0,0x3
    80006a5c:	d2850513          	addi	a0,a0,-728 # 80009780 <_ZZ13kprintIntegermE6digits+0x540>
    80006a60:	00001097          	auipc	ra,0x1
    80006a64:	888080e7          	jalr	-1912(ra) # 800072e8 <__printf>
    80006a68:	141025f3          	csrr	a1,sepc
    80006a6c:	14302673          	csrr	a2,stval
    80006a70:	00003517          	auipc	a0,0x3
    80006a74:	d2050513          	addi	a0,a0,-736 # 80009790 <_ZZ13kprintIntegermE6digits+0x550>
    80006a78:	00001097          	auipc	ra,0x1
    80006a7c:	870080e7          	jalr	-1936(ra) # 800072e8 <__printf>
    80006a80:	00003517          	auipc	a0,0x3
    80006a84:	d2850513          	addi	a0,a0,-728 # 800097a8 <_ZZ13kprintIntegermE6digits+0x568>
    80006a88:	00001097          	auipc	ra,0x1
    80006a8c:	804080e7          	jalr	-2044(ra) # 8000728c <panic>
    80006a90:	0ff7f713          	andi	a4,a5,255
    80006a94:	00900693          	li	a3,9
    80006a98:	04d70063          	beq	a4,a3,80006ad8 <kerneltrap+0xac>
    80006a9c:	fff00713          	li	a4,-1
    80006aa0:	03f71713          	slli	a4,a4,0x3f
    80006aa4:	00170713          	addi	a4,a4,1
    80006aa8:	fae798e3          	bne	a5,a4,80006a58 <kerneltrap+0x2c>
    80006aac:	00000097          	auipc	ra,0x0
    80006ab0:	e00080e7          	jalr	-512(ra) # 800068ac <cpuid>
    80006ab4:	06050663          	beqz	a0,80006b20 <kerneltrap+0xf4>
    80006ab8:	144027f3          	csrr	a5,sip
    80006abc:	ffd7f793          	andi	a5,a5,-3
    80006ac0:	14479073          	csrw	sip,a5
    80006ac4:	01813083          	ld	ra,24(sp)
    80006ac8:	01013403          	ld	s0,16(sp)
    80006acc:	00813483          	ld	s1,8(sp)
    80006ad0:	02010113          	addi	sp,sp,32
    80006ad4:	00008067          	ret
    80006ad8:	00000097          	auipc	ra,0x0
    80006adc:	3cc080e7          	jalr	972(ra) # 80006ea4 <plic_claim>
    80006ae0:	00a00793          	li	a5,10
    80006ae4:	00050493          	mv	s1,a0
    80006ae8:	06f50863          	beq	a0,a5,80006b58 <kerneltrap+0x12c>
    80006aec:	fc050ce3          	beqz	a0,80006ac4 <kerneltrap+0x98>
    80006af0:	00050593          	mv	a1,a0
    80006af4:	00003517          	auipc	a0,0x3
    80006af8:	c6c50513          	addi	a0,a0,-916 # 80009760 <_ZZ13kprintIntegermE6digits+0x520>
    80006afc:	00000097          	auipc	ra,0x0
    80006b00:	7ec080e7          	jalr	2028(ra) # 800072e8 <__printf>
    80006b04:	01013403          	ld	s0,16(sp)
    80006b08:	01813083          	ld	ra,24(sp)
    80006b0c:	00048513          	mv	a0,s1
    80006b10:	00813483          	ld	s1,8(sp)
    80006b14:	02010113          	addi	sp,sp,32
    80006b18:	00000317          	auipc	t1,0x0
    80006b1c:	3c430067          	jr	964(t1) # 80006edc <plic_complete>
    80006b20:	00006517          	auipc	a0,0x6
    80006b24:	f3050513          	addi	a0,a0,-208 # 8000ca50 <tickslock>
    80006b28:	00001097          	auipc	ra,0x1
    80006b2c:	494080e7          	jalr	1172(ra) # 80007fbc <acquire>
    80006b30:	00005717          	auipc	a4,0x5
    80006b34:	d9470713          	addi	a4,a4,-620 # 8000b8c4 <ticks>
    80006b38:	00072783          	lw	a5,0(a4)
    80006b3c:	00006517          	auipc	a0,0x6
    80006b40:	f1450513          	addi	a0,a0,-236 # 8000ca50 <tickslock>
    80006b44:	0017879b          	addiw	a5,a5,1
    80006b48:	00f72023          	sw	a5,0(a4)
    80006b4c:	00001097          	auipc	ra,0x1
    80006b50:	53c080e7          	jalr	1340(ra) # 80008088 <release>
    80006b54:	f65ff06f          	j	80006ab8 <kerneltrap+0x8c>
    80006b58:	00001097          	auipc	ra,0x1
    80006b5c:	098080e7          	jalr	152(ra) # 80007bf0 <uartintr>
    80006b60:	fa5ff06f          	j	80006b04 <kerneltrap+0xd8>
    80006b64:	00003517          	auipc	a0,0x3
    80006b68:	bdc50513          	addi	a0,a0,-1060 # 80009740 <_ZZ13kprintIntegermE6digits+0x500>
    80006b6c:	00000097          	auipc	ra,0x0
    80006b70:	720080e7          	jalr	1824(ra) # 8000728c <panic>

0000000080006b74 <clockintr>:
    80006b74:	fe010113          	addi	sp,sp,-32
    80006b78:	00813823          	sd	s0,16(sp)
    80006b7c:	00913423          	sd	s1,8(sp)
    80006b80:	00113c23          	sd	ra,24(sp)
    80006b84:	02010413          	addi	s0,sp,32
    80006b88:	00006497          	auipc	s1,0x6
    80006b8c:	ec848493          	addi	s1,s1,-312 # 8000ca50 <tickslock>
    80006b90:	00048513          	mv	a0,s1
    80006b94:	00001097          	auipc	ra,0x1
    80006b98:	428080e7          	jalr	1064(ra) # 80007fbc <acquire>
    80006b9c:	00005717          	auipc	a4,0x5
    80006ba0:	d2870713          	addi	a4,a4,-728 # 8000b8c4 <ticks>
    80006ba4:	00072783          	lw	a5,0(a4)
    80006ba8:	01013403          	ld	s0,16(sp)
    80006bac:	01813083          	ld	ra,24(sp)
    80006bb0:	00048513          	mv	a0,s1
    80006bb4:	0017879b          	addiw	a5,a5,1
    80006bb8:	00813483          	ld	s1,8(sp)
    80006bbc:	00f72023          	sw	a5,0(a4)
    80006bc0:	02010113          	addi	sp,sp,32
    80006bc4:	00001317          	auipc	t1,0x1
    80006bc8:	4c430067          	jr	1220(t1) # 80008088 <release>

0000000080006bcc <devintr>:
    80006bcc:	142027f3          	csrr	a5,scause
    80006bd0:	00000513          	li	a0,0
    80006bd4:	0007c463          	bltz	a5,80006bdc <devintr+0x10>
    80006bd8:	00008067          	ret
    80006bdc:	fe010113          	addi	sp,sp,-32
    80006be0:	00813823          	sd	s0,16(sp)
    80006be4:	00113c23          	sd	ra,24(sp)
    80006be8:	00913423          	sd	s1,8(sp)
    80006bec:	02010413          	addi	s0,sp,32
    80006bf0:	0ff7f713          	andi	a4,a5,255
    80006bf4:	00900693          	li	a3,9
    80006bf8:	04d70c63          	beq	a4,a3,80006c50 <devintr+0x84>
    80006bfc:	fff00713          	li	a4,-1
    80006c00:	03f71713          	slli	a4,a4,0x3f
    80006c04:	00170713          	addi	a4,a4,1
    80006c08:	00e78c63          	beq	a5,a4,80006c20 <devintr+0x54>
    80006c0c:	01813083          	ld	ra,24(sp)
    80006c10:	01013403          	ld	s0,16(sp)
    80006c14:	00813483          	ld	s1,8(sp)
    80006c18:	02010113          	addi	sp,sp,32
    80006c1c:	00008067          	ret
    80006c20:	00000097          	auipc	ra,0x0
    80006c24:	c8c080e7          	jalr	-884(ra) # 800068ac <cpuid>
    80006c28:	06050663          	beqz	a0,80006c94 <devintr+0xc8>
    80006c2c:	144027f3          	csrr	a5,sip
    80006c30:	ffd7f793          	andi	a5,a5,-3
    80006c34:	14479073          	csrw	sip,a5
    80006c38:	01813083          	ld	ra,24(sp)
    80006c3c:	01013403          	ld	s0,16(sp)
    80006c40:	00813483          	ld	s1,8(sp)
    80006c44:	00200513          	li	a0,2
    80006c48:	02010113          	addi	sp,sp,32
    80006c4c:	00008067          	ret
    80006c50:	00000097          	auipc	ra,0x0
    80006c54:	254080e7          	jalr	596(ra) # 80006ea4 <plic_claim>
    80006c58:	00a00793          	li	a5,10
    80006c5c:	00050493          	mv	s1,a0
    80006c60:	06f50663          	beq	a0,a5,80006ccc <devintr+0x100>
    80006c64:	00100513          	li	a0,1
    80006c68:	fa0482e3          	beqz	s1,80006c0c <devintr+0x40>
    80006c6c:	00048593          	mv	a1,s1
    80006c70:	00003517          	auipc	a0,0x3
    80006c74:	af050513          	addi	a0,a0,-1296 # 80009760 <_ZZ13kprintIntegermE6digits+0x520>
    80006c78:	00000097          	auipc	ra,0x0
    80006c7c:	670080e7          	jalr	1648(ra) # 800072e8 <__printf>
    80006c80:	00048513          	mv	a0,s1
    80006c84:	00000097          	auipc	ra,0x0
    80006c88:	258080e7          	jalr	600(ra) # 80006edc <plic_complete>
    80006c8c:	00100513          	li	a0,1
    80006c90:	f7dff06f          	j	80006c0c <devintr+0x40>
    80006c94:	00006517          	auipc	a0,0x6
    80006c98:	dbc50513          	addi	a0,a0,-580 # 8000ca50 <tickslock>
    80006c9c:	00001097          	auipc	ra,0x1
    80006ca0:	320080e7          	jalr	800(ra) # 80007fbc <acquire>
    80006ca4:	00005717          	auipc	a4,0x5
    80006ca8:	c2070713          	addi	a4,a4,-992 # 8000b8c4 <ticks>
    80006cac:	00072783          	lw	a5,0(a4)
    80006cb0:	00006517          	auipc	a0,0x6
    80006cb4:	da050513          	addi	a0,a0,-608 # 8000ca50 <tickslock>
    80006cb8:	0017879b          	addiw	a5,a5,1
    80006cbc:	00f72023          	sw	a5,0(a4)
    80006cc0:	00001097          	auipc	ra,0x1
    80006cc4:	3c8080e7          	jalr	968(ra) # 80008088 <release>
    80006cc8:	f65ff06f          	j	80006c2c <devintr+0x60>
    80006ccc:	00001097          	auipc	ra,0x1
    80006cd0:	f24080e7          	jalr	-220(ra) # 80007bf0 <uartintr>
    80006cd4:	fadff06f          	j	80006c80 <devintr+0xb4>
	...

0000000080006ce0 <kernelvec>:
    80006ce0:	f0010113          	addi	sp,sp,-256
    80006ce4:	00113023          	sd	ra,0(sp)
    80006ce8:	00213423          	sd	sp,8(sp)
    80006cec:	00313823          	sd	gp,16(sp)
    80006cf0:	00413c23          	sd	tp,24(sp)
    80006cf4:	02513023          	sd	t0,32(sp)
    80006cf8:	02613423          	sd	t1,40(sp)
    80006cfc:	02713823          	sd	t2,48(sp)
    80006d00:	02813c23          	sd	s0,56(sp)
    80006d04:	04913023          	sd	s1,64(sp)
    80006d08:	04a13423          	sd	a0,72(sp)
    80006d0c:	04b13823          	sd	a1,80(sp)
    80006d10:	04c13c23          	sd	a2,88(sp)
    80006d14:	06d13023          	sd	a3,96(sp)
    80006d18:	06e13423          	sd	a4,104(sp)
    80006d1c:	06f13823          	sd	a5,112(sp)
    80006d20:	07013c23          	sd	a6,120(sp)
    80006d24:	09113023          	sd	a7,128(sp)
    80006d28:	09213423          	sd	s2,136(sp)
    80006d2c:	09313823          	sd	s3,144(sp)
    80006d30:	09413c23          	sd	s4,152(sp)
    80006d34:	0b513023          	sd	s5,160(sp)
    80006d38:	0b613423          	sd	s6,168(sp)
    80006d3c:	0b713823          	sd	s7,176(sp)
    80006d40:	0b813c23          	sd	s8,184(sp)
    80006d44:	0d913023          	sd	s9,192(sp)
    80006d48:	0da13423          	sd	s10,200(sp)
    80006d4c:	0db13823          	sd	s11,208(sp)
    80006d50:	0dc13c23          	sd	t3,216(sp)
    80006d54:	0fd13023          	sd	t4,224(sp)
    80006d58:	0fe13423          	sd	t5,232(sp)
    80006d5c:	0ff13823          	sd	t6,240(sp)
    80006d60:	ccdff0ef          	jal	ra,80006a2c <kerneltrap>
    80006d64:	00013083          	ld	ra,0(sp)
    80006d68:	00813103          	ld	sp,8(sp)
    80006d6c:	01013183          	ld	gp,16(sp)
    80006d70:	02013283          	ld	t0,32(sp)
    80006d74:	02813303          	ld	t1,40(sp)
    80006d78:	03013383          	ld	t2,48(sp)
    80006d7c:	03813403          	ld	s0,56(sp)
    80006d80:	04013483          	ld	s1,64(sp)
    80006d84:	04813503          	ld	a0,72(sp)
    80006d88:	05013583          	ld	a1,80(sp)
    80006d8c:	05813603          	ld	a2,88(sp)
    80006d90:	06013683          	ld	a3,96(sp)
    80006d94:	06813703          	ld	a4,104(sp)
    80006d98:	07013783          	ld	a5,112(sp)
    80006d9c:	07813803          	ld	a6,120(sp)
    80006da0:	08013883          	ld	a7,128(sp)
    80006da4:	08813903          	ld	s2,136(sp)
    80006da8:	09013983          	ld	s3,144(sp)
    80006dac:	09813a03          	ld	s4,152(sp)
    80006db0:	0a013a83          	ld	s5,160(sp)
    80006db4:	0a813b03          	ld	s6,168(sp)
    80006db8:	0b013b83          	ld	s7,176(sp)
    80006dbc:	0b813c03          	ld	s8,184(sp)
    80006dc0:	0c013c83          	ld	s9,192(sp)
    80006dc4:	0c813d03          	ld	s10,200(sp)
    80006dc8:	0d013d83          	ld	s11,208(sp)
    80006dcc:	0d813e03          	ld	t3,216(sp)
    80006dd0:	0e013e83          	ld	t4,224(sp)
    80006dd4:	0e813f03          	ld	t5,232(sp)
    80006dd8:	0f013f83          	ld	t6,240(sp)
    80006ddc:	10010113          	addi	sp,sp,256
    80006de0:	10200073          	sret
    80006de4:	00000013          	nop
    80006de8:	00000013          	nop
    80006dec:	00000013          	nop

0000000080006df0 <timervec>:
    80006df0:	34051573          	csrrw	a0,mscratch,a0
    80006df4:	00b53023          	sd	a1,0(a0)
    80006df8:	00c53423          	sd	a2,8(a0)
    80006dfc:	00d53823          	sd	a3,16(a0)
    80006e00:	01853583          	ld	a1,24(a0)
    80006e04:	02053603          	ld	a2,32(a0)
    80006e08:	0005b683          	ld	a3,0(a1)
    80006e0c:	00c686b3          	add	a3,a3,a2
    80006e10:	00d5b023          	sd	a3,0(a1)
    80006e14:	00200593          	li	a1,2
    80006e18:	14459073          	csrw	sip,a1
    80006e1c:	01053683          	ld	a3,16(a0)
    80006e20:	00853603          	ld	a2,8(a0)
    80006e24:	00053583          	ld	a1,0(a0)
    80006e28:	34051573          	csrrw	a0,mscratch,a0
    80006e2c:	30200073          	mret

0000000080006e30 <plicinit>:
    80006e30:	ff010113          	addi	sp,sp,-16
    80006e34:	00813423          	sd	s0,8(sp)
    80006e38:	01010413          	addi	s0,sp,16
    80006e3c:	00813403          	ld	s0,8(sp)
    80006e40:	0c0007b7          	lui	a5,0xc000
    80006e44:	00100713          	li	a4,1
    80006e48:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    80006e4c:	00e7a223          	sw	a4,4(a5)
    80006e50:	01010113          	addi	sp,sp,16
    80006e54:	00008067          	ret

0000000080006e58 <plicinithart>:
    80006e58:	ff010113          	addi	sp,sp,-16
    80006e5c:	00813023          	sd	s0,0(sp)
    80006e60:	00113423          	sd	ra,8(sp)
    80006e64:	01010413          	addi	s0,sp,16
    80006e68:	00000097          	auipc	ra,0x0
    80006e6c:	a44080e7          	jalr	-1468(ra) # 800068ac <cpuid>
    80006e70:	0085171b          	slliw	a4,a0,0x8
    80006e74:	0c0027b7          	lui	a5,0xc002
    80006e78:	00e787b3          	add	a5,a5,a4
    80006e7c:	40200713          	li	a4,1026
    80006e80:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80006e84:	00813083          	ld	ra,8(sp)
    80006e88:	00013403          	ld	s0,0(sp)
    80006e8c:	00d5151b          	slliw	a0,a0,0xd
    80006e90:	0c2017b7          	lui	a5,0xc201
    80006e94:	00a78533          	add	a0,a5,a0
    80006e98:	00052023          	sw	zero,0(a0)
    80006e9c:	01010113          	addi	sp,sp,16
    80006ea0:	00008067          	ret

0000000080006ea4 <plic_claim>:
    80006ea4:	ff010113          	addi	sp,sp,-16
    80006ea8:	00813023          	sd	s0,0(sp)
    80006eac:	00113423          	sd	ra,8(sp)
    80006eb0:	01010413          	addi	s0,sp,16
    80006eb4:	00000097          	auipc	ra,0x0
    80006eb8:	9f8080e7          	jalr	-1544(ra) # 800068ac <cpuid>
    80006ebc:	00813083          	ld	ra,8(sp)
    80006ec0:	00013403          	ld	s0,0(sp)
    80006ec4:	00d5151b          	slliw	a0,a0,0xd
    80006ec8:	0c2017b7          	lui	a5,0xc201
    80006ecc:	00a78533          	add	a0,a5,a0
    80006ed0:	00452503          	lw	a0,4(a0)
    80006ed4:	01010113          	addi	sp,sp,16
    80006ed8:	00008067          	ret

0000000080006edc <plic_complete>:
    80006edc:	fe010113          	addi	sp,sp,-32
    80006ee0:	00813823          	sd	s0,16(sp)
    80006ee4:	00913423          	sd	s1,8(sp)
    80006ee8:	00113c23          	sd	ra,24(sp)
    80006eec:	02010413          	addi	s0,sp,32
    80006ef0:	00050493          	mv	s1,a0
    80006ef4:	00000097          	auipc	ra,0x0
    80006ef8:	9b8080e7          	jalr	-1608(ra) # 800068ac <cpuid>
    80006efc:	01813083          	ld	ra,24(sp)
    80006f00:	01013403          	ld	s0,16(sp)
    80006f04:	00d5179b          	slliw	a5,a0,0xd
    80006f08:	0c201737          	lui	a4,0xc201
    80006f0c:	00f707b3          	add	a5,a4,a5
    80006f10:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    80006f14:	00813483          	ld	s1,8(sp)
    80006f18:	02010113          	addi	sp,sp,32
    80006f1c:	00008067          	ret

0000000080006f20 <consolewrite>:
    80006f20:	fb010113          	addi	sp,sp,-80
    80006f24:	04813023          	sd	s0,64(sp)
    80006f28:	04113423          	sd	ra,72(sp)
    80006f2c:	02913c23          	sd	s1,56(sp)
    80006f30:	03213823          	sd	s2,48(sp)
    80006f34:	03313423          	sd	s3,40(sp)
    80006f38:	03413023          	sd	s4,32(sp)
    80006f3c:	01513c23          	sd	s5,24(sp)
    80006f40:	05010413          	addi	s0,sp,80
    80006f44:	06c05c63          	blez	a2,80006fbc <consolewrite+0x9c>
    80006f48:	00060993          	mv	s3,a2
    80006f4c:	00050a13          	mv	s4,a0
    80006f50:	00058493          	mv	s1,a1
    80006f54:	00000913          	li	s2,0
    80006f58:	fff00a93          	li	s5,-1
    80006f5c:	01c0006f          	j	80006f78 <consolewrite+0x58>
    80006f60:	fbf44503          	lbu	a0,-65(s0)
    80006f64:	0019091b          	addiw	s2,s2,1
    80006f68:	00148493          	addi	s1,s1,1
    80006f6c:	00001097          	auipc	ra,0x1
    80006f70:	a9c080e7          	jalr	-1380(ra) # 80007a08 <uartputc>
    80006f74:	03298063          	beq	s3,s2,80006f94 <consolewrite+0x74>
    80006f78:	00048613          	mv	a2,s1
    80006f7c:	00100693          	li	a3,1
    80006f80:	000a0593          	mv	a1,s4
    80006f84:	fbf40513          	addi	a0,s0,-65
    80006f88:	00000097          	auipc	ra,0x0
    80006f8c:	9dc080e7          	jalr	-1572(ra) # 80006964 <either_copyin>
    80006f90:	fd5518e3          	bne	a0,s5,80006f60 <consolewrite+0x40>
    80006f94:	04813083          	ld	ra,72(sp)
    80006f98:	04013403          	ld	s0,64(sp)
    80006f9c:	03813483          	ld	s1,56(sp)
    80006fa0:	02813983          	ld	s3,40(sp)
    80006fa4:	02013a03          	ld	s4,32(sp)
    80006fa8:	01813a83          	ld	s5,24(sp)
    80006fac:	00090513          	mv	a0,s2
    80006fb0:	03013903          	ld	s2,48(sp)
    80006fb4:	05010113          	addi	sp,sp,80
    80006fb8:	00008067          	ret
    80006fbc:	00000913          	li	s2,0
    80006fc0:	fd5ff06f          	j	80006f94 <consolewrite+0x74>

0000000080006fc4 <consoleread>:
    80006fc4:	f9010113          	addi	sp,sp,-112
    80006fc8:	06813023          	sd	s0,96(sp)
    80006fcc:	04913c23          	sd	s1,88(sp)
    80006fd0:	05213823          	sd	s2,80(sp)
    80006fd4:	05313423          	sd	s3,72(sp)
    80006fd8:	05413023          	sd	s4,64(sp)
    80006fdc:	03513c23          	sd	s5,56(sp)
    80006fe0:	03613823          	sd	s6,48(sp)
    80006fe4:	03713423          	sd	s7,40(sp)
    80006fe8:	03813023          	sd	s8,32(sp)
    80006fec:	06113423          	sd	ra,104(sp)
    80006ff0:	01913c23          	sd	s9,24(sp)
    80006ff4:	07010413          	addi	s0,sp,112
    80006ff8:	00060b93          	mv	s7,a2
    80006ffc:	00050913          	mv	s2,a0
    80007000:	00058c13          	mv	s8,a1
    80007004:	00060b1b          	sext.w	s6,a2
    80007008:	00006497          	auipc	s1,0x6
    8000700c:	a7048493          	addi	s1,s1,-1424 # 8000ca78 <cons>
    80007010:	00400993          	li	s3,4
    80007014:	fff00a13          	li	s4,-1
    80007018:	00a00a93          	li	s5,10
    8000701c:	05705e63          	blez	s7,80007078 <consoleread+0xb4>
    80007020:	09c4a703          	lw	a4,156(s1)
    80007024:	0984a783          	lw	a5,152(s1)
    80007028:	0007071b          	sext.w	a4,a4
    8000702c:	08e78463          	beq	a5,a4,800070b4 <consoleread+0xf0>
    80007030:	07f7f713          	andi	a4,a5,127
    80007034:	00e48733          	add	a4,s1,a4
    80007038:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    8000703c:	0017869b          	addiw	a3,a5,1
    80007040:	08d4ac23          	sw	a3,152(s1)
    80007044:	00070c9b          	sext.w	s9,a4
    80007048:	0b370663          	beq	a4,s3,800070f4 <consoleread+0x130>
    8000704c:	00100693          	li	a3,1
    80007050:	f9f40613          	addi	a2,s0,-97
    80007054:	000c0593          	mv	a1,s8
    80007058:	00090513          	mv	a0,s2
    8000705c:	f8e40fa3          	sb	a4,-97(s0)
    80007060:	00000097          	auipc	ra,0x0
    80007064:	8b8080e7          	jalr	-1864(ra) # 80006918 <either_copyout>
    80007068:	01450863          	beq	a0,s4,80007078 <consoleread+0xb4>
    8000706c:	001c0c13          	addi	s8,s8,1
    80007070:	fffb8b9b          	addiw	s7,s7,-1
    80007074:	fb5c94e3          	bne	s9,s5,8000701c <consoleread+0x58>
    80007078:	000b851b          	sext.w	a0,s7
    8000707c:	06813083          	ld	ra,104(sp)
    80007080:	06013403          	ld	s0,96(sp)
    80007084:	05813483          	ld	s1,88(sp)
    80007088:	05013903          	ld	s2,80(sp)
    8000708c:	04813983          	ld	s3,72(sp)
    80007090:	04013a03          	ld	s4,64(sp)
    80007094:	03813a83          	ld	s5,56(sp)
    80007098:	02813b83          	ld	s7,40(sp)
    8000709c:	02013c03          	ld	s8,32(sp)
    800070a0:	01813c83          	ld	s9,24(sp)
    800070a4:	40ab053b          	subw	a0,s6,a0
    800070a8:	03013b03          	ld	s6,48(sp)
    800070ac:	07010113          	addi	sp,sp,112
    800070b0:	00008067          	ret
    800070b4:	00001097          	auipc	ra,0x1
    800070b8:	1d8080e7          	jalr	472(ra) # 8000828c <push_on>
    800070bc:	0984a703          	lw	a4,152(s1)
    800070c0:	09c4a783          	lw	a5,156(s1)
    800070c4:	0007879b          	sext.w	a5,a5
    800070c8:	fef70ce3          	beq	a4,a5,800070c0 <consoleread+0xfc>
    800070cc:	00001097          	auipc	ra,0x1
    800070d0:	234080e7          	jalr	564(ra) # 80008300 <pop_on>
    800070d4:	0984a783          	lw	a5,152(s1)
    800070d8:	07f7f713          	andi	a4,a5,127
    800070dc:	00e48733          	add	a4,s1,a4
    800070e0:	01874703          	lbu	a4,24(a4)
    800070e4:	0017869b          	addiw	a3,a5,1
    800070e8:	08d4ac23          	sw	a3,152(s1)
    800070ec:	00070c9b          	sext.w	s9,a4
    800070f0:	f5371ee3          	bne	a4,s3,8000704c <consoleread+0x88>
    800070f4:	000b851b          	sext.w	a0,s7
    800070f8:	f96bf2e3          	bgeu	s7,s6,8000707c <consoleread+0xb8>
    800070fc:	08f4ac23          	sw	a5,152(s1)
    80007100:	f7dff06f          	j	8000707c <consoleread+0xb8>

0000000080007104 <consputc>:
    80007104:	10000793          	li	a5,256
    80007108:	00f50663          	beq	a0,a5,80007114 <consputc+0x10>
    8000710c:	00001317          	auipc	t1,0x1
    80007110:	9f430067          	jr	-1548(t1) # 80007b00 <uartputc_sync>
    80007114:	ff010113          	addi	sp,sp,-16
    80007118:	00113423          	sd	ra,8(sp)
    8000711c:	00813023          	sd	s0,0(sp)
    80007120:	01010413          	addi	s0,sp,16
    80007124:	00800513          	li	a0,8
    80007128:	00001097          	auipc	ra,0x1
    8000712c:	9d8080e7          	jalr	-1576(ra) # 80007b00 <uartputc_sync>
    80007130:	02000513          	li	a0,32
    80007134:	00001097          	auipc	ra,0x1
    80007138:	9cc080e7          	jalr	-1588(ra) # 80007b00 <uartputc_sync>
    8000713c:	00013403          	ld	s0,0(sp)
    80007140:	00813083          	ld	ra,8(sp)
    80007144:	00800513          	li	a0,8
    80007148:	01010113          	addi	sp,sp,16
    8000714c:	00001317          	auipc	t1,0x1
    80007150:	9b430067          	jr	-1612(t1) # 80007b00 <uartputc_sync>

0000000080007154 <consoleintr>:
    80007154:	fe010113          	addi	sp,sp,-32
    80007158:	00813823          	sd	s0,16(sp)
    8000715c:	00913423          	sd	s1,8(sp)
    80007160:	01213023          	sd	s2,0(sp)
    80007164:	00113c23          	sd	ra,24(sp)
    80007168:	02010413          	addi	s0,sp,32
    8000716c:	00006917          	auipc	s2,0x6
    80007170:	90c90913          	addi	s2,s2,-1780 # 8000ca78 <cons>
    80007174:	00050493          	mv	s1,a0
    80007178:	00090513          	mv	a0,s2
    8000717c:	00001097          	auipc	ra,0x1
    80007180:	e40080e7          	jalr	-448(ra) # 80007fbc <acquire>
    80007184:	02048c63          	beqz	s1,800071bc <consoleintr+0x68>
    80007188:	0a092783          	lw	a5,160(s2)
    8000718c:	09892703          	lw	a4,152(s2)
    80007190:	07f00693          	li	a3,127
    80007194:	40e7873b          	subw	a4,a5,a4
    80007198:	02e6e263          	bltu	a3,a4,800071bc <consoleintr+0x68>
    8000719c:	00d00713          	li	a4,13
    800071a0:	04e48063          	beq	s1,a4,800071e0 <consoleintr+0x8c>
    800071a4:	07f7f713          	andi	a4,a5,127
    800071a8:	00e90733          	add	a4,s2,a4
    800071ac:	0017879b          	addiw	a5,a5,1
    800071b0:	0af92023          	sw	a5,160(s2)
    800071b4:	00970c23          	sb	s1,24(a4)
    800071b8:	08f92e23          	sw	a5,156(s2)
    800071bc:	01013403          	ld	s0,16(sp)
    800071c0:	01813083          	ld	ra,24(sp)
    800071c4:	00813483          	ld	s1,8(sp)
    800071c8:	00013903          	ld	s2,0(sp)
    800071cc:	00006517          	auipc	a0,0x6
    800071d0:	8ac50513          	addi	a0,a0,-1876 # 8000ca78 <cons>
    800071d4:	02010113          	addi	sp,sp,32
    800071d8:	00001317          	auipc	t1,0x1
    800071dc:	eb030067          	jr	-336(t1) # 80008088 <release>
    800071e0:	00a00493          	li	s1,10
    800071e4:	fc1ff06f          	j	800071a4 <consoleintr+0x50>

00000000800071e8 <consoleinit>:
    800071e8:	fe010113          	addi	sp,sp,-32
    800071ec:	00113c23          	sd	ra,24(sp)
    800071f0:	00813823          	sd	s0,16(sp)
    800071f4:	00913423          	sd	s1,8(sp)
    800071f8:	02010413          	addi	s0,sp,32
    800071fc:	00006497          	auipc	s1,0x6
    80007200:	87c48493          	addi	s1,s1,-1924 # 8000ca78 <cons>
    80007204:	00048513          	mv	a0,s1
    80007208:	00002597          	auipc	a1,0x2
    8000720c:	5b058593          	addi	a1,a1,1456 # 800097b8 <_ZZ13kprintIntegermE6digits+0x578>
    80007210:	00001097          	auipc	ra,0x1
    80007214:	d88080e7          	jalr	-632(ra) # 80007f98 <initlock>
    80007218:	00000097          	auipc	ra,0x0
    8000721c:	7ac080e7          	jalr	1964(ra) # 800079c4 <uartinit>
    80007220:	01813083          	ld	ra,24(sp)
    80007224:	01013403          	ld	s0,16(sp)
    80007228:	00000797          	auipc	a5,0x0
    8000722c:	d9c78793          	addi	a5,a5,-612 # 80006fc4 <consoleread>
    80007230:	0af4bc23          	sd	a5,184(s1)
    80007234:	00000797          	auipc	a5,0x0
    80007238:	cec78793          	addi	a5,a5,-788 # 80006f20 <consolewrite>
    8000723c:	0cf4b023          	sd	a5,192(s1)
    80007240:	00813483          	ld	s1,8(sp)
    80007244:	02010113          	addi	sp,sp,32
    80007248:	00008067          	ret

000000008000724c <console_read>:
    8000724c:	ff010113          	addi	sp,sp,-16
    80007250:	00813423          	sd	s0,8(sp)
    80007254:	01010413          	addi	s0,sp,16
    80007258:	00813403          	ld	s0,8(sp)
    8000725c:	00006317          	auipc	t1,0x6
    80007260:	8d433303          	ld	t1,-1836(t1) # 8000cb30 <devsw+0x10>
    80007264:	01010113          	addi	sp,sp,16
    80007268:	00030067          	jr	t1

000000008000726c <console_write>:
    8000726c:	ff010113          	addi	sp,sp,-16
    80007270:	00813423          	sd	s0,8(sp)
    80007274:	01010413          	addi	s0,sp,16
    80007278:	00813403          	ld	s0,8(sp)
    8000727c:	00006317          	auipc	t1,0x6
    80007280:	8bc33303          	ld	t1,-1860(t1) # 8000cb38 <devsw+0x18>
    80007284:	01010113          	addi	sp,sp,16
    80007288:	00030067          	jr	t1

000000008000728c <panic>:
    8000728c:	fe010113          	addi	sp,sp,-32
    80007290:	00113c23          	sd	ra,24(sp)
    80007294:	00813823          	sd	s0,16(sp)
    80007298:	00913423          	sd	s1,8(sp)
    8000729c:	02010413          	addi	s0,sp,32
    800072a0:	00050493          	mv	s1,a0
    800072a4:	00002517          	auipc	a0,0x2
    800072a8:	51c50513          	addi	a0,a0,1308 # 800097c0 <_ZZ13kprintIntegermE6digits+0x580>
    800072ac:	00006797          	auipc	a5,0x6
    800072b0:	9207a623          	sw	zero,-1748(a5) # 8000cbd8 <pr+0x18>
    800072b4:	00000097          	auipc	ra,0x0
    800072b8:	034080e7          	jalr	52(ra) # 800072e8 <__printf>
    800072bc:	00048513          	mv	a0,s1
    800072c0:	00000097          	auipc	ra,0x0
    800072c4:	028080e7          	jalr	40(ra) # 800072e8 <__printf>
    800072c8:	00002517          	auipc	a0,0x2
    800072cc:	28050513          	addi	a0,a0,640 # 80009548 <_ZZ13kprintIntegermE6digits+0x308>
    800072d0:	00000097          	auipc	ra,0x0
    800072d4:	018080e7          	jalr	24(ra) # 800072e8 <__printf>
    800072d8:	00100793          	li	a5,1
    800072dc:	00004717          	auipc	a4,0x4
    800072e0:	5ef72623          	sw	a5,1516(a4) # 8000b8c8 <panicked>
    800072e4:	0000006f          	j	800072e4 <panic+0x58>

00000000800072e8 <__printf>:
    800072e8:	f3010113          	addi	sp,sp,-208
    800072ec:	08813023          	sd	s0,128(sp)
    800072f0:	07313423          	sd	s3,104(sp)
    800072f4:	09010413          	addi	s0,sp,144
    800072f8:	05813023          	sd	s8,64(sp)
    800072fc:	08113423          	sd	ra,136(sp)
    80007300:	06913c23          	sd	s1,120(sp)
    80007304:	07213823          	sd	s2,112(sp)
    80007308:	07413023          	sd	s4,96(sp)
    8000730c:	05513c23          	sd	s5,88(sp)
    80007310:	05613823          	sd	s6,80(sp)
    80007314:	05713423          	sd	s7,72(sp)
    80007318:	03913c23          	sd	s9,56(sp)
    8000731c:	03a13823          	sd	s10,48(sp)
    80007320:	03b13423          	sd	s11,40(sp)
    80007324:	00006317          	auipc	t1,0x6
    80007328:	89c30313          	addi	t1,t1,-1892 # 8000cbc0 <pr>
    8000732c:	01832c03          	lw	s8,24(t1)
    80007330:	00b43423          	sd	a1,8(s0)
    80007334:	00c43823          	sd	a2,16(s0)
    80007338:	00d43c23          	sd	a3,24(s0)
    8000733c:	02e43023          	sd	a4,32(s0)
    80007340:	02f43423          	sd	a5,40(s0)
    80007344:	03043823          	sd	a6,48(s0)
    80007348:	03143c23          	sd	a7,56(s0)
    8000734c:	00050993          	mv	s3,a0
    80007350:	4a0c1663          	bnez	s8,800077fc <__printf+0x514>
    80007354:	60098c63          	beqz	s3,8000796c <__printf+0x684>
    80007358:	0009c503          	lbu	a0,0(s3)
    8000735c:	00840793          	addi	a5,s0,8
    80007360:	f6f43c23          	sd	a5,-136(s0)
    80007364:	00000493          	li	s1,0
    80007368:	22050063          	beqz	a0,80007588 <__printf+0x2a0>
    8000736c:	00002a37          	lui	s4,0x2
    80007370:	00018ab7          	lui	s5,0x18
    80007374:	000f4b37          	lui	s6,0xf4
    80007378:	00989bb7          	lui	s7,0x989
    8000737c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80007380:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80007384:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80007388:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    8000738c:	00148c9b          	addiw	s9,s1,1
    80007390:	02500793          	li	a5,37
    80007394:	01998933          	add	s2,s3,s9
    80007398:	38f51263          	bne	a0,a5,8000771c <__printf+0x434>
    8000739c:	00094783          	lbu	a5,0(s2)
    800073a0:	00078c9b          	sext.w	s9,a5
    800073a4:	1e078263          	beqz	a5,80007588 <__printf+0x2a0>
    800073a8:	0024849b          	addiw	s1,s1,2
    800073ac:	07000713          	li	a4,112
    800073b0:	00998933          	add	s2,s3,s1
    800073b4:	38e78a63          	beq	a5,a4,80007748 <__printf+0x460>
    800073b8:	20f76863          	bltu	a4,a5,800075c8 <__printf+0x2e0>
    800073bc:	42a78863          	beq	a5,a0,800077ec <__printf+0x504>
    800073c0:	06400713          	li	a4,100
    800073c4:	40e79663          	bne	a5,a4,800077d0 <__printf+0x4e8>
    800073c8:	f7843783          	ld	a5,-136(s0)
    800073cc:	0007a603          	lw	a2,0(a5)
    800073d0:	00878793          	addi	a5,a5,8
    800073d4:	f6f43c23          	sd	a5,-136(s0)
    800073d8:	42064a63          	bltz	a2,8000780c <__printf+0x524>
    800073dc:	00a00713          	li	a4,10
    800073e0:	02e677bb          	remuw	a5,a2,a4
    800073e4:	00002d97          	auipc	s11,0x2
    800073e8:	404d8d93          	addi	s11,s11,1028 # 800097e8 <digits>
    800073ec:	00900593          	li	a1,9
    800073f0:	0006051b          	sext.w	a0,a2
    800073f4:	00000c93          	li	s9,0
    800073f8:	02079793          	slli	a5,a5,0x20
    800073fc:	0207d793          	srli	a5,a5,0x20
    80007400:	00fd87b3          	add	a5,s11,a5
    80007404:	0007c783          	lbu	a5,0(a5)
    80007408:	02e656bb          	divuw	a3,a2,a4
    8000740c:	f8f40023          	sb	a5,-128(s0)
    80007410:	14c5d863          	bge	a1,a2,80007560 <__printf+0x278>
    80007414:	06300593          	li	a1,99
    80007418:	00100c93          	li	s9,1
    8000741c:	02e6f7bb          	remuw	a5,a3,a4
    80007420:	02079793          	slli	a5,a5,0x20
    80007424:	0207d793          	srli	a5,a5,0x20
    80007428:	00fd87b3          	add	a5,s11,a5
    8000742c:	0007c783          	lbu	a5,0(a5)
    80007430:	02e6d73b          	divuw	a4,a3,a4
    80007434:	f8f400a3          	sb	a5,-127(s0)
    80007438:	12a5f463          	bgeu	a1,a0,80007560 <__printf+0x278>
    8000743c:	00a00693          	li	a3,10
    80007440:	00900593          	li	a1,9
    80007444:	02d777bb          	remuw	a5,a4,a3
    80007448:	02079793          	slli	a5,a5,0x20
    8000744c:	0207d793          	srli	a5,a5,0x20
    80007450:	00fd87b3          	add	a5,s11,a5
    80007454:	0007c503          	lbu	a0,0(a5)
    80007458:	02d757bb          	divuw	a5,a4,a3
    8000745c:	f8a40123          	sb	a0,-126(s0)
    80007460:	48e5f263          	bgeu	a1,a4,800078e4 <__printf+0x5fc>
    80007464:	06300513          	li	a0,99
    80007468:	02d7f5bb          	remuw	a1,a5,a3
    8000746c:	02059593          	slli	a1,a1,0x20
    80007470:	0205d593          	srli	a1,a1,0x20
    80007474:	00bd85b3          	add	a1,s11,a1
    80007478:	0005c583          	lbu	a1,0(a1)
    8000747c:	02d7d7bb          	divuw	a5,a5,a3
    80007480:	f8b401a3          	sb	a1,-125(s0)
    80007484:	48e57263          	bgeu	a0,a4,80007908 <__printf+0x620>
    80007488:	3e700513          	li	a0,999
    8000748c:	02d7f5bb          	remuw	a1,a5,a3
    80007490:	02059593          	slli	a1,a1,0x20
    80007494:	0205d593          	srli	a1,a1,0x20
    80007498:	00bd85b3          	add	a1,s11,a1
    8000749c:	0005c583          	lbu	a1,0(a1)
    800074a0:	02d7d7bb          	divuw	a5,a5,a3
    800074a4:	f8b40223          	sb	a1,-124(s0)
    800074a8:	46e57663          	bgeu	a0,a4,80007914 <__printf+0x62c>
    800074ac:	02d7f5bb          	remuw	a1,a5,a3
    800074b0:	02059593          	slli	a1,a1,0x20
    800074b4:	0205d593          	srli	a1,a1,0x20
    800074b8:	00bd85b3          	add	a1,s11,a1
    800074bc:	0005c583          	lbu	a1,0(a1)
    800074c0:	02d7d7bb          	divuw	a5,a5,a3
    800074c4:	f8b402a3          	sb	a1,-123(s0)
    800074c8:	46ea7863          	bgeu	s4,a4,80007938 <__printf+0x650>
    800074cc:	02d7f5bb          	remuw	a1,a5,a3
    800074d0:	02059593          	slli	a1,a1,0x20
    800074d4:	0205d593          	srli	a1,a1,0x20
    800074d8:	00bd85b3          	add	a1,s11,a1
    800074dc:	0005c583          	lbu	a1,0(a1)
    800074e0:	02d7d7bb          	divuw	a5,a5,a3
    800074e4:	f8b40323          	sb	a1,-122(s0)
    800074e8:	3eeaf863          	bgeu	s5,a4,800078d8 <__printf+0x5f0>
    800074ec:	02d7f5bb          	remuw	a1,a5,a3
    800074f0:	02059593          	slli	a1,a1,0x20
    800074f4:	0205d593          	srli	a1,a1,0x20
    800074f8:	00bd85b3          	add	a1,s11,a1
    800074fc:	0005c583          	lbu	a1,0(a1)
    80007500:	02d7d7bb          	divuw	a5,a5,a3
    80007504:	f8b403a3          	sb	a1,-121(s0)
    80007508:	42eb7e63          	bgeu	s6,a4,80007944 <__printf+0x65c>
    8000750c:	02d7f5bb          	remuw	a1,a5,a3
    80007510:	02059593          	slli	a1,a1,0x20
    80007514:	0205d593          	srli	a1,a1,0x20
    80007518:	00bd85b3          	add	a1,s11,a1
    8000751c:	0005c583          	lbu	a1,0(a1)
    80007520:	02d7d7bb          	divuw	a5,a5,a3
    80007524:	f8b40423          	sb	a1,-120(s0)
    80007528:	42ebfc63          	bgeu	s7,a4,80007960 <__printf+0x678>
    8000752c:	02079793          	slli	a5,a5,0x20
    80007530:	0207d793          	srli	a5,a5,0x20
    80007534:	00fd8db3          	add	s11,s11,a5
    80007538:	000dc703          	lbu	a4,0(s11)
    8000753c:	00a00793          	li	a5,10
    80007540:	00900c93          	li	s9,9
    80007544:	f8e404a3          	sb	a4,-119(s0)
    80007548:	00065c63          	bgez	a2,80007560 <__printf+0x278>
    8000754c:	f9040713          	addi	a4,s0,-112
    80007550:	00f70733          	add	a4,a4,a5
    80007554:	02d00693          	li	a3,45
    80007558:	fed70823          	sb	a3,-16(a4)
    8000755c:	00078c93          	mv	s9,a5
    80007560:	f8040793          	addi	a5,s0,-128
    80007564:	01978cb3          	add	s9,a5,s9
    80007568:	f7f40d13          	addi	s10,s0,-129
    8000756c:	000cc503          	lbu	a0,0(s9)
    80007570:	fffc8c93          	addi	s9,s9,-1
    80007574:	00000097          	auipc	ra,0x0
    80007578:	b90080e7          	jalr	-1136(ra) # 80007104 <consputc>
    8000757c:	ffac98e3          	bne	s9,s10,8000756c <__printf+0x284>
    80007580:	00094503          	lbu	a0,0(s2)
    80007584:	e00514e3          	bnez	a0,8000738c <__printf+0xa4>
    80007588:	1a0c1663          	bnez	s8,80007734 <__printf+0x44c>
    8000758c:	08813083          	ld	ra,136(sp)
    80007590:	08013403          	ld	s0,128(sp)
    80007594:	07813483          	ld	s1,120(sp)
    80007598:	07013903          	ld	s2,112(sp)
    8000759c:	06813983          	ld	s3,104(sp)
    800075a0:	06013a03          	ld	s4,96(sp)
    800075a4:	05813a83          	ld	s5,88(sp)
    800075a8:	05013b03          	ld	s6,80(sp)
    800075ac:	04813b83          	ld	s7,72(sp)
    800075b0:	04013c03          	ld	s8,64(sp)
    800075b4:	03813c83          	ld	s9,56(sp)
    800075b8:	03013d03          	ld	s10,48(sp)
    800075bc:	02813d83          	ld	s11,40(sp)
    800075c0:	0d010113          	addi	sp,sp,208
    800075c4:	00008067          	ret
    800075c8:	07300713          	li	a4,115
    800075cc:	1ce78a63          	beq	a5,a4,800077a0 <__printf+0x4b8>
    800075d0:	07800713          	li	a4,120
    800075d4:	1ee79e63          	bne	a5,a4,800077d0 <__printf+0x4e8>
    800075d8:	f7843783          	ld	a5,-136(s0)
    800075dc:	0007a703          	lw	a4,0(a5)
    800075e0:	00878793          	addi	a5,a5,8
    800075e4:	f6f43c23          	sd	a5,-136(s0)
    800075e8:	28074263          	bltz	a4,8000786c <__printf+0x584>
    800075ec:	00002d97          	auipc	s11,0x2
    800075f0:	1fcd8d93          	addi	s11,s11,508 # 800097e8 <digits>
    800075f4:	00f77793          	andi	a5,a4,15
    800075f8:	00fd87b3          	add	a5,s11,a5
    800075fc:	0007c683          	lbu	a3,0(a5)
    80007600:	00f00613          	li	a2,15
    80007604:	0007079b          	sext.w	a5,a4
    80007608:	f8d40023          	sb	a3,-128(s0)
    8000760c:	0047559b          	srliw	a1,a4,0x4
    80007610:	0047569b          	srliw	a3,a4,0x4
    80007614:	00000c93          	li	s9,0
    80007618:	0ee65063          	bge	a2,a4,800076f8 <__printf+0x410>
    8000761c:	00f6f693          	andi	a3,a3,15
    80007620:	00dd86b3          	add	a3,s11,a3
    80007624:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    80007628:	0087d79b          	srliw	a5,a5,0x8
    8000762c:	00100c93          	li	s9,1
    80007630:	f8d400a3          	sb	a3,-127(s0)
    80007634:	0cb67263          	bgeu	a2,a1,800076f8 <__printf+0x410>
    80007638:	00f7f693          	andi	a3,a5,15
    8000763c:	00dd86b3          	add	a3,s11,a3
    80007640:	0006c583          	lbu	a1,0(a3)
    80007644:	00f00613          	li	a2,15
    80007648:	0047d69b          	srliw	a3,a5,0x4
    8000764c:	f8b40123          	sb	a1,-126(s0)
    80007650:	0047d593          	srli	a1,a5,0x4
    80007654:	28f67e63          	bgeu	a2,a5,800078f0 <__printf+0x608>
    80007658:	00f6f693          	andi	a3,a3,15
    8000765c:	00dd86b3          	add	a3,s11,a3
    80007660:	0006c503          	lbu	a0,0(a3)
    80007664:	0087d813          	srli	a6,a5,0x8
    80007668:	0087d69b          	srliw	a3,a5,0x8
    8000766c:	f8a401a3          	sb	a0,-125(s0)
    80007670:	28b67663          	bgeu	a2,a1,800078fc <__printf+0x614>
    80007674:	00f6f693          	andi	a3,a3,15
    80007678:	00dd86b3          	add	a3,s11,a3
    8000767c:	0006c583          	lbu	a1,0(a3)
    80007680:	00c7d513          	srli	a0,a5,0xc
    80007684:	00c7d69b          	srliw	a3,a5,0xc
    80007688:	f8b40223          	sb	a1,-124(s0)
    8000768c:	29067a63          	bgeu	a2,a6,80007920 <__printf+0x638>
    80007690:	00f6f693          	andi	a3,a3,15
    80007694:	00dd86b3          	add	a3,s11,a3
    80007698:	0006c583          	lbu	a1,0(a3)
    8000769c:	0107d813          	srli	a6,a5,0x10
    800076a0:	0107d69b          	srliw	a3,a5,0x10
    800076a4:	f8b402a3          	sb	a1,-123(s0)
    800076a8:	28a67263          	bgeu	a2,a0,8000792c <__printf+0x644>
    800076ac:	00f6f693          	andi	a3,a3,15
    800076b0:	00dd86b3          	add	a3,s11,a3
    800076b4:	0006c683          	lbu	a3,0(a3)
    800076b8:	0147d79b          	srliw	a5,a5,0x14
    800076bc:	f8d40323          	sb	a3,-122(s0)
    800076c0:	21067663          	bgeu	a2,a6,800078cc <__printf+0x5e4>
    800076c4:	02079793          	slli	a5,a5,0x20
    800076c8:	0207d793          	srli	a5,a5,0x20
    800076cc:	00fd8db3          	add	s11,s11,a5
    800076d0:	000dc683          	lbu	a3,0(s11)
    800076d4:	00800793          	li	a5,8
    800076d8:	00700c93          	li	s9,7
    800076dc:	f8d403a3          	sb	a3,-121(s0)
    800076e0:	00075c63          	bgez	a4,800076f8 <__printf+0x410>
    800076e4:	f9040713          	addi	a4,s0,-112
    800076e8:	00f70733          	add	a4,a4,a5
    800076ec:	02d00693          	li	a3,45
    800076f0:	fed70823          	sb	a3,-16(a4)
    800076f4:	00078c93          	mv	s9,a5
    800076f8:	f8040793          	addi	a5,s0,-128
    800076fc:	01978cb3          	add	s9,a5,s9
    80007700:	f7f40d13          	addi	s10,s0,-129
    80007704:	000cc503          	lbu	a0,0(s9)
    80007708:	fffc8c93          	addi	s9,s9,-1
    8000770c:	00000097          	auipc	ra,0x0
    80007710:	9f8080e7          	jalr	-1544(ra) # 80007104 <consputc>
    80007714:	ff9d18e3          	bne	s10,s9,80007704 <__printf+0x41c>
    80007718:	0100006f          	j	80007728 <__printf+0x440>
    8000771c:	00000097          	auipc	ra,0x0
    80007720:	9e8080e7          	jalr	-1560(ra) # 80007104 <consputc>
    80007724:	000c8493          	mv	s1,s9
    80007728:	00094503          	lbu	a0,0(s2)
    8000772c:	c60510e3          	bnez	a0,8000738c <__printf+0xa4>
    80007730:	e40c0ee3          	beqz	s8,8000758c <__printf+0x2a4>
    80007734:	00005517          	auipc	a0,0x5
    80007738:	48c50513          	addi	a0,a0,1164 # 8000cbc0 <pr>
    8000773c:	00001097          	auipc	ra,0x1
    80007740:	94c080e7          	jalr	-1716(ra) # 80008088 <release>
    80007744:	e49ff06f          	j	8000758c <__printf+0x2a4>
    80007748:	f7843783          	ld	a5,-136(s0)
    8000774c:	03000513          	li	a0,48
    80007750:	01000d13          	li	s10,16
    80007754:	00878713          	addi	a4,a5,8
    80007758:	0007bc83          	ld	s9,0(a5)
    8000775c:	f6e43c23          	sd	a4,-136(s0)
    80007760:	00000097          	auipc	ra,0x0
    80007764:	9a4080e7          	jalr	-1628(ra) # 80007104 <consputc>
    80007768:	07800513          	li	a0,120
    8000776c:	00000097          	auipc	ra,0x0
    80007770:	998080e7          	jalr	-1640(ra) # 80007104 <consputc>
    80007774:	00002d97          	auipc	s11,0x2
    80007778:	074d8d93          	addi	s11,s11,116 # 800097e8 <digits>
    8000777c:	03ccd793          	srli	a5,s9,0x3c
    80007780:	00fd87b3          	add	a5,s11,a5
    80007784:	0007c503          	lbu	a0,0(a5)
    80007788:	fffd0d1b          	addiw	s10,s10,-1
    8000778c:	004c9c93          	slli	s9,s9,0x4
    80007790:	00000097          	auipc	ra,0x0
    80007794:	974080e7          	jalr	-1676(ra) # 80007104 <consputc>
    80007798:	fe0d12e3          	bnez	s10,8000777c <__printf+0x494>
    8000779c:	f8dff06f          	j	80007728 <__printf+0x440>
    800077a0:	f7843783          	ld	a5,-136(s0)
    800077a4:	0007bc83          	ld	s9,0(a5)
    800077a8:	00878793          	addi	a5,a5,8
    800077ac:	f6f43c23          	sd	a5,-136(s0)
    800077b0:	000c9a63          	bnez	s9,800077c4 <__printf+0x4dc>
    800077b4:	1080006f          	j	800078bc <__printf+0x5d4>
    800077b8:	001c8c93          	addi	s9,s9,1
    800077bc:	00000097          	auipc	ra,0x0
    800077c0:	948080e7          	jalr	-1720(ra) # 80007104 <consputc>
    800077c4:	000cc503          	lbu	a0,0(s9)
    800077c8:	fe0518e3          	bnez	a0,800077b8 <__printf+0x4d0>
    800077cc:	f5dff06f          	j	80007728 <__printf+0x440>
    800077d0:	02500513          	li	a0,37
    800077d4:	00000097          	auipc	ra,0x0
    800077d8:	930080e7          	jalr	-1744(ra) # 80007104 <consputc>
    800077dc:	000c8513          	mv	a0,s9
    800077e0:	00000097          	auipc	ra,0x0
    800077e4:	924080e7          	jalr	-1756(ra) # 80007104 <consputc>
    800077e8:	f41ff06f          	j	80007728 <__printf+0x440>
    800077ec:	02500513          	li	a0,37
    800077f0:	00000097          	auipc	ra,0x0
    800077f4:	914080e7          	jalr	-1772(ra) # 80007104 <consputc>
    800077f8:	f31ff06f          	j	80007728 <__printf+0x440>
    800077fc:	00030513          	mv	a0,t1
    80007800:	00000097          	auipc	ra,0x0
    80007804:	7bc080e7          	jalr	1980(ra) # 80007fbc <acquire>
    80007808:	b4dff06f          	j	80007354 <__printf+0x6c>
    8000780c:	40c0053b          	negw	a0,a2
    80007810:	00a00713          	li	a4,10
    80007814:	02e576bb          	remuw	a3,a0,a4
    80007818:	00002d97          	auipc	s11,0x2
    8000781c:	fd0d8d93          	addi	s11,s11,-48 # 800097e8 <digits>
    80007820:	ff700593          	li	a1,-9
    80007824:	02069693          	slli	a3,a3,0x20
    80007828:	0206d693          	srli	a3,a3,0x20
    8000782c:	00dd86b3          	add	a3,s11,a3
    80007830:	0006c683          	lbu	a3,0(a3)
    80007834:	02e557bb          	divuw	a5,a0,a4
    80007838:	f8d40023          	sb	a3,-128(s0)
    8000783c:	10b65e63          	bge	a2,a1,80007958 <__printf+0x670>
    80007840:	06300593          	li	a1,99
    80007844:	02e7f6bb          	remuw	a3,a5,a4
    80007848:	02069693          	slli	a3,a3,0x20
    8000784c:	0206d693          	srli	a3,a3,0x20
    80007850:	00dd86b3          	add	a3,s11,a3
    80007854:	0006c683          	lbu	a3,0(a3)
    80007858:	02e7d73b          	divuw	a4,a5,a4
    8000785c:	00200793          	li	a5,2
    80007860:	f8d400a3          	sb	a3,-127(s0)
    80007864:	bca5ece3          	bltu	a1,a0,8000743c <__printf+0x154>
    80007868:	ce5ff06f          	j	8000754c <__printf+0x264>
    8000786c:	40e007bb          	negw	a5,a4
    80007870:	00002d97          	auipc	s11,0x2
    80007874:	f78d8d93          	addi	s11,s11,-136 # 800097e8 <digits>
    80007878:	00f7f693          	andi	a3,a5,15
    8000787c:	00dd86b3          	add	a3,s11,a3
    80007880:	0006c583          	lbu	a1,0(a3)
    80007884:	ff100613          	li	a2,-15
    80007888:	0047d69b          	srliw	a3,a5,0x4
    8000788c:	f8b40023          	sb	a1,-128(s0)
    80007890:	0047d59b          	srliw	a1,a5,0x4
    80007894:	0ac75e63          	bge	a4,a2,80007950 <__printf+0x668>
    80007898:	00f6f693          	andi	a3,a3,15
    8000789c:	00dd86b3          	add	a3,s11,a3
    800078a0:	0006c603          	lbu	a2,0(a3)
    800078a4:	00f00693          	li	a3,15
    800078a8:	0087d79b          	srliw	a5,a5,0x8
    800078ac:	f8c400a3          	sb	a2,-127(s0)
    800078b0:	d8b6e4e3          	bltu	a3,a1,80007638 <__printf+0x350>
    800078b4:	00200793          	li	a5,2
    800078b8:	e2dff06f          	j	800076e4 <__printf+0x3fc>
    800078bc:	00002c97          	auipc	s9,0x2
    800078c0:	f0cc8c93          	addi	s9,s9,-244 # 800097c8 <_ZZ13kprintIntegermE6digits+0x588>
    800078c4:	02800513          	li	a0,40
    800078c8:	ef1ff06f          	j	800077b8 <__printf+0x4d0>
    800078cc:	00700793          	li	a5,7
    800078d0:	00600c93          	li	s9,6
    800078d4:	e0dff06f          	j	800076e0 <__printf+0x3f8>
    800078d8:	00700793          	li	a5,7
    800078dc:	00600c93          	li	s9,6
    800078e0:	c69ff06f          	j	80007548 <__printf+0x260>
    800078e4:	00300793          	li	a5,3
    800078e8:	00200c93          	li	s9,2
    800078ec:	c5dff06f          	j	80007548 <__printf+0x260>
    800078f0:	00300793          	li	a5,3
    800078f4:	00200c93          	li	s9,2
    800078f8:	de9ff06f          	j	800076e0 <__printf+0x3f8>
    800078fc:	00400793          	li	a5,4
    80007900:	00300c93          	li	s9,3
    80007904:	dddff06f          	j	800076e0 <__printf+0x3f8>
    80007908:	00400793          	li	a5,4
    8000790c:	00300c93          	li	s9,3
    80007910:	c39ff06f          	j	80007548 <__printf+0x260>
    80007914:	00500793          	li	a5,5
    80007918:	00400c93          	li	s9,4
    8000791c:	c2dff06f          	j	80007548 <__printf+0x260>
    80007920:	00500793          	li	a5,5
    80007924:	00400c93          	li	s9,4
    80007928:	db9ff06f          	j	800076e0 <__printf+0x3f8>
    8000792c:	00600793          	li	a5,6
    80007930:	00500c93          	li	s9,5
    80007934:	dadff06f          	j	800076e0 <__printf+0x3f8>
    80007938:	00600793          	li	a5,6
    8000793c:	00500c93          	li	s9,5
    80007940:	c09ff06f          	j	80007548 <__printf+0x260>
    80007944:	00800793          	li	a5,8
    80007948:	00700c93          	li	s9,7
    8000794c:	bfdff06f          	j	80007548 <__printf+0x260>
    80007950:	00100793          	li	a5,1
    80007954:	d91ff06f          	j	800076e4 <__printf+0x3fc>
    80007958:	00100793          	li	a5,1
    8000795c:	bf1ff06f          	j	8000754c <__printf+0x264>
    80007960:	00900793          	li	a5,9
    80007964:	00800c93          	li	s9,8
    80007968:	be1ff06f          	j	80007548 <__printf+0x260>
    8000796c:	00002517          	auipc	a0,0x2
    80007970:	e6450513          	addi	a0,a0,-412 # 800097d0 <_ZZ13kprintIntegermE6digits+0x590>
    80007974:	00000097          	auipc	ra,0x0
    80007978:	918080e7          	jalr	-1768(ra) # 8000728c <panic>

000000008000797c <printfinit>:
    8000797c:	fe010113          	addi	sp,sp,-32
    80007980:	00813823          	sd	s0,16(sp)
    80007984:	00913423          	sd	s1,8(sp)
    80007988:	00113c23          	sd	ra,24(sp)
    8000798c:	02010413          	addi	s0,sp,32
    80007990:	00005497          	auipc	s1,0x5
    80007994:	23048493          	addi	s1,s1,560 # 8000cbc0 <pr>
    80007998:	00048513          	mv	a0,s1
    8000799c:	00002597          	auipc	a1,0x2
    800079a0:	e4458593          	addi	a1,a1,-444 # 800097e0 <_ZZ13kprintIntegermE6digits+0x5a0>
    800079a4:	00000097          	auipc	ra,0x0
    800079a8:	5f4080e7          	jalr	1524(ra) # 80007f98 <initlock>
    800079ac:	01813083          	ld	ra,24(sp)
    800079b0:	01013403          	ld	s0,16(sp)
    800079b4:	0004ac23          	sw	zero,24(s1)
    800079b8:	00813483          	ld	s1,8(sp)
    800079bc:	02010113          	addi	sp,sp,32
    800079c0:	00008067          	ret

00000000800079c4 <uartinit>:
    800079c4:	ff010113          	addi	sp,sp,-16
    800079c8:	00813423          	sd	s0,8(sp)
    800079cc:	01010413          	addi	s0,sp,16
    800079d0:	100007b7          	lui	a5,0x10000
    800079d4:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    800079d8:	f8000713          	li	a4,-128
    800079dc:	00e781a3          	sb	a4,3(a5)
    800079e0:	00300713          	li	a4,3
    800079e4:	00e78023          	sb	a4,0(a5)
    800079e8:	000780a3          	sb	zero,1(a5)
    800079ec:	00e781a3          	sb	a4,3(a5)
    800079f0:	00700693          	li	a3,7
    800079f4:	00d78123          	sb	a3,2(a5)
    800079f8:	00e780a3          	sb	a4,1(a5)
    800079fc:	00813403          	ld	s0,8(sp)
    80007a00:	01010113          	addi	sp,sp,16
    80007a04:	00008067          	ret

0000000080007a08 <uartputc>:
    80007a08:	00004797          	auipc	a5,0x4
    80007a0c:	ec07a783          	lw	a5,-320(a5) # 8000b8c8 <panicked>
    80007a10:	00078463          	beqz	a5,80007a18 <uartputc+0x10>
    80007a14:	0000006f          	j	80007a14 <uartputc+0xc>
    80007a18:	fd010113          	addi	sp,sp,-48
    80007a1c:	02813023          	sd	s0,32(sp)
    80007a20:	00913c23          	sd	s1,24(sp)
    80007a24:	01213823          	sd	s2,16(sp)
    80007a28:	01313423          	sd	s3,8(sp)
    80007a2c:	02113423          	sd	ra,40(sp)
    80007a30:	03010413          	addi	s0,sp,48
    80007a34:	00004917          	auipc	s2,0x4
    80007a38:	e9c90913          	addi	s2,s2,-356 # 8000b8d0 <uart_tx_r>
    80007a3c:	00093783          	ld	a5,0(s2)
    80007a40:	00004497          	auipc	s1,0x4
    80007a44:	e9848493          	addi	s1,s1,-360 # 8000b8d8 <uart_tx_w>
    80007a48:	0004b703          	ld	a4,0(s1)
    80007a4c:	02078693          	addi	a3,a5,32
    80007a50:	00050993          	mv	s3,a0
    80007a54:	02e69c63          	bne	a3,a4,80007a8c <uartputc+0x84>
    80007a58:	00001097          	auipc	ra,0x1
    80007a5c:	834080e7          	jalr	-1996(ra) # 8000828c <push_on>
    80007a60:	00093783          	ld	a5,0(s2)
    80007a64:	0004b703          	ld	a4,0(s1)
    80007a68:	02078793          	addi	a5,a5,32
    80007a6c:	00e79463          	bne	a5,a4,80007a74 <uartputc+0x6c>
    80007a70:	0000006f          	j	80007a70 <uartputc+0x68>
    80007a74:	00001097          	auipc	ra,0x1
    80007a78:	88c080e7          	jalr	-1908(ra) # 80008300 <pop_on>
    80007a7c:	00093783          	ld	a5,0(s2)
    80007a80:	0004b703          	ld	a4,0(s1)
    80007a84:	02078693          	addi	a3,a5,32
    80007a88:	fce688e3          	beq	a3,a4,80007a58 <uartputc+0x50>
    80007a8c:	01f77693          	andi	a3,a4,31
    80007a90:	00005597          	auipc	a1,0x5
    80007a94:	15058593          	addi	a1,a1,336 # 8000cbe0 <uart_tx_buf>
    80007a98:	00d586b3          	add	a3,a1,a3
    80007a9c:	00170713          	addi	a4,a4,1
    80007aa0:	01368023          	sb	s3,0(a3)
    80007aa4:	00e4b023          	sd	a4,0(s1)
    80007aa8:	10000637          	lui	a2,0x10000
    80007aac:	02f71063          	bne	a4,a5,80007acc <uartputc+0xc4>
    80007ab0:	0340006f          	j	80007ae4 <uartputc+0xdc>
    80007ab4:	00074703          	lbu	a4,0(a4)
    80007ab8:	00f93023          	sd	a5,0(s2)
    80007abc:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80007ac0:	00093783          	ld	a5,0(s2)
    80007ac4:	0004b703          	ld	a4,0(s1)
    80007ac8:	00f70e63          	beq	a4,a5,80007ae4 <uartputc+0xdc>
    80007acc:	00564683          	lbu	a3,5(a2)
    80007ad0:	01f7f713          	andi	a4,a5,31
    80007ad4:	00e58733          	add	a4,a1,a4
    80007ad8:	0206f693          	andi	a3,a3,32
    80007adc:	00178793          	addi	a5,a5,1
    80007ae0:	fc069ae3          	bnez	a3,80007ab4 <uartputc+0xac>
    80007ae4:	02813083          	ld	ra,40(sp)
    80007ae8:	02013403          	ld	s0,32(sp)
    80007aec:	01813483          	ld	s1,24(sp)
    80007af0:	01013903          	ld	s2,16(sp)
    80007af4:	00813983          	ld	s3,8(sp)
    80007af8:	03010113          	addi	sp,sp,48
    80007afc:	00008067          	ret

0000000080007b00 <uartputc_sync>:
    80007b00:	ff010113          	addi	sp,sp,-16
    80007b04:	00813423          	sd	s0,8(sp)
    80007b08:	01010413          	addi	s0,sp,16
    80007b0c:	00004717          	auipc	a4,0x4
    80007b10:	dbc72703          	lw	a4,-580(a4) # 8000b8c8 <panicked>
    80007b14:	02071663          	bnez	a4,80007b40 <uartputc_sync+0x40>
    80007b18:	00050793          	mv	a5,a0
    80007b1c:	100006b7          	lui	a3,0x10000
    80007b20:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80007b24:	02077713          	andi	a4,a4,32
    80007b28:	fe070ce3          	beqz	a4,80007b20 <uartputc_sync+0x20>
    80007b2c:	0ff7f793          	andi	a5,a5,255
    80007b30:	00f68023          	sb	a5,0(a3)
    80007b34:	00813403          	ld	s0,8(sp)
    80007b38:	01010113          	addi	sp,sp,16
    80007b3c:	00008067          	ret
    80007b40:	0000006f          	j	80007b40 <uartputc_sync+0x40>

0000000080007b44 <uartstart>:
    80007b44:	ff010113          	addi	sp,sp,-16
    80007b48:	00813423          	sd	s0,8(sp)
    80007b4c:	01010413          	addi	s0,sp,16
    80007b50:	00004617          	auipc	a2,0x4
    80007b54:	d8060613          	addi	a2,a2,-640 # 8000b8d0 <uart_tx_r>
    80007b58:	00004517          	auipc	a0,0x4
    80007b5c:	d8050513          	addi	a0,a0,-640 # 8000b8d8 <uart_tx_w>
    80007b60:	00063783          	ld	a5,0(a2)
    80007b64:	00053703          	ld	a4,0(a0)
    80007b68:	04f70263          	beq	a4,a5,80007bac <uartstart+0x68>
    80007b6c:	100005b7          	lui	a1,0x10000
    80007b70:	00005817          	auipc	a6,0x5
    80007b74:	07080813          	addi	a6,a6,112 # 8000cbe0 <uart_tx_buf>
    80007b78:	01c0006f          	j	80007b94 <uartstart+0x50>
    80007b7c:	0006c703          	lbu	a4,0(a3)
    80007b80:	00f63023          	sd	a5,0(a2)
    80007b84:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007b88:	00063783          	ld	a5,0(a2)
    80007b8c:	00053703          	ld	a4,0(a0)
    80007b90:	00f70e63          	beq	a4,a5,80007bac <uartstart+0x68>
    80007b94:	01f7f713          	andi	a4,a5,31
    80007b98:	00e806b3          	add	a3,a6,a4
    80007b9c:	0055c703          	lbu	a4,5(a1)
    80007ba0:	00178793          	addi	a5,a5,1
    80007ba4:	02077713          	andi	a4,a4,32
    80007ba8:	fc071ae3          	bnez	a4,80007b7c <uartstart+0x38>
    80007bac:	00813403          	ld	s0,8(sp)
    80007bb0:	01010113          	addi	sp,sp,16
    80007bb4:	00008067          	ret

0000000080007bb8 <uartgetc>:
    80007bb8:	ff010113          	addi	sp,sp,-16
    80007bbc:	00813423          	sd	s0,8(sp)
    80007bc0:	01010413          	addi	s0,sp,16
    80007bc4:	10000737          	lui	a4,0x10000
    80007bc8:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80007bcc:	0017f793          	andi	a5,a5,1
    80007bd0:	00078c63          	beqz	a5,80007be8 <uartgetc+0x30>
    80007bd4:	00074503          	lbu	a0,0(a4)
    80007bd8:	0ff57513          	andi	a0,a0,255
    80007bdc:	00813403          	ld	s0,8(sp)
    80007be0:	01010113          	addi	sp,sp,16
    80007be4:	00008067          	ret
    80007be8:	fff00513          	li	a0,-1
    80007bec:	ff1ff06f          	j	80007bdc <uartgetc+0x24>

0000000080007bf0 <uartintr>:
    80007bf0:	100007b7          	lui	a5,0x10000
    80007bf4:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80007bf8:	0017f793          	andi	a5,a5,1
    80007bfc:	0a078463          	beqz	a5,80007ca4 <uartintr+0xb4>
    80007c00:	fe010113          	addi	sp,sp,-32
    80007c04:	00813823          	sd	s0,16(sp)
    80007c08:	00913423          	sd	s1,8(sp)
    80007c0c:	00113c23          	sd	ra,24(sp)
    80007c10:	02010413          	addi	s0,sp,32
    80007c14:	100004b7          	lui	s1,0x10000
    80007c18:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80007c1c:	0ff57513          	andi	a0,a0,255
    80007c20:	fffff097          	auipc	ra,0xfffff
    80007c24:	534080e7          	jalr	1332(ra) # 80007154 <consoleintr>
    80007c28:	0054c783          	lbu	a5,5(s1)
    80007c2c:	0017f793          	andi	a5,a5,1
    80007c30:	fe0794e3          	bnez	a5,80007c18 <uartintr+0x28>
    80007c34:	00004617          	auipc	a2,0x4
    80007c38:	c9c60613          	addi	a2,a2,-868 # 8000b8d0 <uart_tx_r>
    80007c3c:	00004517          	auipc	a0,0x4
    80007c40:	c9c50513          	addi	a0,a0,-868 # 8000b8d8 <uart_tx_w>
    80007c44:	00063783          	ld	a5,0(a2)
    80007c48:	00053703          	ld	a4,0(a0)
    80007c4c:	04f70263          	beq	a4,a5,80007c90 <uartintr+0xa0>
    80007c50:	100005b7          	lui	a1,0x10000
    80007c54:	00005817          	auipc	a6,0x5
    80007c58:	f8c80813          	addi	a6,a6,-116 # 8000cbe0 <uart_tx_buf>
    80007c5c:	01c0006f          	j	80007c78 <uartintr+0x88>
    80007c60:	0006c703          	lbu	a4,0(a3)
    80007c64:	00f63023          	sd	a5,0(a2)
    80007c68:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007c6c:	00063783          	ld	a5,0(a2)
    80007c70:	00053703          	ld	a4,0(a0)
    80007c74:	00f70e63          	beq	a4,a5,80007c90 <uartintr+0xa0>
    80007c78:	01f7f713          	andi	a4,a5,31
    80007c7c:	00e806b3          	add	a3,a6,a4
    80007c80:	0055c703          	lbu	a4,5(a1)
    80007c84:	00178793          	addi	a5,a5,1
    80007c88:	02077713          	andi	a4,a4,32
    80007c8c:	fc071ae3          	bnez	a4,80007c60 <uartintr+0x70>
    80007c90:	01813083          	ld	ra,24(sp)
    80007c94:	01013403          	ld	s0,16(sp)
    80007c98:	00813483          	ld	s1,8(sp)
    80007c9c:	02010113          	addi	sp,sp,32
    80007ca0:	00008067          	ret
    80007ca4:	00004617          	auipc	a2,0x4
    80007ca8:	c2c60613          	addi	a2,a2,-980 # 8000b8d0 <uart_tx_r>
    80007cac:	00004517          	auipc	a0,0x4
    80007cb0:	c2c50513          	addi	a0,a0,-980 # 8000b8d8 <uart_tx_w>
    80007cb4:	00063783          	ld	a5,0(a2)
    80007cb8:	00053703          	ld	a4,0(a0)
    80007cbc:	04f70263          	beq	a4,a5,80007d00 <uartintr+0x110>
    80007cc0:	100005b7          	lui	a1,0x10000
    80007cc4:	00005817          	auipc	a6,0x5
    80007cc8:	f1c80813          	addi	a6,a6,-228 # 8000cbe0 <uart_tx_buf>
    80007ccc:	01c0006f          	j	80007ce8 <uartintr+0xf8>
    80007cd0:	0006c703          	lbu	a4,0(a3)
    80007cd4:	00f63023          	sd	a5,0(a2)
    80007cd8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007cdc:	00063783          	ld	a5,0(a2)
    80007ce0:	00053703          	ld	a4,0(a0)
    80007ce4:	02f70063          	beq	a4,a5,80007d04 <uartintr+0x114>
    80007ce8:	01f7f713          	andi	a4,a5,31
    80007cec:	00e806b3          	add	a3,a6,a4
    80007cf0:	0055c703          	lbu	a4,5(a1)
    80007cf4:	00178793          	addi	a5,a5,1
    80007cf8:	02077713          	andi	a4,a4,32
    80007cfc:	fc071ae3          	bnez	a4,80007cd0 <uartintr+0xe0>
    80007d00:	00008067          	ret
    80007d04:	00008067          	ret

0000000080007d08 <kinit>:
    80007d08:	fc010113          	addi	sp,sp,-64
    80007d0c:	02913423          	sd	s1,40(sp)
    80007d10:	fffff7b7          	lui	a5,0xfffff
    80007d14:	00006497          	auipc	s1,0x6
    80007d18:	eeb48493          	addi	s1,s1,-277 # 8000dbff <end+0xfff>
    80007d1c:	02813823          	sd	s0,48(sp)
    80007d20:	01313c23          	sd	s3,24(sp)
    80007d24:	00f4f4b3          	and	s1,s1,a5
    80007d28:	02113c23          	sd	ra,56(sp)
    80007d2c:	03213023          	sd	s2,32(sp)
    80007d30:	01413823          	sd	s4,16(sp)
    80007d34:	01513423          	sd	s5,8(sp)
    80007d38:	04010413          	addi	s0,sp,64
    80007d3c:	000017b7          	lui	a5,0x1
    80007d40:	01100993          	li	s3,17
    80007d44:	00f487b3          	add	a5,s1,a5
    80007d48:	01b99993          	slli	s3,s3,0x1b
    80007d4c:	06f9e063          	bltu	s3,a5,80007dac <kinit+0xa4>
    80007d50:	00005a97          	auipc	s5,0x5
    80007d54:	eb0a8a93          	addi	s5,s5,-336 # 8000cc00 <end>
    80007d58:	0754ec63          	bltu	s1,s5,80007dd0 <kinit+0xc8>
    80007d5c:	0734fa63          	bgeu	s1,s3,80007dd0 <kinit+0xc8>
    80007d60:	00088a37          	lui	s4,0x88
    80007d64:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80007d68:	00004917          	auipc	s2,0x4
    80007d6c:	b7890913          	addi	s2,s2,-1160 # 8000b8e0 <kmem>
    80007d70:	00ca1a13          	slli	s4,s4,0xc
    80007d74:	0140006f          	j	80007d88 <kinit+0x80>
    80007d78:	000017b7          	lui	a5,0x1
    80007d7c:	00f484b3          	add	s1,s1,a5
    80007d80:	0554e863          	bltu	s1,s5,80007dd0 <kinit+0xc8>
    80007d84:	0534f663          	bgeu	s1,s3,80007dd0 <kinit+0xc8>
    80007d88:	00001637          	lui	a2,0x1
    80007d8c:	00100593          	li	a1,1
    80007d90:	00048513          	mv	a0,s1
    80007d94:	00000097          	auipc	ra,0x0
    80007d98:	5e4080e7          	jalr	1508(ra) # 80008378 <__memset>
    80007d9c:	00093783          	ld	a5,0(s2)
    80007da0:	00f4b023          	sd	a5,0(s1)
    80007da4:	00993023          	sd	s1,0(s2)
    80007da8:	fd4498e3          	bne	s1,s4,80007d78 <kinit+0x70>
    80007dac:	03813083          	ld	ra,56(sp)
    80007db0:	03013403          	ld	s0,48(sp)
    80007db4:	02813483          	ld	s1,40(sp)
    80007db8:	02013903          	ld	s2,32(sp)
    80007dbc:	01813983          	ld	s3,24(sp)
    80007dc0:	01013a03          	ld	s4,16(sp)
    80007dc4:	00813a83          	ld	s5,8(sp)
    80007dc8:	04010113          	addi	sp,sp,64
    80007dcc:	00008067          	ret
    80007dd0:	00002517          	auipc	a0,0x2
    80007dd4:	a3050513          	addi	a0,a0,-1488 # 80009800 <digits+0x18>
    80007dd8:	fffff097          	auipc	ra,0xfffff
    80007ddc:	4b4080e7          	jalr	1204(ra) # 8000728c <panic>

0000000080007de0 <freerange>:
    80007de0:	fc010113          	addi	sp,sp,-64
    80007de4:	000017b7          	lui	a5,0x1
    80007de8:	02913423          	sd	s1,40(sp)
    80007dec:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80007df0:	009504b3          	add	s1,a0,s1
    80007df4:	fffff537          	lui	a0,0xfffff
    80007df8:	02813823          	sd	s0,48(sp)
    80007dfc:	02113c23          	sd	ra,56(sp)
    80007e00:	03213023          	sd	s2,32(sp)
    80007e04:	01313c23          	sd	s3,24(sp)
    80007e08:	01413823          	sd	s4,16(sp)
    80007e0c:	01513423          	sd	s5,8(sp)
    80007e10:	01613023          	sd	s6,0(sp)
    80007e14:	04010413          	addi	s0,sp,64
    80007e18:	00a4f4b3          	and	s1,s1,a0
    80007e1c:	00f487b3          	add	a5,s1,a5
    80007e20:	06f5e463          	bltu	a1,a5,80007e88 <freerange+0xa8>
    80007e24:	00005a97          	auipc	s5,0x5
    80007e28:	ddca8a93          	addi	s5,s5,-548 # 8000cc00 <end>
    80007e2c:	0954e263          	bltu	s1,s5,80007eb0 <freerange+0xd0>
    80007e30:	01100993          	li	s3,17
    80007e34:	01b99993          	slli	s3,s3,0x1b
    80007e38:	0734fc63          	bgeu	s1,s3,80007eb0 <freerange+0xd0>
    80007e3c:	00058a13          	mv	s4,a1
    80007e40:	00004917          	auipc	s2,0x4
    80007e44:	aa090913          	addi	s2,s2,-1376 # 8000b8e0 <kmem>
    80007e48:	00002b37          	lui	s6,0x2
    80007e4c:	0140006f          	j	80007e60 <freerange+0x80>
    80007e50:	000017b7          	lui	a5,0x1
    80007e54:	00f484b3          	add	s1,s1,a5
    80007e58:	0554ec63          	bltu	s1,s5,80007eb0 <freerange+0xd0>
    80007e5c:	0534fa63          	bgeu	s1,s3,80007eb0 <freerange+0xd0>
    80007e60:	00001637          	lui	a2,0x1
    80007e64:	00100593          	li	a1,1
    80007e68:	00048513          	mv	a0,s1
    80007e6c:	00000097          	auipc	ra,0x0
    80007e70:	50c080e7          	jalr	1292(ra) # 80008378 <__memset>
    80007e74:	00093703          	ld	a4,0(s2)
    80007e78:	016487b3          	add	a5,s1,s6
    80007e7c:	00e4b023          	sd	a4,0(s1)
    80007e80:	00993023          	sd	s1,0(s2)
    80007e84:	fcfa76e3          	bgeu	s4,a5,80007e50 <freerange+0x70>
    80007e88:	03813083          	ld	ra,56(sp)
    80007e8c:	03013403          	ld	s0,48(sp)
    80007e90:	02813483          	ld	s1,40(sp)
    80007e94:	02013903          	ld	s2,32(sp)
    80007e98:	01813983          	ld	s3,24(sp)
    80007e9c:	01013a03          	ld	s4,16(sp)
    80007ea0:	00813a83          	ld	s5,8(sp)
    80007ea4:	00013b03          	ld	s6,0(sp)
    80007ea8:	04010113          	addi	sp,sp,64
    80007eac:	00008067          	ret
    80007eb0:	00002517          	auipc	a0,0x2
    80007eb4:	95050513          	addi	a0,a0,-1712 # 80009800 <digits+0x18>
    80007eb8:	fffff097          	auipc	ra,0xfffff
    80007ebc:	3d4080e7          	jalr	980(ra) # 8000728c <panic>

0000000080007ec0 <kfree>:
    80007ec0:	fe010113          	addi	sp,sp,-32
    80007ec4:	00813823          	sd	s0,16(sp)
    80007ec8:	00113c23          	sd	ra,24(sp)
    80007ecc:	00913423          	sd	s1,8(sp)
    80007ed0:	02010413          	addi	s0,sp,32
    80007ed4:	03451793          	slli	a5,a0,0x34
    80007ed8:	04079c63          	bnez	a5,80007f30 <kfree+0x70>
    80007edc:	00005797          	auipc	a5,0x5
    80007ee0:	d2478793          	addi	a5,a5,-732 # 8000cc00 <end>
    80007ee4:	00050493          	mv	s1,a0
    80007ee8:	04f56463          	bltu	a0,a5,80007f30 <kfree+0x70>
    80007eec:	01100793          	li	a5,17
    80007ef0:	01b79793          	slli	a5,a5,0x1b
    80007ef4:	02f57e63          	bgeu	a0,a5,80007f30 <kfree+0x70>
    80007ef8:	00001637          	lui	a2,0x1
    80007efc:	00100593          	li	a1,1
    80007f00:	00000097          	auipc	ra,0x0
    80007f04:	478080e7          	jalr	1144(ra) # 80008378 <__memset>
    80007f08:	00004797          	auipc	a5,0x4
    80007f0c:	9d878793          	addi	a5,a5,-1576 # 8000b8e0 <kmem>
    80007f10:	0007b703          	ld	a4,0(a5)
    80007f14:	01813083          	ld	ra,24(sp)
    80007f18:	01013403          	ld	s0,16(sp)
    80007f1c:	00e4b023          	sd	a4,0(s1)
    80007f20:	0097b023          	sd	s1,0(a5)
    80007f24:	00813483          	ld	s1,8(sp)
    80007f28:	02010113          	addi	sp,sp,32
    80007f2c:	00008067          	ret
    80007f30:	00002517          	auipc	a0,0x2
    80007f34:	8d050513          	addi	a0,a0,-1840 # 80009800 <digits+0x18>
    80007f38:	fffff097          	auipc	ra,0xfffff
    80007f3c:	354080e7          	jalr	852(ra) # 8000728c <panic>

0000000080007f40 <kalloc>:
    80007f40:	fe010113          	addi	sp,sp,-32
    80007f44:	00813823          	sd	s0,16(sp)
    80007f48:	00913423          	sd	s1,8(sp)
    80007f4c:	00113c23          	sd	ra,24(sp)
    80007f50:	02010413          	addi	s0,sp,32
    80007f54:	00004797          	auipc	a5,0x4
    80007f58:	98c78793          	addi	a5,a5,-1652 # 8000b8e0 <kmem>
    80007f5c:	0007b483          	ld	s1,0(a5)
    80007f60:	02048063          	beqz	s1,80007f80 <kalloc+0x40>
    80007f64:	0004b703          	ld	a4,0(s1)
    80007f68:	00001637          	lui	a2,0x1
    80007f6c:	00500593          	li	a1,5
    80007f70:	00048513          	mv	a0,s1
    80007f74:	00e7b023          	sd	a4,0(a5)
    80007f78:	00000097          	auipc	ra,0x0
    80007f7c:	400080e7          	jalr	1024(ra) # 80008378 <__memset>
    80007f80:	01813083          	ld	ra,24(sp)
    80007f84:	01013403          	ld	s0,16(sp)
    80007f88:	00048513          	mv	a0,s1
    80007f8c:	00813483          	ld	s1,8(sp)
    80007f90:	02010113          	addi	sp,sp,32
    80007f94:	00008067          	ret

0000000080007f98 <initlock>:
    80007f98:	ff010113          	addi	sp,sp,-16
    80007f9c:	00813423          	sd	s0,8(sp)
    80007fa0:	01010413          	addi	s0,sp,16
    80007fa4:	00813403          	ld	s0,8(sp)
    80007fa8:	00b53423          	sd	a1,8(a0)
    80007fac:	00052023          	sw	zero,0(a0)
    80007fb0:	00053823          	sd	zero,16(a0)
    80007fb4:	01010113          	addi	sp,sp,16
    80007fb8:	00008067          	ret

0000000080007fbc <acquire>:
    80007fbc:	fe010113          	addi	sp,sp,-32
    80007fc0:	00813823          	sd	s0,16(sp)
    80007fc4:	00913423          	sd	s1,8(sp)
    80007fc8:	00113c23          	sd	ra,24(sp)
    80007fcc:	01213023          	sd	s2,0(sp)
    80007fd0:	02010413          	addi	s0,sp,32
    80007fd4:	00050493          	mv	s1,a0
    80007fd8:	10002973          	csrr	s2,sstatus
    80007fdc:	100027f3          	csrr	a5,sstatus
    80007fe0:	ffd7f793          	andi	a5,a5,-3
    80007fe4:	10079073          	csrw	sstatus,a5
    80007fe8:	fffff097          	auipc	ra,0xfffff
    80007fec:	8e4080e7          	jalr	-1820(ra) # 800068cc <mycpu>
    80007ff0:	07852783          	lw	a5,120(a0)
    80007ff4:	06078e63          	beqz	a5,80008070 <acquire+0xb4>
    80007ff8:	fffff097          	auipc	ra,0xfffff
    80007ffc:	8d4080e7          	jalr	-1836(ra) # 800068cc <mycpu>
    80008000:	07852783          	lw	a5,120(a0)
    80008004:	0004a703          	lw	a4,0(s1)
    80008008:	0017879b          	addiw	a5,a5,1
    8000800c:	06f52c23          	sw	a5,120(a0)
    80008010:	04071063          	bnez	a4,80008050 <acquire+0x94>
    80008014:	00100713          	li	a4,1
    80008018:	00070793          	mv	a5,a4
    8000801c:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80008020:	0007879b          	sext.w	a5,a5
    80008024:	fe079ae3          	bnez	a5,80008018 <acquire+0x5c>
    80008028:	0ff0000f          	fence
    8000802c:	fffff097          	auipc	ra,0xfffff
    80008030:	8a0080e7          	jalr	-1888(ra) # 800068cc <mycpu>
    80008034:	01813083          	ld	ra,24(sp)
    80008038:	01013403          	ld	s0,16(sp)
    8000803c:	00a4b823          	sd	a0,16(s1)
    80008040:	00013903          	ld	s2,0(sp)
    80008044:	00813483          	ld	s1,8(sp)
    80008048:	02010113          	addi	sp,sp,32
    8000804c:	00008067          	ret
    80008050:	0104b903          	ld	s2,16(s1)
    80008054:	fffff097          	auipc	ra,0xfffff
    80008058:	878080e7          	jalr	-1928(ra) # 800068cc <mycpu>
    8000805c:	faa91ce3          	bne	s2,a0,80008014 <acquire+0x58>
    80008060:	00001517          	auipc	a0,0x1
    80008064:	7a850513          	addi	a0,a0,1960 # 80009808 <digits+0x20>
    80008068:	fffff097          	auipc	ra,0xfffff
    8000806c:	224080e7          	jalr	548(ra) # 8000728c <panic>
    80008070:	00195913          	srli	s2,s2,0x1
    80008074:	fffff097          	auipc	ra,0xfffff
    80008078:	858080e7          	jalr	-1960(ra) # 800068cc <mycpu>
    8000807c:	00197913          	andi	s2,s2,1
    80008080:	07252e23          	sw	s2,124(a0)
    80008084:	f75ff06f          	j	80007ff8 <acquire+0x3c>

0000000080008088 <release>:
    80008088:	fe010113          	addi	sp,sp,-32
    8000808c:	00813823          	sd	s0,16(sp)
    80008090:	00113c23          	sd	ra,24(sp)
    80008094:	00913423          	sd	s1,8(sp)
    80008098:	01213023          	sd	s2,0(sp)
    8000809c:	02010413          	addi	s0,sp,32
    800080a0:	00052783          	lw	a5,0(a0)
    800080a4:	00079a63          	bnez	a5,800080b8 <release+0x30>
    800080a8:	00001517          	auipc	a0,0x1
    800080ac:	76850513          	addi	a0,a0,1896 # 80009810 <digits+0x28>
    800080b0:	fffff097          	auipc	ra,0xfffff
    800080b4:	1dc080e7          	jalr	476(ra) # 8000728c <panic>
    800080b8:	01053903          	ld	s2,16(a0)
    800080bc:	00050493          	mv	s1,a0
    800080c0:	fffff097          	auipc	ra,0xfffff
    800080c4:	80c080e7          	jalr	-2036(ra) # 800068cc <mycpu>
    800080c8:	fea910e3          	bne	s2,a0,800080a8 <release+0x20>
    800080cc:	0004b823          	sd	zero,16(s1)
    800080d0:	0ff0000f          	fence
    800080d4:	0f50000f          	fence	iorw,ow
    800080d8:	0804a02f          	amoswap.w	zero,zero,(s1)
    800080dc:	ffffe097          	auipc	ra,0xffffe
    800080e0:	7f0080e7          	jalr	2032(ra) # 800068cc <mycpu>
    800080e4:	100027f3          	csrr	a5,sstatus
    800080e8:	0027f793          	andi	a5,a5,2
    800080ec:	04079a63          	bnez	a5,80008140 <release+0xb8>
    800080f0:	07852783          	lw	a5,120(a0)
    800080f4:	02f05e63          	blez	a5,80008130 <release+0xa8>
    800080f8:	fff7871b          	addiw	a4,a5,-1
    800080fc:	06e52c23          	sw	a4,120(a0)
    80008100:	00071c63          	bnez	a4,80008118 <release+0x90>
    80008104:	07c52783          	lw	a5,124(a0)
    80008108:	00078863          	beqz	a5,80008118 <release+0x90>
    8000810c:	100027f3          	csrr	a5,sstatus
    80008110:	0027e793          	ori	a5,a5,2
    80008114:	10079073          	csrw	sstatus,a5
    80008118:	01813083          	ld	ra,24(sp)
    8000811c:	01013403          	ld	s0,16(sp)
    80008120:	00813483          	ld	s1,8(sp)
    80008124:	00013903          	ld	s2,0(sp)
    80008128:	02010113          	addi	sp,sp,32
    8000812c:	00008067          	ret
    80008130:	00001517          	auipc	a0,0x1
    80008134:	70050513          	addi	a0,a0,1792 # 80009830 <digits+0x48>
    80008138:	fffff097          	auipc	ra,0xfffff
    8000813c:	154080e7          	jalr	340(ra) # 8000728c <panic>
    80008140:	00001517          	auipc	a0,0x1
    80008144:	6d850513          	addi	a0,a0,1752 # 80009818 <digits+0x30>
    80008148:	fffff097          	auipc	ra,0xfffff
    8000814c:	144080e7          	jalr	324(ra) # 8000728c <panic>

0000000080008150 <holding>:
    80008150:	00052783          	lw	a5,0(a0)
    80008154:	00079663          	bnez	a5,80008160 <holding+0x10>
    80008158:	00000513          	li	a0,0
    8000815c:	00008067          	ret
    80008160:	fe010113          	addi	sp,sp,-32
    80008164:	00813823          	sd	s0,16(sp)
    80008168:	00913423          	sd	s1,8(sp)
    8000816c:	00113c23          	sd	ra,24(sp)
    80008170:	02010413          	addi	s0,sp,32
    80008174:	01053483          	ld	s1,16(a0)
    80008178:	ffffe097          	auipc	ra,0xffffe
    8000817c:	754080e7          	jalr	1876(ra) # 800068cc <mycpu>
    80008180:	01813083          	ld	ra,24(sp)
    80008184:	01013403          	ld	s0,16(sp)
    80008188:	40a48533          	sub	a0,s1,a0
    8000818c:	00153513          	seqz	a0,a0
    80008190:	00813483          	ld	s1,8(sp)
    80008194:	02010113          	addi	sp,sp,32
    80008198:	00008067          	ret

000000008000819c <push_off>:
    8000819c:	fe010113          	addi	sp,sp,-32
    800081a0:	00813823          	sd	s0,16(sp)
    800081a4:	00113c23          	sd	ra,24(sp)
    800081a8:	00913423          	sd	s1,8(sp)
    800081ac:	02010413          	addi	s0,sp,32
    800081b0:	100024f3          	csrr	s1,sstatus
    800081b4:	100027f3          	csrr	a5,sstatus
    800081b8:	ffd7f793          	andi	a5,a5,-3
    800081bc:	10079073          	csrw	sstatus,a5
    800081c0:	ffffe097          	auipc	ra,0xffffe
    800081c4:	70c080e7          	jalr	1804(ra) # 800068cc <mycpu>
    800081c8:	07852783          	lw	a5,120(a0)
    800081cc:	02078663          	beqz	a5,800081f8 <push_off+0x5c>
    800081d0:	ffffe097          	auipc	ra,0xffffe
    800081d4:	6fc080e7          	jalr	1788(ra) # 800068cc <mycpu>
    800081d8:	07852783          	lw	a5,120(a0)
    800081dc:	01813083          	ld	ra,24(sp)
    800081e0:	01013403          	ld	s0,16(sp)
    800081e4:	0017879b          	addiw	a5,a5,1
    800081e8:	06f52c23          	sw	a5,120(a0)
    800081ec:	00813483          	ld	s1,8(sp)
    800081f0:	02010113          	addi	sp,sp,32
    800081f4:	00008067          	ret
    800081f8:	0014d493          	srli	s1,s1,0x1
    800081fc:	ffffe097          	auipc	ra,0xffffe
    80008200:	6d0080e7          	jalr	1744(ra) # 800068cc <mycpu>
    80008204:	0014f493          	andi	s1,s1,1
    80008208:	06952e23          	sw	s1,124(a0)
    8000820c:	fc5ff06f          	j	800081d0 <push_off+0x34>

0000000080008210 <pop_off>:
    80008210:	ff010113          	addi	sp,sp,-16
    80008214:	00813023          	sd	s0,0(sp)
    80008218:	00113423          	sd	ra,8(sp)
    8000821c:	01010413          	addi	s0,sp,16
    80008220:	ffffe097          	auipc	ra,0xffffe
    80008224:	6ac080e7          	jalr	1708(ra) # 800068cc <mycpu>
    80008228:	100027f3          	csrr	a5,sstatus
    8000822c:	0027f793          	andi	a5,a5,2
    80008230:	04079663          	bnez	a5,8000827c <pop_off+0x6c>
    80008234:	07852783          	lw	a5,120(a0)
    80008238:	02f05a63          	blez	a5,8000826c <pop_off+0x5c>
    8000823c:	fff7871b          	addiw	a4,a5,-1
    80008240:	06e52c23          	sw	a4,120(a0)
    80008244:	00071c63          	bnez	a4,8000825c <pop_off+0x4c>
    80008248:	07c52783          	lw	a5,124(a0)
    8000824c:	00078863          	beqz	a5,8000825c <pop_off+0x4c>
    80008250:	100027f3          	csrr	a5,sstatus
    80008254:	0027e793          	ori	a5,a5,2
    80008258:	10079073          	csrw	sstatus,a5
    8000825c:	00813083          	ld	ra,8(sp)
    80008260:	00013403          	ld	s0,0(sp)
    80008264:	01010113          	addi	sp,sp,16
    80008268:	00008067          	ret
    8000826c:	00001517          	auipc	a0,0x1
    80008270:	5c450513          	addi	a0,a0,1476 # 80009830 <digits+0x48>
    80008274:	fffff097          	auipc	ra,0xfffff
    80008278:	018080e7          	jalr	24(ra) # 8000728c <panic>
    8000827c:	00001517          	auipc	a0,0x1
    80008280:	59c50513          	addi	a0,a0,1436 # 80009818 <digits+0x30>
    80008284:	fffff097          	auipc	ra,0xfffff
    80008288:	008080e7          	jalr	8(ra) # 8000728c <panic>

000000008000828c <push_on>:
    8000828c:	fe010113          	addi	sp,sp,-32
    80008290:	00813823          	sd	s0,16(sp)
    80008294:	00113c23          	sd	ra,24(sp)
    80008298:	00913423          	sd	s1,8(sp)
    8000829c:	02010413          	addi	s0,sp,32
    800082a0:	100024f3          	csrr	s1,sstatus
    800082a4:	100027f3          	csrr	a5,sstatus
    800082a8:	0027e793          	ori	a5,a5,2
    800082ac:	10079073          	csrw	sstatus,a5
    800082b0:	ffffe097          	auipc	ra,0xffffe
    800082b4:	61c080e7          	jalr	1564(ra) # 800068cc <mycpu>
    800082b8:	07852783          	lw	a5,120(a0)
    800082bc:	02078663          	beqz	a5,800082e8 <push_on+0x5c>
    800082c0:	ffffe097          	auipc	ra,0xffffe
    800082c4:	60c080e7          	jalr	1548(ra) # 800068cc <mycpu>
    800082c8:	07852783          	lw	a5,120(a0)
    800082cc:	01813083          	ld	ra,24(sp)
    800082d0:	01013403          	ld	s0,16(sp)
    800082d4:	0017879b          	addiw	a5,a5,1
    800082d8:	06f52c23          	sw	a5,120(a0)
    800082dc:	00813483          	ld	s1,8(sp)
    800082e0:	02010113          	addi	sp,sp,32
    800082e4:	00008067          	ret
    800082e8:	0014d493          	srli	s1,s1,0x1
    800082ec:	ffffe097          	auipc	ra,0xffffe
    800082f0:	5e0080e7          	jalr	1504(ra) # 800068cc <mycpu>
    800082f4:	0014f493          	andi	s1,s1,1
    800082f8:	06952e23          	sw	s1,124(a0)
    800082fc:	fc5ff06f          	j	800082c0 <push_on+0x34>

0000000080008300 <pop_on>:
    80008300:	ff010113          	addi	sp,sp,-16
    80008304:	00813023          	sd	s0,0(sp)
    80008308:	00113423          	sd	ra,8(sp)
    8000830c:	01010413          	addi	s0,sp,16
    80008310:	ffffe097          	auipc	ra,0xffffe
    80008314:	5bc080e7          	jalr	1468(ra) # 800068cc <mycpu>
    80008318:	100027f3          	csrr	a5,sstatus
    8000831c:	0027f793          	andi	a5,a5,2
    80008320:	04078463          	beqz	a5,80008368 <pop_on+0x68>
    80008324:	07852783          	lw	a5,120(a0)
    80008328:	02f05863          	blez	a5,80008358 <pop_on+0x58>
    8000832c:	fff7879b          	addiw	a5,a5,-1
    80008330:	06f52c23          	sw	a5,120(a0)
    80008334:	07853783          	ld	a5,120(a0)
    80008338:	00079863          	bnez	a5,80008348 <pop_on+0x48>
    8000833c:	100027f3          	csrr	a5,sstatus
    80008340:	ffd7f793          	andi	a5,a5,-3
    80008344:	10079073          	csrw	sstatus,a5
    80008348:	00813083          	ld	ra,8(sp)
    8000834c:	00013403          	ld	s0,0(sp)
    80008350:	01010113          	addi	sp,sp,16
    80008354:	00008067          	ret
    80008358:	00001517          	auipc	a0,0x1
    8000835c:	50050513          	addi	a0,a0,1280 # 80009858 <digits+0x70>
    80008360:	fffff097          	auipc	ra,0xfffff
    80008364:	f2c080e7          	jalr	-212(ra) # 8000728c <panic>
    80008368:	00001517          	auipc	a0,0x1
    8000836c:	4d050513          	addi	a0,a0,1232 # 80009838 <digits+0x50>
    80008370:	fffff097          	auipc	ra,0xfffff
    80008374:	f1c080e7          	jalr	-228(ra) # 8000728c <panic>

0000000080008378 <__memset>:
    80008378:	ff010113          	addi	sp,sp,-16
    8000837c:	00813423          	sd	s0,8(sp)
    80008380:	01010413          	addi	s0,sp,16
    80008384:	1a060e63          	beqz	a2,80008540 <__memset+0x1c8>
    80008388:	40a007b3          	neg	a5,a0
    8000838c:	0077f793          	andi	a5,a5,7
    80008390:	00778693          	addi	a3,a5,7
    80008394:	00b00813          	li	a6,11
    80008398:	0ff5f593          	andi	a1,a1,255
    8000839c:	fff6071b          	addiw	a4,a2,-1
    800083a0:	1b06e663          	bltu	a3,a6,8000854c <__memset+0x1d4>
    800083a4:	1cd76463          	bltu	a4,a3,8000856c <__memset+0x1f4>
    800083a8:	1a078e63          	beqz	a5,80008564 <__memset+0x1ec>
    800083ac:	00b50023          	sb	a1,0(a0)
    800083b0:	00100713          	li	a4,1
    800083b4:	1ae78463          	beq	a5,a4,8000855c <__memset+0x1e4>
    800083b8:	00b500a3          	sb	a1,1(a0)
    800083bc:	00200713          	li	a4,2
    800083c0:	1ae78a63          	beq	a5,a4,80008574 <__memset+0x1fc>
    800083c4:	00b50123          	sb	a1,2(a0)
    800083c8:	00300713          	li	a4,3
    800083cc:	18e78463          	beq	a5,a4,80008554 <__memset+0x1dc>
    800083d0:	00b501a3          	sb	a1,3(a0)
    800083d4:	00400713          	li	a4,4
    800083d8:	1ae78263          	beq	a5,a4,8000857c <__memset+0x204>
    800083dc:	00b50223          	sb	a1,4(a0)
    800083e0:	00500713          	li	a4,5
    800083e4:	1ae78063          	beq	a5,a4,80008584 <__memset+0x20c>
    800083e8:	00b502a3          	sb	a1,5(a0)
    800083ec:	00700713          	li	a4,7
    800083f0:	18e79e63          	bne	a5,a4,8000858c <__memset+0x214>
    800083f4:	00b50323          	sb	a1,6(a0)
    800083f8:	00700e93          	li	t4,7
    800083fc:	00859713          	slli	a4,a1,0x8
    80008400:	00e5e733          	or	a4,a1,a4
    80008404:	01059e13          	slli	t3,a1,0x10
    80008408:	01c76e33          	or	t3,a4,t3
    8000840c:	01859313          	slli	t1,a1,0x18
    80008410:	006e6333          	or	t1,t3,t1
    80008414:	02059893          	slli	a7,a1,0x20
    80008418:	40f60e3b          	subw	t3,a2,a5
    8000841c:	011368b3          	or	a7,t1,a7
    80008420:	02859813          	slli	a6,a1,0x28
    80008424:	0108e833          	or	a6,a7,a6
    80008428:	03059693          	slli	a3,a1,0x30
    8000842c:	003e589b          	srliw	a7,t3,0x3
    80008430:	00d866b3          	or	a3,a6,a3
    80008434:	03859713          	slli	a4,a1,0x38
    80008438:	00389813          	slli	a6,a7,0x3
    8000843c:	00f507b3          	add	a5,a0,a5
    80008440:	00e6e733          	or	a4,a3,a4
    80008444:	000e089b          	sext.w	a7,t3
    80008448:	00f806b3          	add	a3,a6,a5
    8000844c:	00e7b023          	sd	a4,0(a5)
    80008450:	00878793          	addi	a5,a5,8
    80008454:	fed79ce3          	bne	a5,a3,8000844c <__memset+0xd4>
    80008458:	ff8e7793          	andi	a5,t3,-8
    8000845c:	0007871b          	sext.w	a4,a5
    80008460:	01d787bb          	addw	a5,a5,t4
    80008464:	0ce88e63          	beq	a7,a4,80008540 <__memset+0x1c8>
    80008468:	00f50733          	add	a4,a0,a5
    8000846c:	00b70023          	sb	a1,0(a4)
    80008470:	0017871b          	addiw	a4,a5,1
    80008474:	0cc77663          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    80008478:	00e50733          	add	a4,a0,a4
    8000847c:	00b70023          	sb	a1,0(a4)
    80008480:	0027871b          	addiw	a4,a5,2
    80008484:	0ac77e63          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    80008488:	00e50733          	add	a4,a0,a4
    8000848c:	00b70023          	sb	a1,0(a4)
    80008490:	0037871b          	addiw	a4,a5,3
    80008494:	0ac77663          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    80008498:	00e50733          	add	a4,a0,a4
    8000849c:	00b70023          	sb	a1,0(a4)
    800084a0:	0047871b          	addiw	a4,a5,4
    800084a4:	08c77e63          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    800084a8:	00e50733          	add	a4,a0,a4
    800084ac:	00b70023          	sb	a1,0(a4)
    800084b0:	0057871b          	addiw	a4,a5,5
    800084b4:	08c77663          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    800084b8:	00e50733          	add	a4,a0,a4
    800084bc:	00b70023          	sb	a1,0(a4)
    800084c0:	0067871b          	addiw	a4,a5,6
    800084c4:	06c77e63          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    800084c8:	00e50733          	add	a4,a0,a4
    800084cc:	00b70023          	sb	a1,0(a4)
    800084d0:	0077871b          	addiw	a4,a5,7
    800084d4:	06c77663          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    800084d8:	00e50733          	add	a4,a0,a4
    800084dc:	00b70023          	sb	a1,0(a4)
    800084e0:	0087871b          	addiw	a4,a5,8
    800084e4:	04c77e63          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    800084e8:	00e50733          	add	a4,a0,a4
    800084ec:	00b70023          	sb	a1,0(a4)
    800084f0:	0097871b          	addiw	a4,a5,9
    800084f4:	04c77663          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    800084f8:	00e50733          	add	a4,a0,a4
    800084fc:	00b70023          	sb	a1,0(a4)
    80008500:	00a7871b          	addiw	a4,a5,10
    80008504:	02c77e63          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    80008508:	00e50733          	add	a4,a0,a4
    8000850c:	00b70023          	sb	a1,0(a4)
    80008510:	00b7871b          	addiw	a4,a5,11
    80008514:	02c77663          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    80008518:	00e50733          	add	a4,a0,a4
    8000851c:	00b70023          	sb	a1,0(a4)
    80008520:	00c7871b          	addiw	a4,a5,12
    80008524:	00c77e63          	bgeu	a4,a2,80008540 <__memset+0x1c8>
    80008528:	00e50733          	add	a4,a0,a4
    8000852c:	00b70023          	sb	a1,0(a4)
    80008530:	00d7879b          	addiw	a5,a5,13
    80008534:	00c7f663          	bgeu	a5,a2,80008540 <__memset+0x1c8>
    80008538:	00f507b3          	add	a5,a0,a5
    8000853c:	00b78023          	sb	a1,0(a5)
    80008540:	00813403          	ld	s0,8(sp)
    80008544:	01010113          	addi	sp,sp,16
    80008548:	00008067          	ret
    8000854c:	00b00693          	li	a3,11
    80008550:	e55ff06f          	j	800083a4 <__memset+0x2c>
    80008554:	00300e93          	li	t4,3
    80008558:	ea5ff06f          	j	800083fc <__memset+0x84>
    8000855c:	00100e93          	li	t4,1
    80008560:	e9dff06f          	j	800083fc <__memset+0x84>
    80008564:	00000e93          	li	t4,0
    80008568:	e95ff06f          	j	800083fc <__memset+0x84>
    8000856c:	00000793          	li	a5,0
    80008570:	ef9ff06f          	j	80008468 <__memset+0xf0>
    80008574:	00200e93          	li	t4,2
    80008578:	e85ff06f          	j	800083fc <__memset+0x84>
    8000857c:	00400e93          	li	t4,4
    80008580:	e7dff06f          	j	800083fc <__memset+0x84>
    80008584:	00500e93          	li	t4,5
    80008588:	e75ff06f          	j	800083fc <__memset+0x84>
    8000858c:	00600e93          	li	t4,6
    80008590:	e6dff06f          	j	800083fc <__memset+0x84>

0000000080008594 <__memmove>:
    80008594:	ff010113          	addi	sp,sp,-16
    80008598:	00813423          	sd	s0,8(sp)
    8000859c:	01010413          	addi	s0,sp,16
    800085a0:	0e060863          	beqz	a2,80008690 <__memmove+0xfc>
    800085a4:	fff6069b          	addiw	a3,a2,-1
    800085a8:	0006881b          	sext.w	a6,a3
    800085ac:	0ea5e863          	bltu	a1,a0,8000869c <__memmove+0x108>
    800085b0:	00758713          	addi	a4,a1,7
    800085b4:	00a5e7b3          	or	a5,a1,a0
    800085b8:	40a70733          	sub	a4,a4,a0
    800085bc:	0077f793          	andi	a5,a5,7
    800085c0:	00f73713          	sltiu	a4,a4,15
    800085c4:	00174713          	xori	a4,a4,1
    800085c8:	0017b793          	seqz	a5,a5
    800085cc:	00e7f7b3          	and	a5,a5,a4
    800085d0:	10078863          	beqz	a5,800086e0 <__memmove+0x14c>
    800085d4:	00900793          	li	a5,9
    800085d8:	1107f463          	bgeu	a5,a6,800086e0 <__memmove+0x14c>
    800085dc:	0036581b          	srliw	a6,a2,0x3
    800085e0:	fff8081b          	addiw	a6,a6,-1
    800085e4:	02081813          	slli	a6,a6,0x20
    800085e8:	01d85893          	srli	a7,a6,0x1d
    800085ec:	00858813          	addi	a6,a1,8
    800085f0:	00058793          	mv	a5,a1
    800085f4:	00050713          	mv	a4,a0
    800085f8:	01088833          	add	a6,a7,a6
    800085fc:	0007b883          	ld	a7,0(a5)
    80008600:	00878793          	addi	a5,a5,8
    80008604:	00870713          	addi	a4,a4,8
    80008608:	ff173c23          	sd	a7,-8(a4)
    8000860c:	ff0798e3          	bne	a5,a6,800085fc <__memmove+0x68>
    80008610:	ff867713          	andi	a4,a2,-8
    80008614:	02071793          	slli	a5,a4,0x20
    80008618:	0207d793          	srli	a5,a5,0x20
    8000861c:	00f585b3          	add	a1,a1,a5
    80008620:	40e686bb          	subw	a3,a3,a4
    80008624:	00f507b3          	add	a5,a0,a5
    80008628:	06e60463          	beq	a2,a4,80008690 <__memmove+0xfc>
    8000862c:	0005c703          	lbu	a4,0(a1)
    80008630:	00e78023          	sb	a4,0(a5)
    80008634:	04068e63          	beqz	a3,80008690 <__memmove+0xfc>
    80008638:	0015c603          	lbu	a2,1(a1)
    8000863c:	00100713          	li	a4,1
    80008640:	00c780a3          	sb	a2,1(a5)
    80008644:	04e68663          	beq	a3,a4,80008690 <__memmove+0xfc>
    80008648:	0025c603          	lbu	a2,2(a1)
    8000864c:	00200713          	li	a4,2
    80008650:	00c78123          	sb	a2,2(a5)
    80008654:	02e68e63          	beq	a3,a4,80008690 <__memmove+0xfc>
    80008658:	0035c603          	lbu	a2,3(a1)
    8000865c:	00300713          	li	a4,3
    80008660:	00c781a3          	sb	a2,3(a5)
    80008664:	02e68663          	beq	a3,a4,80008690 <__memmove+0xfc>
    80008668:	0045c603          	lbu	a2,4(a1)
    8000866c:	00400713          	li	a4,4
    80008670:	00c78223          	sb	a2,4(a5)
    80008674:	00e68e63          	beq	a3,a4,80008690 <__memmove+0xfc>
    80008678:	0055c603          	lbu	a2,5(a1)
    8000867c:	00500713          	li	a4,5
    80008680:	00c782a3          	sb	a2,5(a5)
    80008684:	00e68663          	beq	a3,a4,80008690 <__memmove+0xfc>
    80008688:	0065c703          	lbu	a4,6(a1)
    8000868c:	00e78323          	sb	a4,6(a5)
    80008690:	00813403          	ld	s0,8(sp)
    80008694:	01010113          	addi	sp,sp,16
    80008698:	00008067          	ret
    8000869c:	02061713          	slli	a4,a2,0x20
    800086a0:	02075713          	srli	a4,a4,0x20
    800086a4:	00e587b3          	add	a5,a1,a4
    800086a8:	f0f574e3          	bgeu	a0,a5,800085b0 <__memmove+0x1c>
    800086ac:	02069613          	slli	a2,a3,0x20
    800086b0:	02065613          	srli	a2,a2,0x20
    800086b4:	fff64613          	not	a2,a2
    800086b8:	00e50733          	add	a4,a0,a4
    800086bc:	00c78633          	add	a2,a5,a2
    800086c0:	fff7c683          	lbu	a3,-1(a5)
    800086c4:	fff78793          	addi	a5,a5,-1
    800086c8:	fff70713          	addi	a4,a4,-1
    800086cc:	00d70023          	sb	a3,0(a4)
    800086d0:	fec798e3          	bne	a5,a2,800086c0 <__memmove+0x12c>
    800086d4:	00813403          	ld	s0,8(sp)
    800086d8:	01010113          	addi	sp,sp,16
    800086dc:	00008067          	ret
    800086e0:	02069713          	slli	a4,a3,0x20
    800086e4:	02075713          	srli	a4,a4,0x20
    800086e8:	00170713          	addi	a4,a4,1
    800086ec:	00e50733          	add	a4,a0,a4
    800086f0:	00050793          	mv	a5,a0
    800086f4:	0005c683          	lbu	a3,0(a1)
    800086f8:	00178793          	addi	a5,a5,1
    800086fc:	00158593          	addi	a1,a1,1
    80008700:	fed78fa3          	sb	a3,-1(a5)
    80008704:	fee798e3          	bne	a5,a4,800086f4 <__memmove+0x160>
    80008708:	f89ff06f          	j	80008690 <__memmove+0xfc>

000000008000870c <__putc>:
    8000870c:	fe010113          	addi	sp,sp,-32
    80008710:	00813823          	sd	s0,16(sp)
    80008714:	00113c23          	sd	ra,24(sp)
    80008718:	02010413          	addi	s0,sp,32
    8000871c:	00050793          	mv	a5,a0
    80008720:	fef40593          	addi	a1,s0,-17
    80008724:	00100613          	li	a2,1
    80008728:	00000513          	li	a0,0
    8000872c:	fef407a3          	sb	a5,-17(s0)
    80008730:	fffff097          	auipc	ra,0xfffff
    80008734:	b3c080e7          	jalr	-1220(ra) # 8000726c <console_write>
    80008738:	01813083          	ld	ra,24(sp)
    8000873c:	01013403          	ld	s0,16(sp)
    80008740:	02010113          	addi	sp,sp,32
    80008744:	00008067          	ret

0000000080008748 <__getc>:
    80008748:	fe010113          	addi	sp,sp,-32
    8000874c:	00813823          	sd	s0,16(sp)
    80008750:	00113c23          	sd	ra,24(sp)
    80008754:	02010413          	addi	s0,sp,32
    80008758:	fe840593          	addi	a1,s0,-24
    8000875c:	00100613          	li	a2,1
    80008760:	00000513          	li	a0,0
    80008764:	fffff097          	auipc	ra,0xfffff
    80008768:	ae8080e7          	jalr	-1304(ra) # 8000724c <console_read>
    8000876c:	fe844503          	lbu	a0,-24(s0)
    80008770:	01813083          	ld	ra,24(sp)
    80008774:	01013403          	ld	s0,16(sp)
    80008778:	02010113          	addi	sp,sp,32
    8000877c:	00008067          	ret

0000000080008780 <console_handler>:
    80008780:	fe010113          	addi	sp,sp,-32
    80008784:	00813823          	sd	s0,16(sp)
    80008788:	00113c23          	sd	ra,24(sp)
    8000878c:	00913423          	sd	s1,8(sp)
    80008790:	02010413          	addi	s0,sp,32
    80008794:	14202773          	csrr	a4,scause
    80008798:	100027f3          	csrr	a5,sstatus
    8000879c:	0027f793          	andi	a5,a5,2
    800087a0:	06079e63          	bnez	a5,8000881c <console_handler+0x9c>
    800087a4:	00074c63          	bltz	a4,800087bc <console_handler+0x3c>
    800087a8:	01813083          	ld	ra,24(sp)
    800087ac:	01013403          	ld	s0,16(sp)
    800087b0:	00813483          	ld	s1,8(sp)
    800087b4:	02010113          	addi	sp,sp,32
    800087b8:	00008067          	ret
    800087bc:	0ff77713          	andi	a4,a4,255
    800087c0:	00900793          	li	a5,9
    800087c4:	fef712e3          	bne	a4,a5,800087a8 <console_handler+0x28>
    800087c8:	ffffe097          	auipc	ra,0xffffe
    800087cc:	6dc080e7          	jalr	1756(ra) # 80006ea4 <plic_claim>
    800087d0:	00a00793          	li	a5,10
    800087d4:	00050493          	mv	s1,a0
    800087d8:	02f50c63          	beq	a0,a5,80008810 <console_handler+0x90>
    800087dc:	fc0506e3          	beqz	a0,800087a8 <console_handler+0x28>
    800087e0:	00050593          	mv	a1,a0
    800087e4:	00001517          	auipc	a0,0x1
    800087e8:	f7c50513          	addi	a0,a0,-132 # 80009760 <_ZZ13kprintIntegermE6digits+0x520>
    800087ec:	fffff097          	auipc	ra,0xfffff
    800087f0:	afc080e7          	jalr	-1284(ra) # 800072e8 <__printf>
    800087f4:	01013403          	ld	s0,16(sp)
    800087f8:	01813083          	ld	ra,24(sp)
    800087fc:	00048513          	mv	a0,s1
    80008800:	00813483          	ld	s1,8(sp)
    80008804:	02010113          	addi	sp,sp,32
    80008808:	ffffe317          	auipc	t1,0xffffe
    8000880c:	6d430067          	jr	1748(t1) # 80006edc <plic_complete>
    80008810:	fffff097          	auipc	ra,0xfffff
    80008814:	3e0080e7          	jalr	992(ra) # 80007bf0 <uartintr>
    80008818:	fddff06f          	j	800087f4 <console_handler+0x74>
    8000881c:	00001517          	auipc	a0,0x1
    80008820:	04450513          	addi	a0,a0,68 # 80009860 <digits+0x78>
    80008824:	fffff097          	auipc	ra,0xfffff
    80008828:	a68080e7          	jalr	-1432(ra) # 8000728c <panic>
	...
