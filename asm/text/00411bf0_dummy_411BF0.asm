.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_411BF0
.text segment byte public use32 'CODE'
dummy_411BF0:
mov al, byte ptr [esp + 4]
mov byte ptr [ecx + 020h], al
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
