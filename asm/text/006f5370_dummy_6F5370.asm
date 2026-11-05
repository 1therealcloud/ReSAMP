.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_6F5370
.text segment byte public use32 'CODE'
dummy_6F5370:
mov eax, ecx
mov byte ptr [eax + 9], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
