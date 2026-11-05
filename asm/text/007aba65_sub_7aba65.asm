.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7aba65
.text segment byte public use32 'CODE'
sub_7aba65:
and dword ptr [ecx + 074h], 0
push 040h
pop eax
mov dword ptr [ecx + 06Ch], eax
mov dword ptr [ecx + 070h], eax
lea eax, [ecx + 090h]
mov dword ptr [ecx + 078h], 02000h
mov ecx, dword ptr [eax]
and ecx, 0FFFFFFFCh
or ecx, 0100h
mov dword ptr [eax], ecx
xor eax, eax
ret
.text ends
end
