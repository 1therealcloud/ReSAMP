.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97934:byte
public _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag
.text segment byte public use32 'CODE'
_Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
push eax
mov eax, dword ptr ds:[unk_c97934]
push ecx
push esi
call dword ptr [eax + edx*1 + 010h]
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
