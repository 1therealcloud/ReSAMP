.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dTransformPoint:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _ZN5CGame17m_pWorkingMatrix1E:byte
extern _ZNK7CMatrix14CopyToRwMatrixEP11RwMatrixTag:near
public _Z15TransformPointsP5RwV3diRK7CMatrixPKS_
public loc_54ef21
public loc_54ef3d
.text segment byte public use32 'CODE'
_Z15TransformPointsP5RwV3diRK7CMatrixPKS_:
mov eax, dword ptr ds:[_ZN5CGame17m_pWorkingMatrix1E]
mov ecx, dword ptr [esp + 0Ch]
push ebx
push eax
call near ptr _ZNK7CMatrix14CopyToRwMatrixEP11RwMatrixTag
mov ecx, dword ptr ds:[_ZN5CGame17m_pWorkingMatrix1E]
push ecx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
mov ebx, dword ptr [esp + 010h]
add esp, 4
test ebx, ebx
je short loc_54ef3d
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 01Ch]
loc_54ef21:
mov edx, dword ptr ds:[_ZN5CGame17m_pWorkingMatrix1E]
push edx
push edi
push esi
call near ptr _RwV3dTransformPoint
add esp, 0Ch
add esi, 0Ch
add edi, 0Ch
dec ebx
jne short loc_54ef21
pop edi
pop esi
loc_54ef3d:
pop ebx
ret
db 090h
.text ends
end
