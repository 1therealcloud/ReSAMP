.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _miKPoolballcue:byte
public _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
public loc_54290e
public loc_542989
public loc_5429a3
public loc_5429a4
public loc_5429db
.text segment byte public use32 'CODE'
_ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf:
fld dword ptr [esp + 4]
sub esp, 0Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
mov esi, ecx
fcomp dword ptr [esi + 0D8h]
fnstsw ax
test ah, 041h
jne near ptr loc_5429a4
mov ecx, dword ptr [esp + 01Ch]
push edi
mov edi, dword ptr [esp + 028h]
movzx ax, byte ptr [edi + 021h]
lea ebx, [esi + 0DCh]
mov dword ptr [esi + 0D8h], ecx
mov ecx, dword ptr [ebx]
test ecx, ecx
mov word ptr [esi + 0F8h], ax
je short loc_54290e
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_54290e:
push ebx
mov ecx, ebp
mov dword ptr [ebx], ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
fld dword ptr [esp + 02Ch]
mov eax, edi
mov ecx, dword ptr [eax]
lea edx, [esi + 0ECh]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
fmul dword ptr [edi + 010h]
lea ecx, [esi + 0E0h]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [edi + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 014h]
fmul dword ptr [edi + 018h]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
mov al, 041h
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], edx
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 4
jne short loc_542989
cmp byte ptr [edi + 023h], al
jne short loc_542989
or dword ptr [esi + 0140h], 080000h
jmp short loc_5429a3
loc_542989:
mov dl, byte ptr [ebp + 036h]
and dl, 7
cmp dl, 4
jne short loc_5429a3
cmp byte ptr [edi + 020h], al
jne short loc_5429a3
or dword ptr [ebp + 0140h], 080000h
loc_5429a3:
pop edi
loc_5429a4:
mov al, byte ptr [esi + 040h]
test al, al
jns short loc_5429db
movsx eax, word ptr [ebp + 022h]
movzx ecx, word ptr ds:[_miKPoolballcue]
cmp eax, ecx
jne short loc_5429db
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 4
jne short loc_5429db
cmp byte ptr [esi + 0148h], 0FFh
setne al
dec al
and al, 3
add al, 032h
mov byte ptr [esi + 0148h], al
loc_5429db:
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
