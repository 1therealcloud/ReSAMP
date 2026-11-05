.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern __RwD3DDevice:byte
extern __rwD3D9VSGetWorldMultiplyTransposeMatrix:near
public __rpD3D9VertexShaderSetBumpMatrix
public loc_761b8e
.text segment byte public use32 'CODE'
__rpD3D9VertexShaderSetBumpMatrix:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 08Ch
mov eax, dword ptr [ebp + 8]
push esi
test eax, eax
jne short loc_761b8e
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [eax]
mov eax, dword ptr [ecx + 4]
loc_761b8e:
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
lea edx, [esp + 054h]
push eax
push edx
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
lea eax, [esp + 05Ch]
lea ecx, [esp + 01Ch]
push eax
push ecx
call near ptr __rwD3D9VSGetWorldMultiplyTransposeMatrix
fld dword ptr [esp + 024h]
fmul dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebp + 010h]
mov eax, dword ptr ds:[__RwD3DDevice]
add esp, 014h
lea ecx, [esp + 010h]
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 02Ch], 0
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [ebp + 0Ch]
push 2
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 2]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [ebp + 0Ch]
push ecx
push eax
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 030h]
fmul dword ptr [ebp + 0Ch]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 034h]
fmul dword ptr [ebp + 0Ch]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 038h]
fmul dword ptr [ebp + 0Ch]
fstp dword ptr [esp + 038h]
mov edx, dword ptr [eax]
call dword ptr [edx + 0178h]
pop esi
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
