.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CAutomobile15ResetSuspensionEv
public loc_6a2af0
.text segment byte public use32 'CODE'
_ZN11CAutomobile15ResetSuspensionEv:
lea eax, [ecx + 07F4h]
mov ecx, 4
xor edx, edx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6a2af0:
mov dword ptr [eax - 020h], 03F800000h
mov dword ptr [eax], edx
mov dword ptr [eax + 034h], edx
mov dword ptr [eax + 0174h], edx
add eax, 4
dec ecx
jne short loc_6a2af0
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
