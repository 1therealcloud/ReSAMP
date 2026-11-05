.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CEventAttractor:byte
extern _eh_handler_4af350:near
public CEventAttractor__ctor
public loc_4af3b1
.text segment byte public use32 'CODE'
CEventAttractor__ctor:
push -1
push offset _eh_handler_4af350
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
xor edx, edx
mov dword ptr [esp + 8], esi
mov dword ptr [esi + 4], edx
mov byte ptr [esi + 8], dl
mov byte ptr [esi + 0Ch], 1
mov word ptr [esi + 0Eh], 0C8h
mov word ptr [esi + 010h], 0FFFFh
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
cmp ecx, edx
mov bl, byte ptr [esp + 024h]
mov dword ptr [esi + 014h], eax
lea eax, [esi + 018h]
mov dword ptr [esp + 014h], edx
mov dword ptr [esi], offset __vt__CEventAttractor
mov dword ptr [eax], ecx
mov byte ptr [esi + 01Ch], bl
je short loc_4af3b1
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4af3b1:
mov ecx, dword ptr [esp + 0Ch]
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
