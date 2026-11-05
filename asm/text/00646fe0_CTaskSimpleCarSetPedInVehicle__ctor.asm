.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleCarSetPedInVehicle:byte
extern _eh_handler_646fe0:near
public CTaskSimpleCarSetPedInVehicle__ctor
public loc_64703f
.text segment byte public use32 'CODE'
CTaskSimpleCarSetPedInVehicle__ctor:
push -1
push offset _eh_handler_646fe0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edi, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
xor eax, eax
cmp ecx, eax
mov dword ptr [esi + 014h], edi
mov edi, dword ptr [esp + 024h]
lea edx, [esi + 010h]
mov dword ptr [esp + 014h], eax
mov dword ptr [esi], offset __vt__CTaskSimpleCarSetPedInVehicle
mov byte ptr [esi + 8], al
mov dword ptr [esi + 0Ch], eax
mov dword ptr [edx], ecx
mov dword ptr [esi + 018h], edi
mov byte ptr [esi + 01Ch], al
mov byte ptr [esi + 01Dh], al
mov byte ptr [esi + 01Eh], al
je short loc_64703f
push edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_64703f:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
