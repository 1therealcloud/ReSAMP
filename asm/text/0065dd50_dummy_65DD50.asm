.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_65DD50
.text segment byte public use32 'CODE'
dummy_65DD50:
mov eax, 059h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
