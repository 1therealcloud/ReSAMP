.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?texMat@?1??_rpD3D9VertexShaderSetEnvMatrix@@9@9:byte
extern _RwEngineInstance:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern __RwD3DDevice:byte
extern __rwD3D9VSGetPointInLocalSpace:near
extern __rwD3D9VSGetWorldNormalizedMultiplyTransposeMatrix:near
extern __rwD3D9VSGetWorldNormalizedTransposeMatrix:near
extern __rwD3D9VSGetWorldNormalizedViewMultiplyTransposeMatrix:near
public __rpD3D9VertexShaderSetEnvMatrix
public loc_761aac
public loc_761ada
public loc_761b20
public loc_761b32
public loc_761b59
.text segment byte public use32 'CODE'
__rpD3D9VertexShaderSetEnvMatrix:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 0CCh
mov ecx, dword ptr [ebp + 0Ch]
xor eax, eax
push esi
mov al, byte ptr [ecx + 3]
mov esi, eax
shr esi, 2
cmp esi, 2
je near ptr loc_761ada
cmp esi, 3
je near ptr loc_761ada
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [edx]
mov eax, dword ptr [eax + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
lea ecx, [esp + 8]
add eax, 030h
push ecx
push eax
call near ptr __rwD3D9VSGetPointInLocalSpace
lea edx, [esp + 01Ch]
push edx
call near ptr __rwD3D9VSGetWorldNormalizedTransposeMatrix
mov eax, dword ptr ds:[__RwD3DDevice]
add esp, 010h
lea edx, [esp + 4]
mov ecx, dword ptr [eax]
push 1
push edx
xor edx, edx
cmp esi, 0Ah
mov esi, dword ptr [ebp + 010h]
mov dl, byte ptr [esi + 2]
jne short loc_761aac
push edx
push eax
call dword ptr [ecx + 0178h]
mov eax, dword ptr ds:[__RwD3DDevice]
lea edx, [esp + 010h]
push 3
push edx
mov ecx, dword ptr [eax]
xor edx, edx
mov dl, byte ptr [esi + 2]
inc edx
push edx
push eax
call dword ptr [ecx + 0178h]
pop esi
mov esp, ebp
pop ebp
ret
loc_761aac:
add edx, 2
push edx
push eax
call dword ptr [ecx + 0178h]
mov eax, dword ptr ds:[__RwD3DDevice]
lea edx, [esp + 010h]
push 3
push edx
mov ecx, dword ptr [eax]
xor edx, edx
mov dl, byte ptr [esi + 2]
add edx, 3
push edx
push eax
call dword ptr [ecx + 0178h]
pop esi
mov esp, ebp
pop ebp
ret
loc_761ada:
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_761b20
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
push eax
lea eax, [esp + 058h]
push eax
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
lea ecx, [esp + 05Ch]
push offset ?texMat@?1??_rpD3D9VertexShaderSetEnvMatrix@@9@9
lea edx, [esp + 0A0h]
push ecx
push edx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
lea eax, [esp + 0A8h]
lea ecx, [esp + 028h]
push eax
push ecx
call near ptr __rwD3D9VSGetWorldNormalizedMultiplyTransposeMatrix
add esp, 020h
jmp short loc_761b32
loc_761b20:
lea edx, [esp + 010h]
push offset ?texMat@?1??_rpD3D9VertexShaderSetEnvMatrix@@9@9
push edx
call near ptr __rwD3D9VSGetWorldNormalizedViewMultiplyTransposeMatrix
add esp, 8
loc_761b32:
lea edx, [esp + 010h]
push 2
push edx
xor edx, edx
cmp esi, 2
mov esi, dword ptr [ebp + 010h]
mov dword ptr [esp + 024h], 03F000000h
mov dword ptr [esp + 034h], 03F000000h
mov dl, byte ptr [esi + 2]
je short loc_761b59
add edx, 2
loc_761b59:
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0178h]
pop esi
mov esp, ebp
pop ebp
ret
db 090h,090h,090h
.text ends
end
