.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWanted13ClearQdCrimesEv
public loc_561ff0
.text segment byte public use32 'CODE'
_ZN7CWanted13ClearQdCrimesEv:
lea eax, [ecx + 034h]
mov ecx, 010h
jmp short loc_561ff0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_561ff0:
mov dword ptr [eax], 0
add eax, 01Ch
dec ecx
jne short loc_561ff0
ret
db 090h,090h,090h
.text ends
end
