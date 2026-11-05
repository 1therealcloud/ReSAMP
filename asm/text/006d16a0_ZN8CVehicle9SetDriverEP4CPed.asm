.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CPlayerPed23DoesPlayerWantNewWeaponE11eWeaponTypeb:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN11CPlayerInfo9AddHealthEi:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_65da70:near
extern unk_85904c:byte
extern unk_b7ce50:byte
extern unk_b7cee8:byte
public _ZN8CVehicle9SetDriverEP4CPed
public loc_6d16be
public loc_6d171f
public loc_6d1741
public loc_6d1761
public loc_6d176f
public loc_6d1793
public loc_6d179b
public loc_6d17b5
public loc_6d17c3
public loc_6d17d2
public loc_6d17d5
public loc_6d1831
public loc_6d1874
public loc_6d1890
.text segment byte public use32 'CODE'
_ZN8CVehicle9SetDriverEP4CPed:
sub esp, 0Ch
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
lea ebx, [esi + 0460h]
push edi
je short loc_6d16be
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_6d16be:
mov edi, dword ptr [esp + 01Ch]
push ebx
mov ecx, edi
mov dword ptr [ebx], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov al, byte ptr [esi + 0428h]
mov bl, 080h
db 084h,0C3h ; test bl, al
db 0Fh,084h,0F9h,00h,00h,00h ; je 0x6d17d5
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
db 0Fh,085h,0E7h,00h,00h,00h ; jne 0x6d17d5
movsx eax, word ptr [esi + 022h]
mov dl, byte ptr [esi + 0428h]
and dl, 07Fh
add eax, 0FFFFFE60h
cmp eax, 0B7h
mov byte ptr [esi + 0428h], dl
db 0Fh,087h,0C4h,00h,00h,00h ; ja 0x6d17d5
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d1890]
dd offset loc_6d1890
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d1874]
dd offset loc_6d1874
loc_6d171f:
push 2
push 015Dh
call near ptr _ZN10CStreaming12RequestModelEii
mov al, byte ptr [esi + 0428h]
add esp, 8
or al, bl
mov byte ptr [esi + 0428h], al
jmp near ptr loc_6d17d5
loc_6d1741:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ce50]
lea eax, [eax + unk_b7ce50]
add ecx, 0Ch
mov dword ptr [eax], ecx
jmp short loc_6d17d5
loc_6d1761:
push 014h
mov ecx, offset _ZN6CWorld7PlayersE
call near ptr _ZN11CPlayerInfo9AddHealthEi
jmp short loc_6d17d5
loc_6d176f:
movzx ecx, byte ptr ds:[unk_b7cee8]
mov dword ptr [esp + 01Ch], ecx
fild dword ptr [esp + 01Ch]
fcom dword ptr [edi + 0548h]
fnstsw ax
test ah, 041h
je short loc_6d1793
fstp st(0)
fld dword ptr [edi + 0548h]
loc_6d1793:
fstp dword ptr [edi + 0548h]
jmp short loc_6d17d5
loc_6d179b:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6d17b5
push 1
push 2
mov ecx, edi
call near ptr _ZN10CPlayerPed23DoesPlayerWantNewWeaponE11eWeaponTypeb
test al, al
je short loc_6d17d5
loc_6d17b5:
push 2
push 014Dh
call near ptr _ZN10CStreaming12RequestModelEii
jmp short loc_6d17d2
loc_6d17c3:
push 042200000h
push 0F5h
call near ptr _ZN6CStats13IncrementStatEtf
loc_6d17d2:
add esp, 8
loc_6d17d5:
cmp dword ptr [esi + 0590h], 9
jne short loc_6d1831
fld dword ptr [edi + 08Ch]
mov eax, dword ptr [esi + 014h]
fmul dword ptr ds:[unk_85904c]
add eax, 020h
sub esp, 0Ch
mov edx, esp
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [esp + 018h]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
fmul dword ptr [eax + 8]
mov eax, dword ptr [esp + 018h]
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_6d1831:
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [esi + 014h]
fld dword ptr [eax + 034h]
fsub dword ptr [ecx + 034h]
push 0
sub esp, 0Ch
fstp dword ptr [esp + 8]
fld dword ptr [eax + 030h]
fsub dword ptr [ecx + 030h]
mov ecx, esi
fstp dword ptr [esp + 4]
fld dword ptr [edi + 08Ch]
fmul dword ptr ds:[unk_85904c]
fstp dword ptr [esp]
push 0
push 0
call near ptr sub_65da70
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
nop
loc_6d1874:
dd offset loc_6d1761
dd offset loc_6d1741
dd offset loc_6d176f
dd offset loc_6d179b
dd offset loc_6d17c3
dd offset loc_6d171f
dd offset loc_6d17d5
loc_6d1890:
db 00h,06h,06h,06h,01h,06h,06h,06h,06h,06h,06h,02h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,01h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,03h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,04h,06h,06h,06h
db 06h,06h,06h,06h,05h,05h,05h,05h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
