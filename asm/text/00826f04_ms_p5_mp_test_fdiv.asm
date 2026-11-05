.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetModuleHandleA@4:byte
extern __imp__GetProcAddress@8:byte
extern __ms_p5_test_fdiv:near
extern aIsprocessorfea:byte
extern aKernel32:byte
public __ms_p5_mp_test_fdiv
public loc_826f28
.text segment byte public use32 'CODE'
__ms_p5_mp_test_fdiv:
push offset aKernel32
call dword ptr ds:[__imp__GetModuleHandleA@4]
test eax, eax
je short loc_826f28
push offset aIsprocessorfea
push eax
call dword ptr ds:[__imp__GetProcAddress@8]
test eax, eax
je short loc_826f28
push 0
call eax
ret
loc_826f28:
jmp near ptr __ms_p5_test_fdiv
.text ends
end
