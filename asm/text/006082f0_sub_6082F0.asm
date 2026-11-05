.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6082F0
public loc_60830b
.text segment byte public use32 'CODE'
_sub_6082F0:
mov eax, dword ptr [ecx + 4]
test eax, eax
jne short loc_60830b
mov eax, dword ptr [ecx + 8]
test eax, eax
jne short loc_60830b
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_60830b
mov eax, 1
ret
loc_60830b:
xor eax, eax
ret
db 090h,090h
.text ends
end
