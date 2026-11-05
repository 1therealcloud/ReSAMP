.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWanderC2Eihbf:near
extern __vt__CTask_86F690:byte
extern unk_86fcb0:byte
public CTask_86F690__constructor
.text segment byte public use32 'CODE'
CTask_86F690__constructor:
mov eax, dword ptr ds:[unk_86fcb0]
mov edx, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
mov ecx, dword ptr [esp + 010h]
push 0
push ecx
push edx
mov ecx, esi
call near ptr _ZN18CTaskComplexWanderC2Eihbf
mov dword ptr [esi], offset __vt__CTask_86F690
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
