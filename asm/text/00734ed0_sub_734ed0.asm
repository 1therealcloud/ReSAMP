.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic:near
extern unk_8d60bc:byte
public sub_734ed0
public loc_734eec
public loc_734f08
public loc_734f24
public loc_734f31
public loc_734f48
public loc_734fab
.text segment byte public use32 'CODE'
sub_734ed0:
sub esp, 018h
push ebp
push esi
mov esi, dword ptr [esp + 024h]
test byte ptr [esi + 04Ch], 2
mov ebp, dword ptr [esi + 03Ch]
push edi
je short loc_734eec
push esi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_734eec:
mov al, byte ptr ds:[unk_8d60bc]
test al, al
mov al, byte ptr [esi + 04Ch]
lea edi, [esi + 01Ch]
je short loc_734f24
test al, 2
je short loc_734f08
push esi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_734f08:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
push eax
push 1
lea ecx, [esp + 024h]
push edi
push ecx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 014h
jmp short loc_734f48
loc_734f24:
test al, 2
je short loc_734f31
push esi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_734f31:
mov edx, dword ptr [ebp + 4]
add edx, 010h
push edx
push 1
lea eax, [esp + 020h]
push edi
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 010h
loc_734f48:
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 018h]
mov edx, ecx
mov eax, dword ptr [edx]
mov dword ptr [esp + 0Ch], eax
fsub dword ptr [esp + 0Ch]
mov eax, dword ptr [edx + 4]
fld dword ptr [esp + 01Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 010h], eax
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
mov dword ptr [esp + 014h], edx
fsub dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fadd dword ptr [edi + 0Ch]
fcom dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 041h
mov eax, esi
jne short loc_734fab
pop edi
fstp dword ptr [ecx + 0Ch]
pop esi
pop ebp
add esp, 018h
ret
loc_734fab:
pop edi
fstp st(0)
pop esi
pop ebp
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
