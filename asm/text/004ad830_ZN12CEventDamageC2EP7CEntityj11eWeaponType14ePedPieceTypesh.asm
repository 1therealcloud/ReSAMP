.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV12CEventDamage:byte
extern _eh_handler_4ad830:near
public _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
public loc_4ad8ea
.text segment byte public use32 'CODE'
_ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:
push -1
push offset _eh_handler_4ad830
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
xor eax, eax
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi + 4], eax
mov byte ptr [esi + 8], al
mov byte ptr [esi + 0Ch], 1
mov word ptr [esi + 0Eh], 0C8h
mov word ptr [esi + 010h], 0FFFFh
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 014h], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 018h], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [esi + 01Ch], ecx
mov cl, byte ptr [esp + 02Ch]
mov dword ptr [esi + 020h], edx
mov dl, byte ptr [esp + 034h]
mov byte ptr [esi + 024h], cl
mov cl, byte ptr [esi + 025h]
lea edi, [esi + 014h]
and dl, 1
and cl, 0E0h
shl dl, 3
or dl, cl
mov cl, byte ptr [esp + 030h]
and cl, 1
mov dword ptr [esi], offset _ZTV12CEventDamage
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], 0BFh
mov dword ptr [esi + 030h], 041000000h
mov dword ptr [esi + 034h], 03F800000h
or dl, cl
mov byte ptr [esi + 025h], dl
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 03Ch], eax
mov byte ptr [esi + 040h], al
mov byte ptr [esi + 041h], al
mov byte ptr [esi + 042h], al
mov byte ptr [esi + 043h], al
mov ecx, dword ptr [edi]
cmp ecx, eax
mov dword ptr [esp + 014h], eax
je short loc_4ad8ea
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4ad8ea:
mov al, byte ptr [esi + 025h]
mov ecx, dword ptr [esp + 0Ch]
or al, 8
mov byte ptr [esi + 025h], al
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
