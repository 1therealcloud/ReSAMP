.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWanted15AreArmyRequiredEv
public loc_561f8f
.text segment byte public use32 'CODE'
_ZN7CWanted15AreArmyRequiredEv:
cmp dword ptr [ecx + 02Ch], 6
je short loc_561f8f
test byte ptr [ecx + 01Eh], 020h
jne short loc_561f8f
xor eax, eax
ret
loc_561f8f:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
