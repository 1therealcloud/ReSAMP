.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aBbb_:byte
extern aBnt_:byte
extern aBntl_:byte
extern aBntr_:byte
extern aChss_:byte
extern aExh_:byte
extern aFbb_:byte
extern aFbmp_:byte
extern aLgt_:byte
extern aMisc_a_:byte
extern aMisc_b_:byte
extern aMisc_c_:byte
extern aNto_:byte
extern aRbmp_:byte
extern aRf_:byte
extern aSpl_:byte
extern aStereo:byte
extern aWg_l_:byte
extern aWg_r_:byte
extern aWheel_:byte
extern modelName:byte
extern strncmp:near
public _ZN16CAtomicModelInfo24SetupVehicleUpgradeFlagsEPKc
public loc_4c4730
public loc_4c4735
public loc_4c475d
public loc_4c4765
public loc_4c4770
public loc_4c47a5
public loc_4c47b7
public loc_4c47c8
public loc_4c47d0
public loc_4c47d4
.text segment byte public use32 'CODE'
_ZN16CAtomicModelInfo24SetupVehicleUpgradeFlagsEPKc:
sub esp, 0BCh
mov ax, word ptr [ecx + 012h]
test ah, ah
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
js near ptr loc_4c47d4
push ebx
push ebp
push esi
xor ebx, ebx
push edi
mov edi, 1
mov edx, 0Ch
mov ecx, offset aBnt_
mov dword ptr [esp + 068h], edi
mov esi, 2
mov dword ptr [esp + 0A0h], edx
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 030h], edx
mov edx, dword ptr [esp + 010h]
and eax, 0FFh
mov ebp, offset aChss_
xor edi, edi
cmp ecx, ebx
mov dword ptr [esp + 05Ch], ecx
mov dword ptr [esp + 060h], ebx
mov dword ptr [esp + 064h], offset aBntl_
mov dword ptr [esp + 06Ch], offset aBntr_
mov dword ptr [esp + 070h], esi
mov dword ptr [esp + 074h], offset aSpl_
mov dword ptr [esp + 078h], 6
mov dword ptr [esp + 07Ch], offset aWg_l_
mov dword ptr [esp + 080h], 8
mov dword ptr [esp + 084h], offset aWg_r_
mov dword ptr [esp + 088h], 9
mov dword ptr [esp + 08Ch], offset aFbb_
mov dword ptr [esp + 090h], 0Ah
mov dword ptr [esp + 094h], offset aBbb_
mov dword ptr [esp + 098h], 0Bh
mov dword ptr [esp + 09Ch], offset aLgt_
mov dword ptr [esp + 0A4h], offset aRf_
mov dword ptr [esp + 0A8h], 0Eh
mov dword ptr [esp + 0ACh], offset aNto_
mov dword ptr [esp + 0B0h], 0Fh
mov dword ptr [esp + 0B4h], offset modelName
mov dword ptr [esp + 0B8h], 010h
mov dword ptr [esp + 0BCh], offset aStereo
mov dword ptr [esp + 0C0h], 011h
mov dword ptr [esp + 0C4h], ebx
mov dword ptr [esp + 0C8h], ebx
mov dword ptr [esp + 014h], ebp
mov dword ptr [esp + 01Ch], offset aWheel_
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 024h], offset aExh_
mov dword ptr [esp + 028h], 013h
mov dword ptr [esp + 02Ch], offset aFbmp_
mov dword ptr [esp + 034h], offset aRbmp_
mov dword ptr [esp + 038h], 0Dh
mov dword ptr [esp + 03Ch], offset aMisc_a_
mov dword ptr [esp + 040h], 014h
mov dword ptr [esp + 044h], offset aMisc_b_
mov dword ptr [esp + 048h], 015h
mov dword ptr [esp + 04Ch], offset aMisc_c_
mov dword ptr [esp + 050h], 016h
mov dword ptr [esp + 054h], ebx
mov dword ptr [esp + 058h], ebx
mov word ptr [edx + 012h], ax
je short loc_4c475d
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4c4730:
mov eax, ecx
lea esi, [eax + 1]
loc_4c4735:
mov dl, byte ptr [eax]
inc eax
db 03Ah,0D3h ; cmp dl, bl
jne short loc_4c4735
sub eax, esi
push eax
mov eax, dword ptr [esp + 0D4h]
push eax
push ecx
call near ptr strncmp
add esp, 0Ch
test eax, eax
je short loc_4c47a5
mov ecx, dword ptr [esp + edi*8 + 064h]
inc edi
cmp ecx, ebx
jne short loc_4c4730
loc_4c475d:
xor edi, edi
cmp ebp, ebx
je short loc_4c47d0
mov ecx, ebp
loc_4c4765:
mov eax, ecx
lea esi, [eax + 1]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4c4770:
mov dl, byte ptr [eax]
inc eax
db 03Ah,0D3h ; cmp dl, bl
jne short loc_4c4770
mov edx, dword ptr [esp + 0D0h]
sub eax, esi
push eax
push edx
push ecx
call near ptr strncmp
add esp, 0Ch
test eax, eax
je short loc_4c47b7
mov ecx, dword ptr [esp + edi*8 + 01Ch]
inc edi
cmp ecx, ebx
jne short loc_4c4765
pop edi
pop esi
pop ebp
pop ebx
add esp, 0BCh
ret 4
loc_4c47a5:
xor ecx, ecx
mov cx, word ptr [esp + edi*8 + 060h]
or ecx, 0FFE0h
shl ecx, 0Ah
jmp short loc_4c47c8
loc_4c47b7:
xor ecx, ecx
mov cx, word ptr [esp + edi*8 + 018h]
shl cx, 0Ah
or ecx, 08100h
loc_4c47c8:
mov eax, dword ptr [esp + 010h]
or word ptr [eax + 012h], cx
loc_4c47d0:
pop edi
pop esi
pop ebp
pop ebx
loc_4c47d4:
add esp, 0BCh
ret 4
db 090h,090h,090h
.text ends
end
