.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrix14CopyOnlyMatrixERKS_
.text segment byte public use32 'CODE'
_ZN7CMatrix14CopyOnlyMatrixERKS_:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov ecx, 010h
rep movsd
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
