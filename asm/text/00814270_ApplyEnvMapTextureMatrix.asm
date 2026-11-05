.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern _RwD3D9SetTransform:near
extern _RwEngineInstance:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern __rwD3D9RasterIsCubeRaster:near
extern in2:byte
public _ApplyEnvMapTextureMatrix
public loc_814365
public loc_81443a
.text segment byte public use32 'CODE'
_ApplyEnvMapTextureMatrix:
sub esp, 0C0h
push ebx
push esi
mov esi, dword ptr [esp + 0D0h]
push edi
mov edi, dword ptr [esp + 0D0h]
push esi
push edi
call near ptr _RwD3D9SetTexture
mov eax, dword ptr [edi]
push eax
call near ptr __rwD3D9RasterIsCubeRaster
add esp, 0Ch
test eax, eax
je near ptr loc_814365
push 3
push 018h
push esi
call near ptr _RwD3D9SetTextureStageState
push 030000h
push 0Bh
push esi
call near ptr _RwD3D9SetTextureStageState
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx]
mov eax, dword ptr [edx + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
fld dword ptr [eax]
fchs
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 4]
fchs
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax + 8]
fchs
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [eax + 010h]
add esi, 010h
mov dword ptr [esp + 038h], ecx
mov edx, dword ptr [eax + 014h]
mov dword ptr [esp + 03Ch], edx
mov ecx, dword ptr [eax + 018h]
mov dword ptr [esp + 040h], ecx
mov edx, dword ptr [eax + 020h]
mov dword ptr [esp + 048h], edx
mov ecx, dword ptr [eax + 024h]
mov dword ptr [esp + 04Ch], ecx
mov edx, dword ptr [eax + 028h]
lea eax, [esp + 028h]
mov dword ptr [esp + 050h], edx
push eax
push esi
mov dword ptr [esp + 060h], 0
mov dword ptr [esp + 064h], 0
mov dword ptr [esp + 068h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 06Ch], 03F800000h
call near ptr _RwD3D9SetTransform
add esp, 024h
mov eax, 1
pop edi
pop esi
pop ebx
add esp, 0C0h
ret
loc_814365:
push 2
push 018h
push esi
call near ptr _RwD3D9SetTextureStageState
push 010000h
push 0Bh
push esi
call near ptr _RwD3D9SetTextureStageState
mov ebx, dword ptr [esp + 0F0h]
add esp, 018h
test ebx, ebx
je near ptr loc_81443a
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx]
mov eax, dword ptr [edx + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
push ebx
mov edi, eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
lea ecx, [esp + 054h]
push eax
push ecx
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
lea edx, [esp + 05Ch]
push edi
lea eax, [esp + 020h]
push edx
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
fld dword ptr [esp + 028h]
fchs
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fchs
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 030h]
lea ecx, [esp + 028h]
push offset in2
lea edx, [esp + 0ACh]
push ecx
fchs
fstp dword ptr [esp + 038h]
push edx
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 064h], 0
mov dword ptr [esp + 068h], 0
mov dword ptr [esp + 06Ch], 0
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
lea eax, [esp + 0B4h]
add esi, 010h
push eax
push esi
call near ptr _RwD3D9SetTransform
add esp, 030h
mov eax, 1
pop edi
pop esi
pop ebx
add esp, 0C0h
ret
loc_81443a:
add esi, 010h
push offset in2
push esi
call near ptr _RwD3D9SetTransform
add esp, 8
mov eax, 1
pop edi
pop esi
pop ebx
add esp, 0C0h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
