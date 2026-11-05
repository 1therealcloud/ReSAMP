.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
public _ZN7CMatrixaSERKS_
public loc_59bbe1
.text segment byte public use32 'CODE'
_ZN7CMatrixaSERKS_:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 040h]
test eax, eax
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov ecx, 010h
mov edi, ebx
rep movsd
je short loc_59bbe1
push eax
mov ecx, ebx
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
loc_59bbe1:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
