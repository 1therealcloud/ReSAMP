.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_6924B0
.text segment byte public use32 'CODE'
dummy_6924B0:
mov byte ptr [ecx + 01Bh], 1
mov dword ptr [ecx + 020h], 0
ret
db 090h,090h,090h,090h
.text ends
end
