.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats14StatTypesFloatE:byte
extern _ZN6CStats20CheckForStatsMessageEb:near
extern __ftol2:near
extern fZero:byte
extern unk_b78e20:byte
extern unk_b790b4:byte
public _ZN6CStats13DecrementStatEtf
public loc_559feb
public loc_559ff4
public loc_55a031
public loc_55a03e
public loc_55a066
public loc_55a06b
.text segment byte public use32 'CODE'
_ZN6CStats13DecrementStatEtf:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_55a06b
push ebx
mov bx, word ptr [esp + 8]
cmp bx, 052h
jae short loc_559ff4
movzx ecx, bx
fld dword ptr [ecx*4 + _ZN6CStats14StatTypesFloatE]
fsub dword ptr [esp + 0Ch]
fcom dword ptr ds:[fZero]
fst dword ptr [ecx*4 + _ZN6CStats14StatTypesFloatE]
fnstsw ax
test ah, 041h
je short loc_559feb
fstp st(0)
fld dword ptr ds:[fZero]
loc_559feb:
fstp dword ptr [ecx*4 + _ZN6CStats14StatTypesFloatE]
jmp short loc_55a03e
loc_559ff4:
fld dword ptr [esp + 0Ch]
push esi
movzx esi, bx
call near ptr __ftol2
mov ecx, dword ptr [esi*4 + unk_b78e20]
movsx eax, ax
sub ecx, eax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esi*4 + unk_b78e20], ecx
fild dword ptr [esp + 010h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_55a031
fstp st(0)
fld dword ptr ds:[fZero]
loc_55a031:
call near ptr __ftol2
mov dword ptr [esi*4 + unk_b78e20], eax
pop esi
loc_55a03e:
cmp bl, 0A5h
pop ebx
jne short loc_55a066
fild dword ptr ds:[unk_b790b4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_55a066
push 041B80000h
push 015h
call near ptr _ZN6CStats13DecrementStatEtf
add esp, 8
loc_55a066:
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55a06b:
ret
db 090h,090h,090h,090h
.text ends
end
