.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4043E0
.text segment byte public use32 'CODE'
dummy_4043E0:
movzx eax, byte ptr [ecx + 036h]
shr eax, 3
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
