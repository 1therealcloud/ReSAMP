.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicSetGeometry:near
extern _RpGeometryCreate:near
extern _RpGeometryDestroy:near
extern _RpGeometryTriangleSetMaterial:near
extern _RpGeometryTriangleSetVertexIndices:near
extern _RpMaterialCreate:near
extern _RpMorphTargetCalcBoundingSphere:near
extern _Z13RwFrameCreatev:near
extern _Z14RpAtomicCreatev:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z17RpMaterialDestroyP10RpMaterial:near
extern _Z18RwFrameSetIdentityP7RwFrame:near
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern _ZN18CCustomRoadsignMgr21CreateRoadsignTextureEPci:near
extern fMinusOne:byte
extern fZero:byte
extern unk_858b18:byte
extern unk_858b8c:byte
extern unk_858ef0:byte
extern unk_858f40:byte
extern unk_8725a0:byte
public _ZN18CCustomRoadsignMgr21CreateRoadsignAtomicAEffiPcS0_S0_S0_ih
public loc_6fedf0
public loc_6fee23
public loc_6fee34
public loc_6fee39
public loc_6fee43
public loc_6feeb4
public loc_6feed4
public loc_6feee5
public loc_6feef5
public loc_6fef06
public loc_6fef16
public loc_6fef18
public loc_6fef29
public loc_6fef39
public loc_6fef90
public loc_6fefe5
public loc_6feff1
public loc_6feff9
public loc_6ff007
public loc_6ff015
public loc_6ff02f
public loc_6ff03d
public loc_6ff046
public loc_6ff054
public loc_6ff060
public loc_6ff0b8
public loc_6ff0d0
public loc_6ff0ed
public loc_6ff100
public loc_6ff145
public loc_6ff150
public loc_6ff1c4
public loc_6ff205
public loc_6ff216
public loc_6ff233
public loc_6ff242
public loc_6ff253
public loc_6ff276
public loc_6ff2a4
public loc_6ff2b4
.text segment byte public use32 'CODE'
_ZN18CCustomRoadsignMgr21CreateRoadsignAtomicAEffiPcS0_S0_S0_ih:
sub esp, 03Ch
mov ecx, dword ptr [esp + 050h]
mov eax, dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 054h]
push ebx
mov ebx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 024h], ecx
push ebp
xor ecx, ecx
push esi
xor esi, esi
mov dword ptr [esp + 01Ch], ecx
push edi
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esp + 068h]
mov dword ptr [esp + 024h], ecx
xor edi, edi
cmp ebx, esi
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 01Ch], esi
mov dword ptr [esp + 028h], ecx
jle near ptr loc_6feeb4
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6fedf0:
call near ptr _RpMaterialCreate
mov ebp, eax
cmp ebp, esi
je near ptr loc_6feef5
movzx eax, byte ptr [esp + 070h]
dec eax
mov byte ptr [esp + 05Fh], 0FFh
je short loc_6fee34
dec eax
je short loc_6fee23
dec eax
mov byte ptr [esp + 05Ch], 0FFh
je short loc_6fee39
mov byte ptr [esp + 05Dh], 0FFh
mov byte ptr [esp + 05Eh], 0FFh
jmp short loc_6fee43
loc_6fee23:
mov byte ptr [esp + 05Ch], 080h
mov byte ptr [esp + 05Dh], 080h
mov byte ptr [esp + 05Eh], 080h
jmp short loc_6fee43
loc_6fee34:
mov byte ptr [esp + 05Ch], 0
loc_6fee39:
mov byte ptr [esp + 05Dh], 0
mov byte ptr [esp + 05Eh], 0
loc_6fee43:
mov eax, dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + edi*4 + 02Ch]
mov edx, dword ptr [esp + 05Ch]
push eax
push ecx
mov dword ptr [ebp + 4], edx
call near ptr _ZN18CCustomRoadsignMgr21CreateRoadsignTextureEPci
mov esi, eax
add esp, 8
test esi, esi
je near ptr loc_6fef16
push esi
push ebp
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
push esi
call near ptr _Z16RwTextureDestroyP9RwTexture
mov dword ptr [esp + 01Ch], 03E99999Ah
mov eax, dword ptr [esp + 01Ch]
lea edx, [ebp + 0Ch]
mov dword ptr [edx], eax
add esp, 0Ch
mov dword ptr [esp + 014h], 03E99999Ah
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + edi*4 + 01Ch], ebp
mov dword ptr [esp + 018h], 03F333333h
mov eax, dword ptr [esp + 018h]
inc edi
mov dword ptr [edx + 4], ecx
xor esi, esi
cmp edi, ebx
mov dword ptr [edx + 8], eax
jl near ptr loc_6fedf0
loc_6feeb4:
push 04Eh
lea ecx, [ebx + ebx*1]
push ecx
lea edx, [ebx*4]
push edx
call near ptr _RpGeometryCreate
mov ebp, eax
add esp, 0Ch
cmp ebp, esi
mov dword ptr [esp + 060h], ebp
jne short loc_6fef39
loc_6feed4:
mov eax, dword ptr [esp + esi*4 + 01Ch]
test eax, eax
je short loc_6feee5
push eax
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
loc_6feee5:
inc esi
cmp esi, 4
jl short loc_6feed4
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret
loc_6feef5:
mov eax, dword ptr [esp + esi*4 + 01Ch]
test eax, eax
je short loc_6fef06
push eax
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
loc_6fef06:
inc esi
cmp esi, 4
jl short loc_6feef5
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret
loc_6fef16:
xor esi, esi
loc_6fef18:
mov eax, dword ptr [esp + esi*4 + 01Ch]
test eax, eax
je short loc_6fef29
push eax
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
loc_6fef29:
inc esi
cmp esi, 4
jl short loc_6fef18
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret
loc_6fef39:
fild dword ptr [esp + 058h]
mov eax, dword ptr [ebp + 05Ch]
mov dword ptr [esp + 068h], eax
mov eax, dword ptr [eax + 014h]
fdivr dword ptr [esp + 054h]
xor ecx, ecx
cmp ebx, esi
mov dword ptr [esp + 064h], eax
fst dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858ef0]
fstp dword ptr [esp + 014h]
db 0Fh,08Eh,051h,01h,00h,00h ; jle 0x6ff0b8
fld dword ptr [esp + 014h]
lea edi, [ebx - 1]
fmul dword ptr ds:[fZero]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[fZero]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858f40]
jmp short loc_6fef90
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6fef90:
mov edx, dword ptr [esp + 064h]
fld st(1)
lea eax, [ecx + ecx*2]
shl eax, 4
add eax, edx
cmp edi, 3
fstp dword ptr [eax]
mov edx, dword ptr [esp + 050h]
fld st(2)
fstp dword ptr [eax + 4]
mov dword ptr [eax + 0Ch], edx
fld st(2)
mov dword ptr [eax + 018h], edx
mov edx, dword ptr [esp + 014h]
fstp dword ptr [eax + 010h]
fld st(1)
mov dword ptr [eax + 8], esi
fstp dword ptr [eax + 024h]
mov dword ptr [eax + 014h], esi
fld dword ptr ds:[fZero]
mov dword ptr [eax + 01Ch], edx
mov dword ptr [eax + 020h], esi
mov dword ptr [eax + 028h], edx
mov dword ptr [eax + 02Ch], esi
db 0Fh,087h,082h,00h,00h,00h ; ja 0x6ff060
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x6ff2a4]
dd offset loc_6ff2a4
loc_6fefe5:
cmp ecx, 3
db 077h,076h ; ja 0x6ff060
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6ff2b4]
dd offset loc_6ff2b4
loc_6feff1:
fstp st(0)
fld dword ptr [esp + 05Ch]
jmp short loc_6ff060
loc_6feff9:
fstp st(0)
fld dword ptr [esp + 05Ch]
fmul dword ptr ds:[fZero]
jmp short loc_6ff060
loc_6ff007:
fstp st(0)
fld dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858b18]
jmp short loc_6ff060
loc_6ff015:
mov edx, ecx
sub edx, esi
je short loc_6ff02f
dec edx
je short loc_6ff054
dec edx
jne short loc_6ff060
fstp st(0)
fld dword ptr [esp + 05Ch]
fmul qword ptr ds:[unk_8725a0]
jmp short loc_6ff060
loc_6ff02f:
fstp st(0)
fld dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858b8c]
jmp short loc_6ff060
loc_6ff03d:
mov edx, ecx
sub edx, esi
je short loc_6feff9
dec edx
jne short loc_6ff060
loc_6ff046:
fstp st(0)
fld dword ptr [esp + 05Ch]
fmul dword ptr ds:[fMinusOne]
jmp short loc_6ff060
loc_6ff054:
fstp st(0)
fld dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858f40]
loc_6ff060:
fld st(2)
inc ecx
cmp ecx, ebx
fadd st(0), st(2)
mov dword ptr [eax + 8], esi
mov dword ptr [eax + 014h], esi
fstp dword ptr [eax]
fld st(3)
mov dword ptr [eax + 020h], esi
fadd st(0), st(1)
mov dword ptr [eax + 02Ch], esi
fstp dword ptr [eax + 4]
fld st(1)
fadd dword ptr [esp + 050h]
fstp dword ptr [eax + 0Ch]
fld st(3)
fadd st(0), st(1)
fstp dword ptr [eax + 010h]
fld st(1)
fadd dword ptr [esp + 050h]
fstp dword ptr [eax + 018h]
fld dword ptr [esp + 014h]
fadd st(0), st(1)
fstp dword ptr [eax + 01Ch]
fld st(2)
fadd st(0), st(2)
fstp dword ptr [eax + 024h]
fadd dword ptr [esp + 014h]
fstp dword ptr [eax + 028h]
db 0Fh,08Ch,0DEh,0FEh,0FFh,0FFh ; jl 0x6fef90
fstp st(0)
fstp st(0)
fstp st(0)
loc_6ff0b8:
cmp ebx, esi
mov eax, dword ptr [ebp + 034h]
jle short loc_6ff0ed
add eax, 8
mov edx, ebx
mov ecx, 03F800000h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6ff0d0:
mov dword ptr [eax - 8], esi
mov dword ptr [eax - 4], ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], esi
mov dword ptr [eax + 010h], esi
mov dword ptr [eax + 014h], esi
add eax, 020h
dec edx
jne short loc_6ff0d0
loc_6ff0ed:
cmp ebx, esi
mov eax, dword ptr [ebp + 030h]
jle short loc_6ff145
inc eax
mov ecx, ebx
jmp short loc_6ff100
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6ff100:
mov byte ptr [eax + 1], 0FFh
mov byte ptr [eax], 0FFh
mov byte ptr [eax - 1], 0FFh
mov byte ptr [eax + 2], 0FFh
mov byte ptr [eax + 5], 0FFh
mov byte ptr [eax + 4], 0FFh
mov byte ptr [eax + 3], 0FFh
mov byte ptr [eax + 6], 0FFh
mov byte ptr [eax + 9], 0FFh
mov byte ptr [eax + 8], 0FFh
mov byte ptr [eax + 7], 0FFh
mov byte ptr [eax + 0Ah], 0FFh
mov byte ptr [eax + 0Dh], 0FFh
mov byte ptr [eax + 0Ch], 0FFh
mov byte ptr [eax + 0Bh], 0FFh
mov byte ptr [eax + 0Eh], 0FFh
add eax, 010h
dec ecx
jne short loc_6ff100
loc_6ff145:
mov eax, dword ptr [ebp + 02Ch]
xor edi, edi
cmp ebx, esi
jle short loc_6ff1c4
mov ebp, eax
loc_6ff150:
mov ecx, dword ptr [esp + 060h]
lea esi, [edi*4]
lea eax, [esi + 2]
push eax
lea eax, [esi + 1]
push eax
push esi
push ebp
push ecx
call near ptr _RpGeometryTriangleSetVertexIndices
mov ebx, dword ptr [esp + edi*4 + 030h]
mov edx, dword ptr [esp + 074h]
push ebx
push ebp
push edx
call near ptr _RpGeometryTriangleSetMaterial
lea eax, [esi + 3]
push eax
lea eax, [esi + 2]
push eax
push esi
mov esi, dword ptr [esp + 08Ch]
lea ecx, [ebp + 8]
push ecx
push esi
call near ptr _RpGeometryTriangleSetVertexIndices
push ebx
lea eax, [ebp + 8]
push eax
push esi
call near ptr _RpGeometryTriangleSetMaterial
add esp, 040h
push ebx
call near ptr _Z17RpMaterialDestroyP10RpMaterial
mov eax, dword ptr [esp + 05Ch]
add esp, 4
mov dword ptr [esp + edi*4 + 01Ch], 0
inc edi
add ebp, 010h
cmp edi, eax
jl short loc_6ff150
mov ebp, esi
xor esi, esi
loc_6ff1c4:
mov edi, dword ptr [esp + 068h]
lea ecx, [esp + 03Ch]
push ecx
push edi
call near ptr _RpMorphTargetCalcBoundingSphere
mov edx, dword ptr [esp + 044h]
add edi, 4
mov dword ptr [edi], edx
mov eax, dword ptr [esp + 048h]
mov dword ptr [edi + 4], eax
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [edi + 8], ecx
mov edx, dword ptr [esp + 050h]
push ebp
mov dword ptr [edi + 0Ch], edx
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 0Ch
call near ptr _Z14RpAtomicCreatev
mov edi, eax
cmp edi, esi
jne short loc_6ff233
loc_6ff205:
mov eax, dword ptr [esp + esi*4 + 01Ch]
test eax, eax
je short loc_6ff216
push eax
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
loc_6ff216:
inc esi
cmp esi, 4
jl short loc_6ff205
mov eax, dword ptr [esp + 060h]
push eax
call near ptr _RpGeometryDestroy
add esp, 4
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret
loc_6ff233:
push esi
push ebp
push edi
call near ptr _RpAtomicSetGeometry
add esp, 0Ch
test eax, eax
jne short loc_6ff276
loc_6ff242:
mov eax, dword ptr [esp + esi*4 + 01Ch]
test eax, eax
je short loc_6ff253
push eax
call near ptr _Z17RpMaterialDestroyP10RpMaterial
add esp, 4
loc_6ff253:
inc esi
cmp esi, 4
jl short loc_6ff242
mov ecx, dword ptr [esp + 060h]
push ecx
call near ptr _RpGeometryDestroy
push edi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 8
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret
loc_6ff276:
push ebp
call near ptr _RpGeometryDestroy
mov byte ptr [edi + 2], 4
call near ptr _Z13RwFrameCreatev
mov esi, eax
push esi
call near ptr _Z18RwFrameSetIdentityP7RwFrame
push esi
push edi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
add esp, 010h
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6ff2a4:
dd offset loc_6ff054
dd offset loc_6ff03d
dd offset loc_6ff015
dd offset loc_6fefe5
loc_6ff2b4:
dd offset loc_6feff1
dd offset loc_6feff9
dd offset loc_6ff046
dd offset loc_6ff007
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
