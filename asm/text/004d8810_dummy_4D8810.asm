.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4D8810
.text segment byte public use32 'CODE'
dummy_4D8810:
mov ax, word ptr [ecx + 08Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
