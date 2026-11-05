.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97934:byte
public _Z21RwV3dTransformVectorsP5RwV3dPKS_iPK11RwMatrixTag
.text segment byte public use32 'CODE'
_Z21RwV3dTransformVectorsP5RwV3dPKS_iPK11RwMatrixTag:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push ecx
mov ecx, dword ptr ds:[unk_c97934]
push edx
push esi
call dword ptr [ecx + eax*1 + 014h]
add esp, 010h
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
