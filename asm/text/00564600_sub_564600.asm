.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
public _sub_564600
public loc_564649
public loc_564651
public loc_56469b
public loc_56469d
public loc_5646e4
public loc_5646e9
public loc_564732
public loc_56473a
public loc_56474c
public loc_564755
public loc_564764
public loc_564778
public loc_56478c
public loc_564798
public loc_5647b0
public loc_5647cc
public loc_5647d0
public loc_5647d5
public loc_5647de
.text segment byte public use32 'CODE'
_sub_564600:
push ecx
fld dword ptr [esp + 8]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 010h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_564649
fld dword ptr [esp + 8]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
jmp short loc_564651
loc_564649:
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
loc_564651:
fld dword ptr [esp + 0Ch]
push ebx
fmul dword ptr ds:[unk_858b38]
push ebp
push esi
push edi
fadd dword ptr ds:[unk_858b34]
sub esp, 8
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_56469b
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
jmp short loc_56469d
loc_56469b:
xor esi, esi
loc_56469d:
fld dword ptr [esp + 020h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 078h
jge short loc_5646e4
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, eax
jmp short loc_5646e9
loc_5646e4:
mov ebx, 078h
loc_5646e9:
fld dword ptr [esp + 024h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 078h
jge short loc_564732
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
jmp short loc_56473a
loc_564732:
mov dword ptr [esp + 018h], 078h
loc_56473a:
mov di, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
db 066h,081h,0FFh,0FFh,0FFh ; cmp di, 0xffff
jae short loc_56474c
inc di
jmp short loc_564755
loc_56474c:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov di, 1
loc_564755:
cmp esi, dword ptr [esp + 018h]
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], di
mov ebp, esi
jg short loc_5647de
loc_564764:
mov edx, dword ptr [esp + 010h]
cmp edx, ebx
jg short loc_5647d5
xor eax, eax
test ebp, ebp
setle al
dec eax
and eax, ebp
mov esi, eax
loc_564778:
xor ecx, ecx
test edx, edx
setle cl
dec ecx
and ecx, edx
cmp ecx, 077h
jl short loc_56478c
mov ecx, 077h
loc_56478c:
mov eax, esi
cmp eax, 077h
jl short loc_564798
mov eax, 077h
loc_564798:
imul eax, eax, 078h
add eax, ecx
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
mov eax, dword ptr [eax]
test eax, eax
je short loc_5647d0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5647b0:
mov ecx, dword ptr [eax]
cmp word ptr [ecx + 02Ch], di
mov eax, dword ptr [eax + 4]
je short loc_5647cc
test byte ptr [ecx + 01Ch], 1
je short loc_5647cc
mov word ptr [ecx + 02Ch], di
mov di, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_5647cc:
test eax, eax
jne short loc_5647b0
loc_5647d0:
inc edx
cmp edx, ebx
jle short loc_564778
loc_5647d5:
mov eax, dword ptr [esp + 018h]
inc ebp
cmp ebp, eax
jle short loc_564764
loc_5647de:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
