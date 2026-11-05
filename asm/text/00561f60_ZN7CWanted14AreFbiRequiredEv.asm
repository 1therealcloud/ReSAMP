.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWanted14AreFbiRequiredEv
public loc_561f6f
.text segment byte public use32 'CODE'
_ZN7CWanted14AreFbiRequiredEv:
cmp dword ptr [ecx + 02Ch], 5
je short loc_561f6f
test byte ptr [ecx + 01Eh], 010h
jne short loc_561f6f
xor eax, eax
ret
loc_561f6f:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
