.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV25CEventGotKnockedOverByCar:byte
extern _eh_handler_4b1b60:near
public _ZN25CEventGotKnockedOverByCarC2EP8CVehicle
public loc_4b1bb2
.text segment byte public use32 'CODE'
_ZN25CEventGotKnockedOverByCarC2EP8CVehicle:
push -1
push offset _eh_handler_4b1b60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
xor edx, edx
mov dword ptr [esp + 4], esi
mov dword ptr [esi + 4], edx
mov byte ptr [esi + 8], dl
mov byte ptr [esi + 0Ch], 1
mov word ptr [esi + 0Eh], 0C8h
mov word ptr [esi + 010h], 0FFFFh
mov ecx, dword ptr [esp + 018h]
cmp ecx, edx
lea eax, [esi + 014h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esi], offset _ZTV25CEventGotKnockedOverByCar
mov dword ptr [eax], ecx
je short loc_4b1bb2
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4b1bb2:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
