.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CEventDeadPed:byte
extern _eh_handler_4adea0:near
public CEventDeadPed__ctor
public loc_4adf02
.text segment byte public use32 'CODE'
CEventDeadPed__ctor:
push -1
push offset _eh_handler_4adea0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
xor edx, edx
push edi
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esi + 4], edx
mov byte ptr [esi + 8], dl
mov byte ptr [esi + 0Ch], 1
mov word ptr [esi + 0Eh], 0C8h
mov word ptr [esi + 010h], 0FFFFh
mov ecx, dword ptr [esp + 020h]
cmp ecx, edx
mov bl, byte ptr [esp + 024h]
mov edi, dword ptr [esp + 028h]
lea eax, [esi + 014h]
mov dword ptr [esp + 018h], edx
mov dword ptr [esi], offset __vt__CEventDeadPed
mov dword ptr [eax], ecx
mov byte ptr [esi + 018h], bl
mov dword ptr [esi + 01Ch], edi
je short loc_4adf02
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4adf02:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
