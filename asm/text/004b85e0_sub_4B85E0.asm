.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4B85E0
public loc_4b85ea
.text segment byte public use32 'CODE'
_sub_4B85E0:
mov eax, dword ptr [ecx + 4]
test eax, eax
jne short loc_4b85ea
mov eax, dword ptr [ecx + 0Ch]
loc_4b85ea:
ret
db 090h,090h,090h,090h,090h
.text ends
end
