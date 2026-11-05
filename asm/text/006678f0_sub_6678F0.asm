.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6678F0
public loc_6678fb
.text segment byte public use32 'CODE'
_sub_6678F0:
mov eax, dword ptr [esp + 4]
cmp eax, 8
jg short loc_6678fb
mov dword ptr [ecx], eax
loc_6678fb:
ret 4
db 090h,090h
.text ends
end
