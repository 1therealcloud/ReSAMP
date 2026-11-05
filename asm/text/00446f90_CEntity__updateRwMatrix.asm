.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
public CEntity__updateRwMatrix
public loc_446fad
public loc_446fb5
.text segment byte public use32 'CODE'
CEntity__updateRwMatrix:
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_446fb5
mov eax, dword ptr [eax + 4]
mov edx, dword ptr [ecx + 014h]
add eax, 010h
test edx, edx
push eax
je short loc_446fad
mov ecx, edx
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
ret
loc_446fad:
add ecx, 4
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_446fb5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
