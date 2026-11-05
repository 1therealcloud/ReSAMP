.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN8CShadows20CastShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchPhi:near
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_c4a034:byte
extern unk_c4a03c:byte
extern unk_c4a048:byte
extern unk_c4a04c:byte
extern unk_c4a050:byte
extern unk_c4a054:byte
extern unk_c4a058:byte
extern unk_c4a05c:byte
extern unk_c4a06d:byte
public _ZN8CShadows28GeneratePolysForStaticShadowEs
public loc_70b7fb
public loc_70b807
public loc_70b84d
public loc_70b84f
public loc_70b89c
public loc_70b8a0
public loc_70b8e8
public loc_70b8ec
public loc_70b900
public loc_70b90e
public loc_70b920
public loc_70b944
public loc_70b958
public loc_70b966
public loc_70b9e2
public loc_70b9f3
.text segment byte public use32 'CODE'
_ZN8CShadows28GeneratePolysForStaticShadowEs:
sub esp, 02Ch
push ebx
push ebp
push esi
movsx esi, word ptr [esp + 03Ch]
shl esi, 6
lea eax, [esi + unk_c4a03c]
mov ecx, dword ptr [eax]
fld dword ptr [esi + unk_c4a050]
mov edx, dword ptr [eax + 4]
fabs
fld dword ptr [esi + unk_c4a048]
mov dword ptr [esp + 02Ch], ecx
fabs
mov eax, dword ptr [eax + 8]
fxch st(1)
mov dword ptr [esp + 030h], edx
fxch st(1)
push edi
faddp st(1), st(0)
fld dword ptr [esi + unk_c4a054]
sub esp, 8
fabs
mov dword ptr [esp + 040h], eax
fld dword ptr [esi + unk_c4a04c]
fabs
fxch st(1)
fxch st(1)
faddp st(1), st(0)
fld dword ptr [esp + 038h]
fsub st(0), st(2)
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 038h]
fadd st(0), st(2)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 03Ch]
fsub st(0), st(1)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 03Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 048h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_70b7fb
fld dword ptr [esp + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, eax
mov dword ptr [esp + 010h], edi
jmp short loc_70b807
loc_70b7fb:
mov dword ptr [esp + 010h], 0
mov edi, dword ptr [esp + 010h]
loc_70b807:
fld dword ptr [esp + 020h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 048h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_70b84d
fld dword ptr [esp + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, eax
jmp short loc_70b84f
loc_70b84d:
xor ebx, ebx
loc_70b84f:
fld dword ptr [esp + 01Ch]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 048h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, 077h
cmp eax, ebp
jge short loc_70b89c
fld dword ptr [esp + 040h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 040h], eax
jmp short loc_70b8a0
loc_70b89c:
mov dword ptr [esp + 040h], ebp
loc_70b8a0:
fld dword ptr [esp + 018h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, ebp
jge short loc_70b8e8
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
jmp short loc_70b8ec
loc_70b8e8:
mov dword ptr [esp + 014h], ebp
loc_70b8ec:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_70b900
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_70b90e
loc_70b900:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_70b90e:
cmp ebx, dword ptr [esp + 014h]
mov eax, ebx
mov dword ptr [esp + 028h], eax
jg near ptr loc_70b9f3
mov edi, edi
loc_70b920:
cmp edi, dword ptr [esp + 040h]
jg near ptr loc_70b9e2
xor ecx, ecx
test eax, eax
setle cl
lea ebx, [esi + unk_c4a06d]
lea ebp, [esi + unk_c4a034]
dec ecx
and ecx, eax
mov dword ptr [esp + 02Ch], ecx
loc_70b944:
xor ecx, ecx
test edi, edi
setle cl
dec ecx
and ecx, edi
cmp ecx, 077h
jl short loc_70b958
mov ecx, 077h
loc_70b958:
mov eax, dword ptr [esp + 02Ch]
cmp eax, 077h
jl short loc_70b966
mov eax, 077h
loc_70b966:
mov edx, dword ptr [esi + unk_c4a05c]
imul eax, eax, 078h
push 0
push ebx
push ebp
push edx
mov edx, dword ptr [esi + unk_c4a058]
push edx
mov edx, dword ptr [esi + unk_c4a054]
push 0
push 0
push 0
push 0
push edx
mov edx, dword ptr [esi + unk_c4a050]
push edx
mov edx, dword ptr [esi + unk_c4a04c]
push edx
mov edx, dword ptr [esi + unk_c4a048]
push edx
lea edx, [esp + 064h]
push edx
mov edx, dword ptr [esp + 050h]
push edx
mov edx, dword ptr [esp + 058h]
push edx
mov edx, dword ptr [esp + 060h]
push edx
mov edx, dword ptr [esp + 068h]
add eax, ecx
push edx
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr _ZN8CShadows20CastShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchPhi
mov eax, dword ptr [esp + 08Ch]
add esp, 04Ch
inc edi
cmp edi, eax
jle near ptr loc_70b944
mov eax, dword ptr [esp + 028h]
mov edi, dword ptr [esp + 010h]
loc_70b9e2:
mov ecx, dword ptr [esp + 014h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 028h], eax
jle near ptr loc_70b920
loc_70b9f3:
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
