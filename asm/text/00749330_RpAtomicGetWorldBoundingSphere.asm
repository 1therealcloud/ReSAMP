.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwFrameDirty:near
extern _RwV3dTransformPoint:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic:near
extern __rwSqrt:near
public _RpAtomicGetWorldBoundingSphere
public loc_74934a
public loc_749361
public loc_749404
public loc_749408
public loc_74941b
public loc_749438
public loc_749440
public loc_749462
public loc_749470
.text segment byte public use32 'CODE'
_RpAtomicGetWorldBoundingSphere:
push ecx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov al, byte ptr [edi + 04Ch]
mov esi, dword ptr [edi + 4]
test al, 2
je short loc_74934a
push edi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_74934a:
push esi
call near ptr _RwFrameDirty
add esp, 4
test eax, eax
jne short loc_749361
test byte ptr [edi + 3], 1
je near ptr loc_749470
loc_749361:
push esi
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov esi, eax
lea eax, [edi + 01Ch]
push esi
lea ecx, [edi + 02Ch]
push eax
push ecx
call near ptr _RwV3dTransformPoint
mov edx, dword ptr [esi + 0Ch]
add esp, 010h
and edx, 3
cmp dl, 3
je near ptr loc_749462
fld dword ptr [esi + 4]
fld dword ptr [esi]
fld dword ptr [esi + 8]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esi + 014h]
fld dword ptr [esi + 010h]
fld dword ptr [esi + 018h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esi + 024h]
fld dword ptr [esi + 020h]
fld dword ptr [esi + 028h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 8]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 8]
fnstsw ax
and eax, 0100h
jne short loc_749404
fld dword ptr [esp + 010h]
jmp short loc_749408
loc_749404:
fld dword ptr [esp + 8]
loc_749408:
fld st(1)
fcompp
fnstsw ax
and eax, 0100h
jne short loc_74941b
fstp dword ptr [esp + 010h]
jmp short loc_749440
loc_74941b:
fstp st(0)
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 8]
fnstsw ax
and eax, 0100h
jne short loc_749438
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
jmp short loc_749440
loc_749438:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esp + 010h], ecx
loc_749440:
mov edx, dword ptr [esp + 010h]
push edx
call near ptr __rwSqrt
fmul dword ptr [edi + 028h]
mov al, byte ptr [edi + 3]
add esp, 4
and al, 0FEh
mov byte ptr [edi + 3], al
lea eax, [edi + 02Ch]
fstp dword ptr [edi + 038h]
pop edi
pop esi
pop ecx
ret
loc_749462:
mov eax, dword ptr [edi + 028h]
mov dword ptr [edi + 038h], eax
mov al, byte ptr [edi + 3]
and al, 0FEh
mov byte ptr [edi + 3], al
loc_749470:
lea eax, [edi + 02Ch]
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
