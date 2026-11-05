.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_609340
public loc_609353
.text segment byte public use32 'CODE'
_sub_609340:
cmp byte ptr [ecx + 010h], 4
jne short loc_609353
mov eax, dword ptr [ecx + 02Ch]
test eax, eax
je short loc_609353
mov eax, 1
ret
loc_609353:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
