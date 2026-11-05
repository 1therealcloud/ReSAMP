.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
public _ZN31CTaskComplexCarSlowBeDraggedOut24PrepareVehicleForPedExitEP4CPed
public loc_6485d2
public loc_6485e1
.text segment byte public use32 'CODE'
_ZN31CTaskComplexCarSlowBeDraggedOut24PrepareVehicleForPedExitEP4CPed:
push esi
mov esi, ecx
cmp dword ptr [esi + 010h], 0Ah
jne short loc_6485e1
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je short loc_6485d2
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6485d2
mov esi, dword ptr [esi + 0Ch]
mov cl, byte ptr [esi + 036h]
and cl, 7
or cl, 048h
mov byte ptr [esi + 036h], cl
pop esi
ret 4
loc_6485d2:
mov esi, dword ptr [esi + 0Ch]
mov dl, byte ptr [esi + 036h]
and dl, 7
or dl, 020h
mov byte ptr [esi + 036h], dl
loc_6485e1:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
