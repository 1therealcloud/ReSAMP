.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern _sub_71AFC0:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858ca4:byte
extern unk_b7d0bc:byte
extern unk_b992c0:byte
public _sub_71CB70
public loc_71cc01
public loc_71cc07
public loc_71cc4b
public loc_71cc98
public loc_71cc9c
public loc_71cce4
public loc_71cce8
public loc_71ccfc
public loc_71cd0a
public loc_71cd20
public loc_71cd40
public loc_71cd54
public loc_71cd62
public loc_71cdd9
public loc_71ce0d
.text segment byte public use32 'CODE'
_sub_71CB70:
sub esp, 01Ch
fld dword ptr [esp + 020h]
push ebx
fsub dword ptr ds:[unk_858ca4]
push ebp
fld dword ptr [esp + 028h]
push esi
fadd dword ptr ds:[unk_858ca4]
push edi
sub esp, 8
xor esi, esi
fstp dword ptr [esp + 018h]
xor ebp, ebp
fld dword ptr [esp + 03Ch]
mov dword ptr [esp + 01Ch], esi
fsub dword ptr ds:[unk_858ca4]
mov dword ptr [esp + 028h], 041A00000h
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 03Ch]
fadd dword ptr ds:[unk_858ca4]
fstp dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 024h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_71cc01
fld dword ptr [esp + 01Ch]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, eax
mov dword ptr [esp + 018h], edi
jmp short loc_71cc07
loc_71cc01:
mov dword ptr [esp + 018h], ebp
mov edi, ebp
loc_71cc07:
fld dword ptr [esp + 024h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 024h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_71cc4b
fld dword ptr [esp + 01Ch]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, eax
loc_71cc4b:
fld dword ptr [esp + 010h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 024h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, 077h
cmp eax, ebx
jge short loc_71cc98
fld dword ptr [esp + 01Ch]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
jmp short loc_71cc9c
loc_71cc98:
mov dword ptr [esp + 010h], ebx
loc_71cc9c:
fld dword ptr [esp + 028h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 024h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, ebx
jge short loc_71cce4
fld dword ptr [esp + 01Ch]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 01Ch], eax
jmp short loc_71cce8
loc_71cce4:
mov dword ptr [esp + 01Ch], ebx
loc_71cce8:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_71ccfc
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_71cd0a
loc_71ccfc:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_71cd0a:
cmp ebp, dword ptr [esp + 01Ch]
mov dword ptr [esp + 024h], ebp
jg near ptr loc_71ce0d
jmp short loc_71cd20
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_71cd20:
cmp edi, dword ptr [esp + 010h]
jg near ptr loc_71cdd9
xor eax, eax
test ebp, ebp
setle al
dec eax
and eax, ebp
and ebp, 0Fh
mov dword ptr [esp + 028h], eax
shl ebp, 4
mov edi, edi
loc_71cd40:
xor ebx, ebx
test edi, edi
setle bl
dec ebx
and ebx, edi
cmp ebx, 077h
jl short loc_71cd54
mov ebx, 077h
loc_71cd54:
mov esi, dword ptr [esp + 028h]
cmp esi, 077h
jl short loc_71cd62
mov esi, 077h
loc_71cd62:
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 030h]
push ecx
push edx
push eax
mov eax, edi
and eax, 0Fh
lea ecx, [esp + 020h]
push ecx
add eax, ebp
lea edx, [esp + 030h]
lea eax, [eax + eax*2]
push edx
lea ecx, [eax*4 + unk_b992c0]
push ecx
call near ptr _sub_71AFC0
imul esi, esi, 078h
mov edx, dword ptr [esp + 050h]
mov eax, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 048h]
push edx
push eax
push ecx
lea edx, [esp + 038h]
push edx
lea eax, [esp + 048h]
add esi, ebx
push eax
lea ecx, [esi*8 + unk_b7d0bc]
push ecx
call near ptr _sub_71AFC0
mov eax, dword ptr [esp + 040h]
add esp, 030h
inc edi
cmp edi, eax
jle near ptr loc_71cd40
mov esi, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 024h]
mov edi, dword ptr [esp + 018h]
loc_71cdd9:
mov eax, dword ptr [esp + 01Ch]
inc ebp
cmp ebp, eax
mov dword ptr [esp + 024h], ebp
jle near ptr loc_71cd20
test esi, esi
je short loc_71ce0d
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 5
je short loc_71ce0d
mov eax, dword ptr [esi + 0140h]
pop edi
pop esi
shr eax, 5
pop ebp
and eax, 1
pop ebx
add esp, 01Ch
ret
loc_71ce0d:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
