.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtQuatConvertFromMatrix:near
extern _RtQuatRotate:near
extern _RtQuatTransformVectors:near
extern _RwV3dNormalize:near
extern _RwV3dTransformPoint:near
extern _Z11RwV3dLengthPK5RwV3d:near
extern _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag:near
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern __CIacos:near
extern _radToDeg:byte
extern dummy_616CB0:near
extern fOne:byte
extern fZero:byte
extern sub_616cd0:near
extern sub_617650:near
extern unk_858c14:byte
extern unk_86d2c8:byte
extern unk_8d2bd2:byte
public sub_6178b0
public loc_6178df
public loc_6178e1
public loc_617929
public loc_617940
public loc_617956
public loc_617970
public loc_617b18
public loc_617b21
public loc_617b95
public loc_617bd9
public loc_617be7
public loc_617bea
public loc_617bf0
public loc_617bfc
.text segment byte public use32 'CODE'
sub_6178b0:
sub esp, 07Ch
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
mov ebp, dword ptr [eax]
mov al, byte ptr [esi + 054h]
test al, al
push edi
je near ptr loc_617956
mov ecx, dword ptr [esi + 030h]
test ecx, ecx
je short loc_617940
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_6178df
mov edi, dword ptr [eax + 4]
add edi, 010h
jmp short loc_6178e1
loc_6178df:
xor edi, edi
loc_6178e1:
mov eax, dword ptr [esi + 034h]
cmp eax, -1
je short loc_617929
push 0
push eax
lea ebx, [esi + 048h]
push ebx
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
test edi, edi
je short loc_617956
push edi
lea ecx, [esi + 038h]
push ecx
lea edx, [esp + 044h]
push edx
call near ptr _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag
fld dword ptr [esp + 048h]
fadd dword ptr [ebx]
add esp, 0Ch
fstp dword ptr [ebx]
fld dword ptr [esp + 040h]
fadd dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
fld dword ptr [esp + 044h]
fadd dword ptr [esi + 050h]
fstp dword ptr [esi + 050h]
jmp short loc_617956
loc_617929:
test edi, edi
je short loc_617956
push edi
lea eax, [esi + 038h]
push eax
lea ecx, [esi + 048h]
push ecx
call near ptr _RwV3dTransformPoint
add esp, 0Ch
jmp short loc_617956
loc_617940:
lea edx, [esi + 038h]
mov ecx, dword ptr [edx]
lea eax, [esi + 048h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
loc_617956:
mov eax, dword ptr [esi + 0Ch]
xor ebx, ebx
test eax, eax
jle near ptr loc_617bfc
lea eax, [ebp + 06Ch]
mov dword ptr [esp + 014h], eax
add ebp, 03Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_617970:
mov ecx, dword ptr [esi + 010h]
mov edi, dword ptr [ecx + ebx*4]
lea edx, [edi + 06Ch]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [eax]
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 044h], eax
push ebp
lea eax, [esi + 020h]
mov dword ptr [esp + 040h], ecx
push eax
lea ecx, [esp + 050h]
push ecx
mov dword ptr [esp + 04Ch], edx
call near ptr _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 048h]
lea edx, [esp + 030h]
fld dword ptr [esp + 058h]
push edx
fadd dword ptr [esp + 050h]
fld dword ptr [esp + 060h]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 054h]
fxch st(1)
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 034h]
fsub dword ptr [esp + 044h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 054h]
fsub dword ptr [esp + 048h]
fstp dword ptr [esp + 03Ch]
call near ptr _Z11RwV3dLengthPK5RwV3d
fcomp dword ptr ds:[unk_858c14]
add esp, 010h
fnstsw ax
test ah, 041h
jne near ptr loc_617bf0
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 028h]
push ecx
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esi + 048h]
lea edx, [esp + 020h]
fsub dword ptr [esp + 038h]
push edx
fstp dword ptr [esp + 024h]
fld dword ptr [esi + 04Ch]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 028h]
fld dword ptr [esi + 050h]
fsub dword ptr [esp + 044h]
fstp dword ptr [esp + 02Ch]
call near ptr _Z11RwV3dLengthPK5RwV3d
fcomp dword ptr ds:[unk_858c14]
add esp, 0Ch
fnstsw ax
test ah, 041h
jne near ptr loc_617bf0
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esp + 024h]
add esp, 8
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_86d2c8]
fnstsw ax
test ah, 5
jp near ptr loc_617bf0
mov ecx, edi
call near ptr dummy_616CB0
fld dword ptr [esp + 010h]
call near ptr __CIacos
fst dword ptr [esp + 010h]
fmulp st(1), st(0)
mov eax, dword ptr [edi + 02Ch]
test eax, eax
fmul dword ptr [esi + 044h]
fmul dword ptr ds:[_radToDeg]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 02Ch]
fsubp st(1), st(0)
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 024h]
fsubp st(1), st(0)
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 028h]
fsubp st(1), st(0)
fstp dword ptr [esp + 05Ch]
je short loc_617b18
add eax, 03Ch
push eax
lea edx, [esp + 070h]
push edx
jmp short loc_617b21
loc_617b18:
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 070h]
push ecx
loc_617b21:
call near ptr _RtQuatConvertFromMatrix
fld dword ptr [esp + 078h]
fmul dword ptr [esp + 078h]
add esp, 8
fld dword ptr [esp + 06Ch]
fmul dword ptr [esp + 06Ch]
faddp st(1), st(0)
fld dword ptr [esp + 074h]
fmul dword ptr [esp + 074h]
faddp st(1), st(0)
fld dword ptr [esp + 078h]
fmul dword ptr [esp + 078h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_617b95
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 078h]
fmul st(0), st(1)
fstp dword ptr [esp + 088h]
fchs
fld dword ptr [esp + 06Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 07Ch]
fld dword ptr [esp + 070h]
fmul st(0), st(1)
fstp dword ptr [esp + 080h]
fld dword ptr [esp + 074h]
fmul st(0), st(1)
fstp dword ptr [esp + 084h]
loc_617b95:
lea edx, [esp + 07Ch]
fstp st(0)
push edx
push 1
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 06Ch]
push ecx
call near ptr _RtQuatTransformVectors
mov edx, dword ptr [esp + 020h]
push 2
push edx
lea eax, [esp + 078h]
push eax
lea ecx, [edi + 010h]
push ecx
call near ptr _RtQuatRotate
mov al, byte ptr ds:[unk_8d2bd2]
add esp, 020h
test al, al
je short loc_617bd9
mov edx, dword ptr [esi + 018h]
push edx
mov ecx, edi
call near ptr sub_617650
loc_617bd9:
mov eax, dword ptr [edi + 02Ch]
test eax, eax
mov ecx, edi
je short loc_617be7
add eax, 03Ch
jmp short loc_617bea
loc_617be7:
mov eax, dword ptr [esi + 014h]
loc_617bea:
push eax
call near ptr sub_616cd0
loc_617bf0:
mov eax, dword ptr [esi + 0Ch]
inc ebx
cmp ebx, eax
jl near ptr loc_617970
loc_617bfc:
pop edi
pop esi
pop ebp
pop ebx
add esp, 07Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
