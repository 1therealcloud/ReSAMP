.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN4CBox3SetERK7CVectorS2_:near
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CSphere3SetEfRK7CVector:near
extern _ZN8CVehicle18BladeColSectorListER8CPtrListR9CColModelR7CMatrixsf:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_8d34ec:byte
extern unk_c1cd38:byte
extern unk_c1cd50:byte
extern unk_c1cd64:byte
extern unk_c1cd68:byte
extern unk_c1cd70:byte
extern unk_c1cd98:byte
public _ZN8CVehicle16DoBladeCollisionE7CVectorR7CMatrixsff
public loc_6e2e91
public loc_6e2ea8
public loc_6e2ec0
public loc_6e2ed4
public loc_6e2feb
public loc_6e2ff3
public loc_6e3049
public loc_6e304b
public loc_6e30a4
public loc_6e30ac
public loc_6e3105
public loc_6e310d
public loc_6e3121
public loc_6e312f
public loc_6e3140
public loc_6e316c
public loc_6e3174
public loc_6e3188
public loc_6e3196
public loc_6e31ce
public loc_6e31eb
public loc_6e3208
public loc_6e3228
public loc_6e3241
public loc_6e3252
public loc_6e3274
.text segment byte public use32 'CODE'
_ZN8CVehicle16DoBladeCollisionE7CVectorR7CMatrixsff:
sub esp, 038h
mov eax, dword ptr [esp + 050h]
fld dword ptr [esp + 050h]
push ebx
fchs
mov ebx, dword ptr [esp + 050h]
fst dword ptr [esp + 024h]
push ebp
fst dword ptr [esp + 02Ch]
mov edx, eax
mov ebp, ecx
mov ecx, eax
mov dword ptr [esp + 01Ch], eax
movsx eax, bx
add eax, 3
cmp eax, 6
push esi
push edi
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 02Ch], edx
db 077h,04Ah ; ja 0x6e2ed4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6e3274]
dd offset loc_6e3274
loc_6e2e91:
fld dword ptr ds:[unk_8d34ec]
mov eax, dword ptr ds:[unk_8d34ec]
fchs
mov dword ptr [esp + 024h], eax
fstp dword ptr [esp + 030h]
jmp short loc_6e2ed4
loc_6e2ea8:
fld dword ptr ds:[unk_8d34ec]
mov ecx, dword ptr ds:[unk_8d34ec]
fchs
mov dword ptr [esp + 028h], ecx
fstp dword ptr [esp + 034h]
jmp short loc_6e2ed4
loc_6e2ec0:
mov edx, dword ptr ds:[unk_8d34ec]
fstp st(0)
fld dword ptr ds:[unk_8d34ec]
mov dword ptr [esp + 02Ch], edx
fchs
loc_6e2ed4:
fld dword ptr [esp + 04Ch]
lea eax, [esp + 024h]
fadd dword ptr [esp + 030h]
push eax
lea ecx, [esp + 034h]
push ecx
fstp dword ptr [esp + 038h]
mov ecx, offset unk_c1cd38
fld dword ptr [esp + 058h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 05Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 040h]
fstp st(0)
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 058h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 05Ch]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 034h]
call near ptr _ZN4CBox3SetERK7CVectorS2_
mov esi, dword ptr [esp + 060h]
lea edx, [esp + 04Ch]
push edx
push esi
mov ecx, offset unk_c1cd50
call near ptr _ZN7CSphere3SetEfRK7CVector
push 0FFh
push 0
push 0
lea eax, [esp + 058h]
push eax
push esi
mov ecx, offset unk_c1cd98
mov dword ptr ds:[unk_c1cd64], offset unk_c1cd68
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov edi, dword ptr [esp + 058h]
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 040h]
push edi
push edx
mov dword ptr ds:[unk_c1cd70], offset unk_c1cd98
mov word ptr ds:[unk_c1cd68], 1
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 048h]
fsub dword ptr [esp + 06Ch]
add esp, 4
mov byte ptr [esp + 064h], 0
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_6e2feb
fld dword ptr [esp + 03Ch]
sub esp, 8
fsub dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
jmp short loc_6e2ff3
loc_6e2feb:
mov dword ptr [esp + 014h], 0
loc_6e2ff3:
fld dword ptr [esp + 040h]
sub esp, 8
fsub dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_6e3049
fld dword ptr [esp + 040h]
sub esp, 8
fsub dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
jmp short loc_6e304b
loc_6e3049:
xor esi, esi
loc_6e304b:
fld dword ptr [esp + 03Ch]
sub esp, 8
fadd dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 078h
jge short loc_6e30a4
fld dword ptr [esp + 03Ch]
sub esp, 8
fadd dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 058h], eax
jmp short loc_6e30ac
loc_6e30a4:
mov dword ptr [esp + 058h], 078h
loc_6e30ac:
fld dword ptr [esp + 040h]
sub esp, 8
fadd dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 078h
jge short loc_6e3105
fld dword ptr [esp + 040h]
sub esp, 8
fadd dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
jmp short loc_6e310d
loc_6e3105:
mov dword ptr [esp + 010h], 078h
loc_6e310d:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_6e3121
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_6e312f
loc_6e3121:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_6e312f:
cmp esi, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], esi
jg near ptr loc_6e3252
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6e3140:
mov eax, dword ptr [esp + 014h]
cmp eax, dword ptr [esp + 058h]
mov dword ptr [esp + 060h], eax
jg near ptr loc_6e3241
xor ecx, ecx
test esi, esi
setle cl
dec ecx
and ecx, esi
and esi, 0Fh
shl esi, 4
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 01Ch], esi
jmp short loc_6e3174
loc_6e316c:
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 060h]
loc_6e3174:
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
cmp edx, 077h
jl short loc_6e3188
mov edx, 077h
loc_6e3188:
mov ecx, dword ptr [esp + 020h]
cmp ecx, 077h
jl short loc_6e3196
mov ecx, 077h
loc_6e3196:
imul ecx, ecx, 078h
and eax, 0Fh
add eax, esi
lea esi, [eax + eax*2]
mov eax, dword ptr [esp + 064h]
push eax
push ebx
push edi
add ecx, edx
lea ecx, [ecx*8 + _ZN6CWorld11ms_aSectorsE]
push offset unk_c1cd38
push ecx
mov ecx, ebp
lea esi, [esi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
call near ptr _ZN8CVehicle18BladeColSectorListER8CPtrListR9CColModelR7CMatrixsf
test al, al
je short loc_6e31ce
mov byte ptr [esp + 05Ch], 1
loc_6e31ce:
mov edx, dword ptr [esp + 064h]
push edx
push ebx
push edi
push offset unk_c1cd38
push esi
mov ecx, ebp
call near ptr _ZN8CVehicle18BladeColSectorListER8CPtrListR9CColModelR7CMatrixsf
test al, al
je short loc_6e31eb
mov byte ptr [esp + 05Ch], 1
loc_6e31eb:
push 0
push ebx
push edi
push offset unk_c1cd38
lea eax, [esi + 4]
push eax
mov ecx, ebp
call near ptr _ZN8CVehicle18BladeColSectorListER8CPtrListR9CColModelR7CMatrixsf
test al, al
je short loc_6e3208
mov byte ptr [esp + 05Ch], 1
loc_6e3208:
mov ecx, dword ptr [esp + 064h]
push ecx
push ebx
push edi
push offset unk_c1cd38
add esi, 8
push esi
mov ecx, ebp
call near ptr _ZN8CVehicle18BladeColSectorListER8CPtrListR9CColModelR7CMatrixsf
test al, al
je short loc_6e3228
mov byte ptr [esp + 05Ch], 1
loc_6e3228:
mov eax, dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 058h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 060h], eax
jle near ptr loc_6e316c
mov esi, dword ptr [esp + 018h]
loc_6e3241:
mov eax, dword ptr [esp + 010h]
inc esi
cmp esi, eax
mov dword ptr [esp + 018h], esi
jle near ptr loc_6e3140
loc_6e3252:
pop edi
xor eax, eax
pop esi
pop ebp
mov dword ptr ds:[unk_c1cd70], eax
mov word ptr ds:[unk_c1cd68], ax
mov dword ptr ds:[unk_c1cd64], eax
mov al, byte ptr [esp + 050h]
pop ebx
add esp, 038h
ret 01Ch
mov edi, edi
loc_6e3274:
dd offset loc_6e2ec0
dd offset loc_6e2ea8
dd offset loc_6e2e91
dd offset loc_6e2ed4
dd offset loc_6e2e91
dd offset loc_6e2ea8
dd offset loc_6e2ec0
.text ends
end
