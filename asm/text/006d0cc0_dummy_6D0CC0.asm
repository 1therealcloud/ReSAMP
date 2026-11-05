.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_6D0CC0
.text segment byte public use32 'CODE'
dummy_6D0CC0:
mov al, byte ptr [ecx + 0544h]
mov byte ptr [ecx + 0574h], al
mov byte ptr [ecx + 0575h], al
mov al, byte ptr [ecx + 0570h]
mov byte ptr [ecx + 0576h], al
mov byte ptr [ecx + 0577h], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
