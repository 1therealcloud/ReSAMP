.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CEventAcquaintancePedC2EP4CPed:near
extern _ZTV25CEventAcquaintancePedHate:byte
public ??0CEventAcquaintancePedHate@@QAE@PAVCPed@@@Z
.text segment byte public use32 'CODE'
??0CEventAcquaintancePedHate@@QAE@PAVCPed@@@Z:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov dword ptr [esi], offset _ZTV25CEventAcquaintancePedHate
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
