.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern sub_425440:near
extern sub_42d4f0:near
extern sub_432420:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_859030:byte
public sub_434400
public loc_434438
public loc_43444e
public loc_434464
public loc_43447a
public loc_43447d
public loc_4344d4
public loc_4344da
public loc_43451e
public loc_43456b
public loc_43456f
public loc_4345b7
public loc_4345bb
public loc_4345cf
public loc_4345dd
public loc_434610
public loc_434626
public loc_434630
public loc_434682
public loc_43470c
public loc_43471d
public loc_434761
public loc_43476a
.text segment byte public use32 'CODE'
sub_434400:
sub esp, 024h
push esi
mov esi, dword ptr [esp + 02Ch]
mov al, byte ptr [esi + 03B9h]
cmp al, 2
je near ptr loc_43476a
cmp al, 3
je near ptr loc_43476a
cmp al, 5
je near ptr loc_43476a
mov eax, dword ptr [esi + 014h]
push ebx
push ebp
push edi
xor edi, edi
cmp eax, edi
lea ecx, [eax + 030h]
jne short loc_434438
lea ecx, [esi + 4]
loc_434438:
cmp eax, edi
fld dword ptr [ecx]
fsub dword ptr ds:[unk_859030]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 028h]
jne short loc_43444e
lea ecx, [esi + 4]
loc_43444e:
cmp eax, edi
fld dword ptr [ecx]
fadd dword ptr ds:[unk_859030]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 014h]
jne short loc_434464
lea ecx, [esi + 4]
loc_434464:
cmp eax, edi
fld dword ptr [ecx + 4]
fsub dword ptr ds:[unk_859030]
fstp dword ptr [esp + 018h]
je short loc_43447a
add eax, 030h
jmp short loc_43447d
loc_43447a:
lea eax, [esi + 4]
loc_43447d:
fld dword ptr [eax + 4]
sub esp, 8
fadd dword ptr ds:[unk_859030]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 040h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_4344d4
fld dword ptr [esp + 038h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, eax
mov dword ptr [esp + 020h], ebp
jmp short loc_4344da
loc_4344d4:
mov dword ptr [esp + 020h], edi
mov ebp, edi
loc_4344da:
fld dword ptr [esp + 018h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 040h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_43451e
fld dword ptr [esp + 038h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, eax
loc_43451e:
fld dword ptr [esp + 014h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 040h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, 077h
cmp eax, ebx
jge short loc_43456b
fld dword ptr [esp + 038h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 01Ch], eax
jmp short loc_43456f
loc_43456b:
mov dword ptr [esp + 01Ch], ebx
loc_43456f:
fld dword ptr [esp + 010h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 040h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, ebx
jge short loc_4345b7
fld dword ptr [esp + 038h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 024h], eax
jmp short loc_4345bb
loc_4345b7:
mov dword ptr [esp + 024h], ebx
loc_4345bb:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_4345cf
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_4345dd
loc_4345cf:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_4345dd:
movzx eax, byte ptr [esi + 03D0h]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [esp + 024h]
cmp edi, eax
fild dword ptr [esp + 038h]
mov ecx, edi
mov dword ptr [esp + 02Ch], ecx
fmul dword ptr [esi + 03D4h]
fstp dword ptr [esp + 038h]
jg near ptr loc_43471d
mov ebx, dword ptr [esp + 028h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_434610:
cmp ebp, dword ptr [esp + 01Ch]
jg near ptr loc_43470c
and ecx, 0Fh
shl ecx, 4
mov dword ptr [esp + 028h], ecx
jmp short loc_434630
loc_434626:
mov ecx, dword ptr [esp + 028h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_434630:
mov eax, ebp
and eax, 0Fh
add eax, ecx
lea edi, [eax + eax*2]
cmp byte ptr [esi + 03B9h], 6
lea edi, [edi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
je short loc_434682
movzx ecx, byte ptr [esi + 03D0h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 030h], ecx
push ecx
mov ecx, dword ptr [esp + 018h]
fild dword ptr [esp + 034h]
lea edx, [esp + 03Ch]
fmul dword ptr [esi + 03D4h]
fstp dword ptr [esp]
push edx
mov edx, dword ptr [esp + 020h]
push eax
push ecx
push edx
push ebx
push esi
push edi
call near ptr sub_432420
add esp, 020h
loc_434682:
movzx eax, byte ptr [esi + 03D0h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esp + 014h]
push ecx
fild dword ptr [esp + 034h]
lea ecx, [esp + 03Ch]
fmul dword ptr [esi + 03D4h]
fstp dword ptr [esp]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
push eax
push ecx
push ebx
lea edx, [edi + 4]
push esi
push edx
call near ptr sub_425440
movzx eax, byte ptr [esi + 03D0h]
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 050h], eax
mov eax, dword ptr [esp + 034h]
add esp, 01Ch
fild dword ptr [esp + 034h]
lea ecx, [esp + 03Ch]
add edi, 8
fmul dword ptr [esi + 03D4h]
fstp dword ptr [esp]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
push eax
push ecx
push ebx
push esi
push edi
call near ptr sub_42d4f0
mov eax, dword ptr [esp + 03Ch]
add esp, 020h
inc ebp
cmp ebp, eax
jle near ptr loc_434626
mov ecx, dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 020h]
loc_43470c:
mov eax, dword ptr [esp + 024h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 02Ch], ecx
jle near ptr loc_434610
loc_43471d:
mov dl, byte ptr [esi + 0429h]
mov al, byte ptr [esi + 03B9h]
pop edi
or dl, 020h
test al, al
pop ebp
mov byte ptr [esi + 0429h], dl
pop ebx
je short loc_434761
cmp al, 4
je short loc_434761
movzx edx, byte ptr [esi + 03D0h]
mov dword ptr [esp + 024h], edx
fild dword ptr [esp + 024h]
fmul dword ptr [esi + 03D4h]
pop esi
fadd dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b8c]
add esp, 024h
ret
loc_434761:
fld dword ptr [esp + 02Ch]
pop esi
add esp, 024h
ret
loc_43476a:
movzx eax, byte ptr [esi + 03D0h]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr [esi + 03D4h]
pop esi
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
