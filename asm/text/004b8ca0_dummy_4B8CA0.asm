.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4B8CA0
public loc_4b8caa
.text segment byte public use32 'CODE'
dummy_4B8CA0:
mov eax, dword ptr [ecx + 8]
test eax, eax
jne short loc_4b8caa
mov eax, dword ptr [ecx + 4]
loc_4b8caa:
ret
db 090h,090h,090h,090h,090h
.text ends
end
