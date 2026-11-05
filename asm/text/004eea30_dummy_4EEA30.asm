.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4EEA30
.text segment byte public use32 'CODE'
dummy_4EEA30:
mov byte ptr [ecx + 0809h], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
