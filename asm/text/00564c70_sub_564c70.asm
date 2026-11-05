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
extern sub_5635c0:near
extern unk_858b34:byte
extern unk_858b38:byte
public sub_564c70
public loc_564d25
public loc_564d33
public loc_564d52
public loc_564d7e
public loc_564d82
public loc_564d96
public loc_564da4
public loc_564ded
public loc_564e15
public loc_564e40
public loc_564e6b
public loc_564e9a
public loc_564eb7
public loc_564ec8
.text segment byte public use32 'CODE'
sub_564c70:
sub esp, 018h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 030h]
fld dword ptr [edi]
sub esp, 8
fsub dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fsub dword ptr [esp + 03Ch]
mov esi, eax
mov dword ptr [esp + 028h], esi
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
fadd dword ptr [edi]
mov ebx, eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
fadd dword ptr [edi + 4]
mov dword ptr [esp + 038h], eax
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
mov dword ptr [esp + 024h], ebp
jae short loc_564d25
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_564d33
loc_564d25:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_564d33:
cmp ebx, ebp
mov eax, dword ptr [esp + 03Ch]
mov word ptr [eax], 0
mov eax, ebx
mov dword ptr [esp + 010h], eax
jg near ptr loc_564ec8
mov ebp, dword ptr [esp + 044h]
mov ebx, dword ptr [esp + 034h]
loc_564d52:
cmp esi, dword ptr [esp + 030h]
mov edx, esi
mov dword ptr [esp + 034h], edx
jg near ptr loc_564eb7
xor ecx, ecx
test eax, eax
setle cl
mov esi, eax
and esi, 0Fh
dec ecx
and ecx, eax
shl esi, 4
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 014h], esi
jmp short loc_564d82
loc_564d7e:
mov esi, dword ptr [esp + 014h]
loc_564d82:
xor ecx, ecx
test edx, edx
setle cl
dec ecx
and ecx, edx
cmp ecx, 077h
jl short loc_564d96
mov ecx, 077h
loc_564d96:
mov eax, dword ptr [esp + 018h]
cmp eax, 077h
jl short loc_564da4
mov eax, 077h
loc_564da4:
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
mov eax, edx
and eax, 0Fh
add eax, esi
lea esi, [eax + eax*2]
mov al, byte ptr [esp + 048h]
test al, al
mov dword ptr [esp + 01Ch], ecx
lea esi, [esi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
je short loc_564ded
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 03Ch]
push ebp
push edx
mov edx, dword ptr [esp + 040h]
push eax
mov eax, dword ptr [esp + 038h]
push edx
push ebx
push edi
push ecx
push eax
call near ptr sub_5635c0
add esp, 020h
loc_564ded:
mov al, byte ptr [esp + 04Ch]
test al, al
je short loc_564e15
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 038h]
push ebp
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
push eax
push ebx
push edi
push esi
push ecx
call near ptr sub_5635c0
add esp, 020h
loc_564e15:
mov al, byte ptr [esp + 050h]
test al, al
je short loc_564e40
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 038h]
push ebp
push edx
push eax
mov eax, dword ptr [esp + 038h]
push ecx
push ebx
push edi
lea edx, [esi + 4]
push edx
push eax
call near ptr sub_5635c0
add esp, 020h
loc_564e40:
mov al, byte ptr [esp + 054h]
test al, al
je short loc_564e6b
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 038h]
push ebp
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
push eax
push ebx
push edi
add esi, 8
push esi
push ecx
call near ptr sub_5635c0
add esp, 020h
loc_564e6b:
mov al, byte ptr [esp + 058h]
test al, al
je short loc_564e9a
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 038h]
push ebp
push edx
mov edx, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 038h]
push ecx
push ebx
push edi
add edx, 4
push edx
push eax
call near ptr sub_5635c0
add esp, 020h
loc_564e9a:
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 030h]
inc edx
cmp edx, eax
mov dword ptr [esp + 034h], edx
jle near ptr loc_564d7e
mov esi, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 010h]
loc_564eb7:
mov ecx, dword ptr [esp + 024h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jle near ptr loc_564d52
loc_564ec8:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
.text ends
end
