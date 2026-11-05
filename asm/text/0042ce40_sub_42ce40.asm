.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern sub_425440:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858fbc:byte
extern unk_858ff8:byte
extern unk_b992bc:byte
public sub_42ce40
public loc_42ce64
public loc_42ce6a
public loc_42ce85
public loc_42ce97
public loc_42cea9
public loc_42cebb
public loc_42cebe
public loc_42cf0f
public loc_42cf15
public loc_42cf59
public loc_42cfa0
public loc_42cfa5
public loc_42cfee
public loc_42cff6
public loc_42d00a
public loc_42d018
public loc_42d035
public loc_42d040
public loc_42d094
public loc_42d0a1
.text segment byte public use32 'CODE'
sub_42ce40:
sub esp, 024h
push ebx
push ebp
push esi
push edi
xor ebp, ebp
push ebp
push -1
call near ptr _Z17FindPlayerVehicleib
mov edi, dword ptr [esp + 040h]
add esp, 8
cmp edi, eax
jne short loc_42ce64
fld dword ptr ds:[unk_858ff8]
jmp short loc_42ce6a
loc_42ce64:
fld dword ptr ds:[unk_858fbc]
loc_42ce6a:
mov al, byte ptr [edi + 03DBh]
shr al, 1
and al, 1
mov byte ptr [esp + 038h], al
mov eax, dword ptr [edi + 014h]
cmp eax, ebp
lea ecx, [eax + 030h]
jne short loc_42ce85
lea ecx, [edi + 4]
loc_42ce85:
cmp eax, ebp
fld dword ptr [ecx]
fsub st(0), st(1)
lea ecx, [eax + 030h]
fstp dword ptr [esp + 024h]
jne short loc_42ce97
lea ecx, [edi + 4]
loc_42ce97:
cmp eax, ebp
fld st(0)
fadd dword ptr [ecx]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 01Ch]
jne short loc_42cea9
lea ecx, [edi + 4]
loc_42cea9:
cmp eax, ebp
fld dword ptr [ecx + 4]
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
je short loc_42cebb
add eax, 030h
jmp short loc_42cebe
loc_42cebb:
lea eax, [edi + 4]
loc_42cebe:
fadd dword ptr [eax + 4]
sub esp, 8
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_42cf0f
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
mov dword ptr [esp + 010h], esi
jmp short loc_42cf15
loc_42cf0f:
mov dword ptr [esp + 010h], ebp
mov esi, ebp
loc_42cf15:
fld dword ptr [esp + 020h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_42cf59
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, eax
loc_42cf59:
fld dword ptr [esp + 01Ch]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_42cfa0
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, eax
jmp short loc_42cfa5
loc_42cfa0:
mov ebx, 077h
loc_42cfa5:
fld dword ptr [esp + 018h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_42cfee
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
jmp short loc_42cff6
loc_42cfee:
mov dword ptr [esp + 014h], 077h
loc_42cff6:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_42d00a
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_42d018
loc_42d00a:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_42d018:
movzx eax, byte ptr [edi + 03D0h]
mov dword ptr [esp + 028h], eax
cmp ebp, dword ptr [esp + 014h]
fild dword ptr [esp + 028h]
mov dword ptr [esp + 028h], ebp
fstp dword ptr [esp + 030h]
jg short loc_42d0a1
loc_42d035:
cmp esi, ebx
jg short loc_42d094
and ebp, 0Fh
shl ebp, 4
nop
loc_42d040:
movzx ecx, byte ptr [edi + 03D0h]
mov eax, dword ptr [esp + 018h]
push ecx
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esp + 020h]
lea edx, [esp + 034h]
fild dword ptr [esp + 030h]
fstp dword ptr [esp]
push edx
mov edx, dword ptr [esp + 028h]
push eax
mov eax, dword ptr [esp + 030h]
push ecx
push edx
push eax
mov eax, esi
and eax, 0Fh
add eax, ebp
lea ecx, [eax + eax*2]
lea edx, [ecx*4 + unk_b992bc]
push edi
push edx
call near ptr sub_425440
add esp, 020h
inc esi
cmp esi, ebx
jle short loc_42d040
mov ebp, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 010h]
loc_42d094:
mov eax, dword ptr [esp + 014h]
inc ebp
cmp ebp, eax
mov dword ptr [esp + 028h], ebp
jle short loc_42d035
loc_42d0a1:
mov al, byte ptr [edi + 0429h]
mov bl, byte ptr [edi + 03DBh]
or al, 020h
mov byte ptr [edi + 0429h], al
mov al, byte ptr [esp + 038h]
shl al, 1
xor al, bl
mov cl, bl
and al, 2
xor cl, al
mov byte ptr [edi + 03DBh], cl
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
