.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexUseEffect__ctor:near
extern __vt__CTaskComplexUseEffectRunning:byte
public CTask_86E594__constructor
.text segment byte public use32 'CODE'
CTask_86E594__constructor:
mov eax, dword ptr [esp + 8]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
push eax
push ecx
mov ecx, esi
call near ptr CTaskComplexUseEffect__ctor
mov dword ptr [esi], offset __vt__CTaskComplexUseEffectRunning
mov dword ptr [esi + 01Ch], 6
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
