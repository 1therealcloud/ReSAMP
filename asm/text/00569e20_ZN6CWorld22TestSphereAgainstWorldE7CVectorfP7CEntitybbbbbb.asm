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
extern sub_566140:near
extern unk_858b34:byte
extern unk_858b38:byte
public _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
public loc_569ed9
public loc_569ee7
public loc_569f00
public loc_569f2c
public loc_569f30
public loc_569f44
public loc_569f52
public loc_569fab
public loc_569fe3
public loc_56a01e
public loc_56a058
public loc_56a093
public loc_56a0b0
public loc_56a0c1
.text segment byte public use32 'CODE'
_ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:
sub esp, 01Ch
fld dword ptr [esp + 020h]
push ebx
fsub dword ptr [esp + 030h]
push ebp
push esi
push edi
fmul dword ptr ds:[unk_858b38]
sub esp, 8
xor esi, esi
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 044h]
mov edi, eax
mov dword ptr [esp + 02Ch], edi
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 044h]
mov ebx, eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 044h]
mov dword ptr [esp + 018h], eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov ebp, eax
mov dword ptr [esp + 028h], ebp
jae short loc_569ed9
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_569ee7
loc_569ed9:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_569ee7:
cmp ebx, ebp
mov eax, ebx
mov dword ptr [esp + 014h], eax
jg near ptr loc_56a0c1
mov ebp, dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 03Ch]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_569f00:
cmp edi, dword ptr [esp + 010h]
mov edx, edi
mov dword ptr [esp + 03Ch], edx
jg near ptr loc_56a0b0
xor ecx, ecx
test eax, eax
setle cl
mov edi, eax
and edi, 0Fh
dec ecx
and ecx, eax
shl edi, 4
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 018h], edi
jmp short loc_569f30
loc_569f2c:
mov edi, dword ptr [esp + 018h]
loc_569f30:
xor ecx, ecx
test edx, edx
setle cl
dec ecx
and ecx, edx
cmp ecx, 077h
jl short loc_569f44
mov ecx, 077h
loc_569f44:
mov eax, dword ptr [esp + 01Ch]
cmp eax, 077h
jl short loc_569f52
mov eax, 077h
loc_569f52:
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
mov eax, edx
and eax, 0Fh
add eax, edi
lea edi, [eax + eax*2]
mov al, byte ptr [esp + 044h]
test al, al
mov dword ptr [esp + 020h], ecx
lea edi, [edi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
je short loc_569fab
mov eax, dword ptr [esp + 030h]
push 0
push ebp
push ebx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 050h]
push ecx
mov dword ptr [edx + 8], eax
call near ptr sub_566140
mov esi, eax
add esp, 01Ch
test esi, esi
jne near ptr loc_56a0c1
loc_569fab:
mov al, byte ptr [esp + 048h]
test al, al
je short loc_569fe3
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 034h]
push 0
push ebp
push ebx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [ecx + 4], eax
push edi
mov dword ptr [ecx + 8], edx
call near ptr sub_566140
mov esi, eax
add esp, 01Ch
test esi, esi
jne near ptr loc_56a0c1
loc_569fe3:
mov al, byte ptr [esp + 04Ch]
test al, al
je short loc_56a01e
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 034h]
push 0
push ebp
push ebx
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 050h]
mov dword ptr [eax + 4], edx
lea edx, [edi + 4]
push edx
mov dword ptr [eax + 8], ecx
call near ptr sub_566140
mov esi, eax
add esp, 01Ch
test esi, esi
jne near ptr loc_56a0c1
loc_56a01e:
mov al, byte ptr [esp + 050h]
test al, al
je short loc_56a058
mov eax, dword ptr [esp + 058h]
mov edx, dword ptr [esp + 030h]
push eax
mov eax, dword ptr [esp + 038h]
push ebp
push ebx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [ecx + 4], eax
add edi, 8
push edi
mov dword ptr [ecx + 8], edx
call near ptr sub_566140
mov esi, eax
add esp, 01Ch
test esi, esi
jne short loc_56a0c1
loc_56a058:
mov al, byte ptr [esp + 054h]
test al, al
je short loc_56a093
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 034h]
push 0
push ebp
push ebx
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 050h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 038h]
add edx, 4
push edx
mov dword ptr [eax + 8], ecx
call near ptr sub_566140
mov esi, eax
add esp, 01Ch
test esi, esi
jne short loc_56a0c1
loc_56a093:
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 010h]
inc edx
cmp edx, eax
mov dword ptr [esp + 03Ch], edx
jle near ptr loc_569f2c
mov edi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 014h]
loc_56a0b0:
mov ecx, dword ptr [esp + 028h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jle near ptr loc_569f00
loc_56a0c1:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
