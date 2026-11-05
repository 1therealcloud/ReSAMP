.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _ZN12RenderBuffer11StopStoringEv:near
extern _ZN12RenderBuffer12StartStoringEiiPPtPP18RxObjSpace3DVertex:near
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern unk_859934:byte
public sub_709cf0
public loc_709d98
public loc_709dcf
public loc_709e06
public loc_709e3d
public loc_709e74
public loc_709f32
public loc_709f45
public loc_709f7d
public loc_709f90
public loc_709fc8
public loc_709fdb
public loc_709ff6
public loc_70a014
public loc_70a02e
.text segment byte public use32 'CODE'
sub_709cf0:
sub esp, 05Ch
push esi
mov esi, eax
lea eax, [edi + 058h]
push eax
push 3
lea ecx, [esp + 044h]
push ebx
push ecx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov edx, edi
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 020h], ecx
fld dword ptr [esp + 020h]
fmul dword ptr [esi + 4]
mov dword ptr [esp + 024h], edx
fld dword ptr [esp + 024h]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr [esi + 8]
add esp, 010h
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esi]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je near ptr loc_70a02e
lea eax, [edi + 0Ch]
push eax
push 3
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 024h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
add esp, 010h
fnstsw ax
test ah, 5
jp short loc_709d98
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_709d98
fld dword ptr [esp + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_70a02e
loc_709d98:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_709dcf
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_709dcf
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_70a02e
loc_709dcf:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_709e06
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_709e06
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je near ptr loc_70a02e
loc_709e06:
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_709e3d
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_709e3d
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_70a02e
loc_709e3d:
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_709e74
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_709e74
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je near ptr loc_70a02e
loc_709e74:
lea eax, [esp + 4]
push eax
lea ecx, [esp + 0Ch]
push ecx
push 3
push 3
call near ptr _ZN12RenderBuffer12StartStoringEiiPPtPP18RxObjSpace3DVertex
fld dword ptr [esp + 04Ch]
mov esi, dword ptr [esp + 014h]
fstp dword ptr [esi]
mov edx, dword ptr [esp + 050h]
mov dword ptr [esi + 4], edx
fld dword ptr [esp + 054h]
fadd dword ptr ds:[unk_859934]
add esp, 010h
fstp dword ptr [esi + 8]
mov eax, dword ptr [esp + 048h]
mov dword ptr [esi + 024h], eax
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [esi + 028h], ecx
fld dword ptr [esp + 050h]
fadd dword ptr ds:[unk_859934]
fstp dword ptr [esi + 02Ch]
mov edx, dword ptr [esp + 054h]
mov dword ptr [esi + 048h], edx
mov eax, dword ptr [esp + 058h]
mov dword ptr [esi + 04Ch], eax
fld dword ptr [esp + 05Ch]
fadd dword ptr ds:[unk_859934]
fstp dword ptr [esi + 050h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esi + 01Ch], ecx
mov edx, dword ptr [esp + 024h]
mov dword ptr [esi + 040h], edx
mov eax, dword ptr [esp + 030h]
mov dword ptr [esi + 064h], eax
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 020h], ecx
mov edx, dword ptr [esp + 028h]
mov dword ptr [esi + 044h], edx
mov eax, dword ptr [esp + 034h]
mov dword ptr [esi + 068h], eax
mov eax, dword ptr [edi + 050h]
test eax, eax
je near ptr loc_709ff6
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
fsubr dword ptr ds:[fOne]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_709f32
xor al, al
jmp short loc_709f45
loc_709f32:
movzx ecx, byte ptr [edi + 04Ch]
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
fmul st(0), st(1)
call near ptr __ftol2
loc_709f45:
movzx eax, al
fstp st(0)
mov edx, eax
shl edx, 8
or edx, eax
shl edx, 8
or edx, eax
shl edx, 8
or edx, eax
mov dword ptr [esi + 018h], edx
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fsubr dword ptr ds:[fOne]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_709f7d
xor al, al
jmp short loc_709f90
loc_709f7d:
movzx eax, byte ptr [edi + 04Ch]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul st(0), st(1)
call near ptr __ftol2
loc_709f90:
movzx eax, al
fstp st(0)
mov ecx, eax
shl ecx, 8
or ecx, eax
shl ecx, 8
or ecx, eax
shl ecx, 8
or ecx, eax
mov dword ptr [esi + 03Ch], ecx
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
fsubr dword ptr ds:[fOne]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_709fc8
xor al, al
jmp short loc_709fdb
loc_709fc8:
movzx edx, byte ptr [edi + 04Ch]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
fmul st(0), st(1)
call near ptr __ftol2
loc_709fdb:
movzx eax, al
fstp st(0)
mov ecx, eax
shl ecx, 8
or ecx, eax
shl ecx, 8
or ecx, eax
shl ecx, 8
or ecx, eax
mov dword ptr [esi + 060h], ecx
jmp short loc_70a014
loc_709ff6:
movzx ecx, byte ptr [edi + 04Ch]
mov eax, ecx
shl eax, 8
or eax, ecx
shl eax, 8
or eax, ecx
shl eax, 8
or eax, ecx
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi + 060h], eax
loc_70a014:
mov eax, dword ptr [esp + 8]
mov word ptr [eax], 0
mov word ptr [eax + 2], 1
mov word ptr [eax + 4], 2
call near ptr _ZN12RenderBuffer11StopStoringEv
loc_70a02e:
mov eax, ebx
pop esi
add esp, 05Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
