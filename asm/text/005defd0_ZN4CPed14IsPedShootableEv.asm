.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPed14IsPedShootableEv
.text segment byte public use32 'CODE'
_ZN4CPed14IsPedShootableEv:
cmp dword ptr [ecx + 0530h], 02Eh
setle al
ret
db 090h,090h,090h,090h,090h
.text ends
end
