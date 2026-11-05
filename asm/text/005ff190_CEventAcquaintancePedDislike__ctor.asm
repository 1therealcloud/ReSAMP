.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CEventAcquaintancePedC2EP4CPed:near
extern __vt__CEventAcquaintancePedDislike:byte
public CEventAcquaintancePedDislike__ctor
.text segment byte public use32 'CODE'
CEventAcquaintancePedDislike__ctor:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov dword ptr [esi], offset __vt__CEventAcquaintancePedDislike
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
