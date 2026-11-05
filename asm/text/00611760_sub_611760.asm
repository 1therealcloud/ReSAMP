.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public sub_611760
public loc_61177b
.text segment byte public use32 'CODE'
sub_611760:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 02Ch]
cmp eax, 026h
je short loc_61177b
cmp eax, 027h
je short loc_61177b
xor al, al
ret
loc_61177b:
mov al, 1
ret
db 090h,090h
.text ends
end
