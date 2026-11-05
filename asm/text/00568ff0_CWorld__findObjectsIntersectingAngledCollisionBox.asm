.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern sub_565200:near
extern unk_858b34:byte
extern unk_858b38:byte
public CWorld__findObjectsIntersectingAngledCollisionBox
public loc_569096
public loc_5690a4
public loc_5690d0
public loc_5690fc
public loc_569100
public loc_569114
public loc_569122
public loc_569166
public loc_569189
public loc_5691af
public loc_5691d5
public loc_5691ff
public loc_56921c
public loc_56922e
.text segment byte public use32 'CODE'
CWorld__findObjectsIntersectingAngledCollisionBox:
sub esp, 010h
fld dword ptr [esp + 020h]
push ebx
fmul dword ptr ds:[unk_858b38]
push esi
push edi
sub esp, 8
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b38]
mov esi, eax
mov dword ptr [esp + 01Ch], esi
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b38]
mov edi, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 038h], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov ebx, eax
mov dword ptr [esp + 018h], ebx
jae short loc_569096
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_5690a4
loc_569096:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_5690a4:
cmp edi, ebx
mov eax, dword ptr [esp + 03Ch]
mov word ptr [eax], 0
mov eax, edi
mov dword ptr [esp + 034h], eax
jg near ptr loc_56922e
mov edi, dword ptr [esp + 044h]
mov ebx, dword ptr [esp + 024h]
push ebp
mov ebp, dword ptr [esp + 02Ch]
jmp short loc_5690d0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5690d0:
cmp esi, dword ptr [esp + 034h]
mov edx, esi
mov dword ptr [esp + 030h], edx
jg near ptr loc_56921c
xor ecx, ecx
test eax, eax
setle cl
mov esi, eax
and esi, 0Fh
dec ecx
and ecx, eax
shl esi, 4
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 03Ch], esi
jmp short loc_569100
loc_5690fc:
mov esi, dword ptr [esp + 03Ch]
loc_569100:
xor ecx, ecx
test edx, edx
setle cl
dec ecx
and ecx, edx
cmp ecx, 077h
jl short loc_569114
mov ecx, 077h
loc_569114:
mov eax, dword ptr [esp + 010h]
cmp eax, 077h
jl short loc_569122
mov eax, 077h
loc_569122:
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
mov eax, edx
and eax, 0Fh
add eax, esi
lea esi, [eax + eax*2]
mov al, byte ptr [esp + 04Ch]
test al, al
mov dword ptr [esp + 014h], ecx
lea esi, [esi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
je short loc_569166
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 040h]
push edi
push edx
mov edx, dword ptr [esp + 02Ch]
push eax
push ebp
push ebx
push edx
push ecx
call near ptr sub_565200
add esp, 01Ch
loc_569166:
mov al, byte ptr [esp + 050h]
test al, al
je short loc_569189
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 024h]
push edi
push eax
push ecx
push ebp
push ebx
push edx
push esi
call near ptr sub_565200
add esp, 01Ch
loc_569189:
mov al, byte ptr [esp + 054h]
test al, al
je short loc_5691af
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 024h]
push edi
push eax
push ecx
push ebp
push ebx
push edx
lea eax, [esi + 4]
push eax
call near ptr sub_565200
add esp, 01Ch
loc_5691af:
mov al, byte ptr [esp + 058h]
test al, al
je short loc_5691d5
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 024h]
push edi
push ecx
push edx
push ebp
push ebx
push eax
add esi, 8
push esi
call near ptr sub_565200
add esp, 01Ch
loc_5691d5:
mov al, byte ptr [esp + 05Ch]
test al, al
je short loc_5691ff
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 024h]
push edi
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
push ebp
push ebx
push eax
add ecx, 4
push ecx
call near ptr sub_565200
add esp, 01Ch
loc_5691ff:
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 034h]
inc edx
cmp edx, eax
mov dword ptr [esp + 030h], edx
jle near ptr loc_5690fc
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 038h]
loc_56921c:
mov ecx, dword ptr [esp + 01Ch]
inc eax
cmp eax, ecx
mov dword ptr [esp + 038h], eax
jle near ptr loc_5690d0
pop ebp
loc_56922e:
pop edi
pop esi
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
