.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CVehicleModelInfo16GetAnimFileIndexEv
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo16GetAnimFileIndexEv:
mov eax, dword ptr [ecx + 0304h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
