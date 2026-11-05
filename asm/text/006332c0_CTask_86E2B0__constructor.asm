.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTask_86E2B0:byte
public CTask_86E2B0__constructor
.text segment byte public use32 'CODE'
CTask_86E2B0__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov al, byte ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov byte ptr [esi + 0Ch], al
mov dword ptr [esi], offset __vt__CTask_86E2B0
mov dword ptr [esi + 010h], ecx
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
