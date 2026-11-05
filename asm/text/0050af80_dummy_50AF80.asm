.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_50AF80
.text segment byte public use32 'CODE'
dummy_50AF80:
fld dword ptr [ecx + 0140h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
