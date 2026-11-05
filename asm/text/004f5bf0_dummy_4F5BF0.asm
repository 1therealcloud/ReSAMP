.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4F5BF0
.text segment byte public use32 'CODE'
dummy_4F5BF0:
mov byte ptr [ecx + 0BDh], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
