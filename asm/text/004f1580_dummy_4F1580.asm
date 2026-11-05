.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4F1580
.text segment byte public use32 'CODE'
dummy_4F1580:
mov byte ptr [ecx + 016h], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
