.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV20CTaskComplexLeaveCar:byte
extern _eh_handler_63b8c0:near
public _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
public loc_63b944
.text segment byte public use32 'CODE'
_ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:
push -1
push offset _eh_handler_63b8c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [esi + 010h], ecx
mov ecx, dword ptr [esp + 024h]
xor eax, eax
cmp edi, eax
mov dword ptr [esi + 014h], ecx
mov cl, byte ptr [esp + 028h]
mov byte ptr [esi + 018h], cl
mov cl, byte ptr [esp + 02Ch]
lea edx, [esi + 0Ch]
mov dword ptr [esp + 014h], eax
mov dword ptr [esi], offset _ZTV20CTaskComplexLeaveCar
mov dword ptr [edx], edi
mov byte ptr [esi + 019h], cl
mov byte ptr [esi + 01Ah], al
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 020h], al
mov byte ptr [esi + 021h], al
mov dword ptr [esi + 024h], 0Fh
mov dword ptr [esi + 028h], 040800000h
mov dword ptr [esi + 02Ch], 03F800000h
mov byte ptr [esi + 030h], al
je short loc_63b944
push edx
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63b944:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
