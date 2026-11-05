.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_6D3000
.text segment byte public use32 'CODE'
dummy_6D3000:
mov dl, byte ptr [ecx + 0486h]
mov al, byte ptr [esp + 4]
or dl, al
mov byte ptr [ecx + 0486h], dl
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
