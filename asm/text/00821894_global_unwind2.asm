.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RtlUnwind:near
public __global_unwind2
public loc_8218ac
.text segment byte public use32 'CODE'
__global_unwind2:
push ebp
mov ebp, esp
push ebx
push esi
push edi
push ebp
push 0
push 0
push offset loc_8218ac
push dword ptr [ebp + 8]
call near ptr RtlUnwind
loc_8218ac:
pop ebp
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
.text ends
end
