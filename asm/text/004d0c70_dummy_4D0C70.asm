.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4D0C70
public loc_4d0c80
.text segment byte public use32 'CODE'
dummy_4D0C70:
mov eax, dword ptr [esp + 4]
cmp eax, -1
je short loc_4d0c80
or byte ptr [ecx + 4], 010h
mov word ptr [ecx], ax
loc_4d0c80:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
