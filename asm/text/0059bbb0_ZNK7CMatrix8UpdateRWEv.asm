.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
public _ZNK7CMatrix8UpdateRWEv
public loc_59bbbd
.text segment byte public use32 'CODE'
_ZNK7CMatrix8UpdateRWEv:
mov eax, dword ptr [ecx + 040h]
test eax, eax
je short loc_59bbbd
push eax
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
loc_59bbbd:
ret
db 090h,090h
.text ends
end
