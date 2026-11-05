.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTask_86DA1C:byte
public CTask_86DA1C__constructor
.text segment byte public use32 'CODE'
CTask_86DA1C__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset __vt__CTask_86DA1C
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], edx
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
