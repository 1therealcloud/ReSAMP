.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_4b23d0:near
extern unk_85b800:byte
public CEventPlayerCommand__ctor
public loc_4b2429
.text segment byte public use32 'CODE'
CEventPlayerCommand__ctor:
push -1
push offset _eh_handler_4b23d0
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
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
cmp ecx, edx
mov dword ptr [esi + 014h], eax
lea eax, [esi + 018h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esi], offset unk_85b800
mov dword ptr [eax], ecx
je short loc_4b2429
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4b2429:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h
.text ends
end
