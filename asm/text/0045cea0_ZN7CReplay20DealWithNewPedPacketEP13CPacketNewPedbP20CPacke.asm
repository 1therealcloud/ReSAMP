.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPedC2Eib:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN12CCivilianPedC2E8ePedTypej:near
extern _ZN4CPed16SetCharCreatedByEh:near
extern _ZN4CPednwEji:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CMatrix8SetUnityEv:near
extern _ZN7CReplay19m_PedPoolConversionE:byte
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
extern _eh_handler_45cea0:near
extern sub_45c7d0:near
extern unk_8e4cd0:byte
public _ZN7CReplay20DealWithNewPedPacketEP13CPacketNewPedbP20CPacketPlayerClothes
public loc_45ceea
public loc_45cf12
public loc_45cf68
public loc_45cf94
public loc_45cfdf
public loc_45cfe1
public loc_45cfeb
public loc_45d03a
public loc_45d045
.text segment byte public use32 'CODE'
_ZN7CReplay20DealWithNewPedPacketEP13CPacketNewPedbP20CPacketPlayerClothes:
push -1
push offset _eh_handler_45cea0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [ecx + 4]
push ebx
push esi
mov esi, dword ptr [esp + 01Ch]
movzx eax, byte ptr [esi + 1]
mov eax, dword ptr [eax*4 + _ZN7CReplay19m_PedPoolConversionE]
cmp byte ptr [edx + eax*1], 0
js short loc_45ceea
mov edx, dword ptr [ecx]
imul eax, eax, 07C4h
add eax, edx
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_45d045
loc_45ceea:
mov al, byte ptr [esi + 4]
test al, al
mov bl, byte ptr [esp + 020h]
jne short loc_45cf12
test bl, bl
je short loc_45cf12
movsx eax, word ptr [esi + 2]
db 068h,00h,00h,00h,00h ; push 0
push eax
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 0Ch
loc_45cf12:
movsx eax, word ptr [esi + 2]
lea ecx, [eax + eax*4]
cmp byte ptr [ecx*4 + unk_8e4cd0], 1
jne near ptr loc_45d03a
mov al, byte ptr [esi + 4]
test al, al
jne short loc_45cf94
movzx edx, byte ptr [esi + 1]
mov eax, dword ptr [edx*4 + _ZN7CReplay19m_PedPoolConversionE]
mov dword ptr [esp + 01Ch], eax
shl eax, 8
push eax
push 07A4h
call near ptr _ZN4CPednwEji
add esp, 8
mov dword ptr [esp + 8], eax
xor esi, esi
cmp eax, esi
mov dword ptr [esp + 014h], esi
je short loc_45cf68
push 1
push esi
mov ecx, eax
call near ptr _ZN10CPlayerPedC2Eib
mov esi, eax
loc_45cf68:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esi + 0480h]
mov edx, dword ptr [ecx + 4]
push eax
push edx
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
call near ptr sub_45c7d0
push 1
push esi
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
add esp, 010h
jmp near ptr loc_45cfeb
loc_45cf94:
test bl, bl
jne near ptr loc_45d045
movzx eax, byte ptr [esi + 1]
mov eax, dword ptr [eax*4 + _ZN7CReplay19m_PedPoolConversionE]
shl eax, 8
push eax
push 079Ch
mov dword ptr [esp + 024h], eax
call near ptr _ZN4CPednwEji
add esp, 8
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je short loc_45cfdf
movsx ecx, word ptr [esi + 2]
movzx edx, byte ptr [esi + 4]
push ecx
push edx
mov ecx, eax
call near ptr _ZN12CCivilianPedC2E8ePedTypej
jmp short loc_45cfe1
loc_45cfdf:
xor eax, eax
loc_45cfe1:
mov dword ptr [esp + 014h], 0FFFFFFFFh
mov esi, eax
loc_45cfeb:
mov al, byte ptr [esi + 036h]
mov ecx, dword ptr [esi + 0478h]
or ecx, 0200000h
and al, 7
or al, 8
mov dword ptr [esi + 0478h], ecx
mov ecx, dword ptr [esi + 014h]
mov byte ptr [esi + 036h], al
call near ptr _ZN7CMatrix8SetUnityEv
push 3
mov ecx, esi
call near ptr _ZN4CPed16SetCharCreatedByEh
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 8
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_45d03a:
push 0
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_45d045:
mov ecx, dword ptr [esp + 0Ch]
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
