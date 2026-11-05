.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed24MakeTyresMuddySectorListER8CPtrList:near
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858ca0:byte
public _ZN4CPed23DeadPedMakesTyresBloodyEv
public loc_6b421e
public loc_6b4230
public loc_6b4246
public loc_6b425c
public loc_6b425f
public loc_6b42b2
public loc_6b42b8
public loc_6b42fc
public loc_6b4343
public loc_6b4348
public loc_6b4391
public loc_6b4399
public loc_6b43ad
public loc_6b43bb
public loc_6b43c5
public loc_6b43d0
public loc_6b43f6
public loc_6b4403
.text segment byte public use32 'CODE'
_ZN4CPed23DeadPedMakesTyresBloodyEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 018h
push ebx
push ebp
push esi
push edi
mov ebp, ecx
mov eax, dword ptr [ebp + 014h]
xor edi, edi
cmp eax, edi
lea ecx, [eax + 030h]
jne short loc_6b421e
lea ecx, [ebp + 4]
loc_6b421e:
cmp eax, edi
fld dword ptr [ecx]
fsub dword ptr ds:[unk_858ca0]
lea ecx, [eax + 030h]
jne short loc_6b4230
lea ecx, [ebp + 4]
loc_6b4230:
cmp eax, edi
fld dword ptr [ecx]
fadd dword ptr ds:[unk_858ca0]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 020h]
jne short loc_6b4246
lea ecx, [ebp + 4]
loc_6b4246:
cmp eax, edi
fld dword ptr [ecx + 4]
fsub dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 01Ch]
je short loc_6b425c
add eax, 030h
jmp short loc_6b425f
loc_6b425c:
lea eax, [ebp + 4]
loc_6b425f:
fld dword ptr [eax + 4]
sub esp, 8
fadd dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_6b42b2
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
mov dword ptr [esp + 014h], esi
jmp short loc_6b42b8
loc_6b42b2:
mov dword ptr [esp + 014h], edi
mov esi, edi
loc_6b42b8:
fld dword ptr [esp + 01Ch]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_6b42fc
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, eax
loc_6b42fc:
fld dword ptr [esp + 020h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_6b4343
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, eax
jmp short loc_6b4348
loc_6b4343:
mov ebx, 077h
loc_6b4348:
fld dword ptr [esp + 024h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_6b4391
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
jmp short loc_6b4399
loc_6b4391:
mov dword ptr [esp + 018h], 077h
loc_6b4399:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_6b43ad
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_6b43bb
loc_6b43ad:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_6b43bb:
cmp edi, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], edi
jg short loc_6b4403
loc_6b43c5:
cmp esi, ebx
jg short loc_6b43f6
and edi, 0Fh
shl edi, 4
nop
loc_6b43d0:
mov eax, esi
and eax, 0Fh
add eax, edi
lea eax, [eax + eax*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push ecx
mov ecx, ebp
call near ptr _ZN4CPed24MakeTyresMuddySectorListER8CPtrList
inc esi
cmp esi, ebx
jle short loc_6b43d0
mov edi, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 014h]
loc_6b43f6:
mov eax, dword ptr [esp + 018h]
inc edi
cmp edi, eax
mov dword ptr [esp + 01Ch], edi
jle short loc_6b43c5
loc_6b4403:
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h
.text ends
end
