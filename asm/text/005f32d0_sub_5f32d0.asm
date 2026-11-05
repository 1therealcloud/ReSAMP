.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CSurfaceData__IsSWater:near
extern CVector__Scale_0:near
extern CVector__Scale_1:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _vectorOpDiv:near
extern _vectorOpPlus:near
extern g_surfaceInfos:byte
extern sub_5f7f10:near
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c20:byte
extern unk_858ca0:byte
extern unk_858fcc:byte
extern unk_86c6ac:byte
public sub_5f32d0
public loc_5f32e5
public loc_5f3447
public loc_5f345b
public loc_5f3493
public loc_5f34ae
public loc_5f3576
public loc_5f357d
public loc_5f357f
.text segment byte public use32 'CODE'
sub_5f32d0:
sub esp, 030h
push esi
mov esi, dword ptr [esp + 038h]
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5f32e5
lea eax, [esi + 4]
loc_5f32e5:
mov edx, dword ptr [eax]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
add ecx, 010h
mov dword ptr [esp + 018h], eax
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 4], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 8], eax
test dword ptr [edx + 01Ch], 0400000h
mov dword ptr [esp + 0Ch], ecx
jne near ptr loc_5f357f
movzx eax, byte ptr [esi + 0BAh]
push eax
mov ecx, offset g_surfaceInfos
call near ptr CSurfaceData__IsSWater
test al, al
jne near ptr loc_5f3576
mov ecx, dword ptr [esp + 040h]
fld dword ptr [ecx + 8]
fcomp dword ptr ds:[unk_86c6ac]
fnstsw ax
test ah, 041h
jne near ptr loc_5f3493
fld dword ptr [ecx + 8]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 041h
je near ptr loc_5f357f
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 014h]
mov esi, dword ptr [edx + 02Ch]
mov eax, dword ptr [esi + 8]
fld dword ptr [eax + 0Ch]
fmul dword ptr [ecx + 8]
fsubr dword ptr [eax + 8]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 038h]
fld dword ptr [ecx + 8]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne near ptr loc_5f345b
fld dword ptr [ecx]
push edi
mov edi, dword ptr [esp + 03Ch]
fchs
fstp dword ptr [esp + 8]
push edi
fld dword ptr [ecx + 4]
lea ecx, [esp + 0Ch]
fchs
mov dword ptr [esp + 014h], 0
fstp dword ptr [esp + 010h]
call near ptr _vectorOpDiv
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 0Ch]
push ecx
push edi
lea edx, [esp + 010h]
push edx
lea eax, [esp + 02Ch]
push eax
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 034h]
push ecx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 0Ch]
call near ptr _vectorOpPlus
fld dword ptr ds:[unk_858ca0]
fdiv dword ptr [esp + 03Ch]
pop edi
fld dword ptr ds:[unk_858b90]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5f3447
mov dword ptr [esp + 038h], 040800000h
fstp st(0)
mov edx, dword ptr [esp + 038h]
push edx
lea ecx, [esp + 8]
call near ptr CVector__Scale_1
jmp short loc_5f34ae
loc_5f3447:
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
push edx
lea ecx, [esp + 8]
call near ptr CVector__Scale_1
jmp short loc_5f34ae
loc_5f345b:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [esp + 038h]
push ecx
push edx
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 034h]
push ecx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea edx, [esp + 024h]
push edx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 8]
call near ptr _vectorOpPlus
jmp short loc_5f34ae
loc_5f3493:
push esi
call near ptr sub_5f7f10
add esp, 4
test al, al
jne short loc_5f34ae
fld dword ptr [esp + 018h]
fsub dword ptr ds:[unk_858fcc]
fstp dword ptr [esp + 018h]
loc_5f34ae:
fld dword ptr [esp + 010h]
push 0
fadd dword ptr [esp + 8]
push 0
push 0
push 1
fstp dword ptr [esp + 02Ch]
push 0
fld dword ptr [esp + 028h]
push 0
fadd dword ptr [esp + 020h]
push 1
lea eax, [esp + 038h]
push eax
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
lea ecx, [esp + 030h]
fadd dword ptr [esp + 038h]
push ecx
fstp dword ptr [esp + 048h]
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je near ptr loc_5f357f
fld dword ptr [esp + 4]
push 0
fmul dword ptr ds:[unk_858b3c]
lea edx, [esp + 03Ch]
fld dword ptr [esp + 0Ch]
push edx
fmul dword ptr ds:[unk_858b3c]
mov byte ptr [esp + 040h], 0
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 010h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
push eax
push ecx
push edx
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
mov al, byte ptr [esp + 04Ch]
add esp, 014h
test al, al
fsubr dword ptr [esp + 0Ch]
je short loc_5f357d
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
jp short loc_5f357f
loc_5f3576:
mov al, 1
pop esi
add esp, 030h
ret
loc_5f357d:
fstp st(0)
loc_5f357f:
xor al, al
pop esi
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
