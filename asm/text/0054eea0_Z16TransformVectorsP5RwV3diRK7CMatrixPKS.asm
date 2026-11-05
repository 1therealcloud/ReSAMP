.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag:near
extern _ZN5CGame17m_pWorkingMatrix1E:byte
extern _ZNK7CMatrix14CopyToRwMatrixEP11RwMatrixTag:near
public _Z16TransformVectorsP5RwV3diRK7CMatrixPKS_
public loc_54eed1
public loc_54eeed
.text segment byte public use32 'CODE'
_Z16TransformVectorsP5RwV3diRK7CMatrixPKS_:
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
je short loc_54eeed
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 01Ch]
loc_54eed1:
mov edx, dword ptr ds:[_ZN5CGame17m_pWorkingMatrix1E]
push edx
push edi
push esi
call near ptr _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag
add esp, 0Ch
add esi, 0Ch
add edi, 0Ch
dec ebx
jne short loc_54eed1
pop edi
pop esi
loc_54eeed:
pop ebx
ret
db 090h
.text ends
end
