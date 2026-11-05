.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4D9580
.text segment byte public use32 'CODE'
dummy_4D9580:
fld dword ptr [ecx + 0410h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
