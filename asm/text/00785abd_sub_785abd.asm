.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_785abd
.text segment byte public use32 'CODE'
sub_785abd:
and dword ptr [ecx + 074h], 0
and dword ptr [ecx + 090h], 0FFFFFFFCh
push 040h
pop eax
mov dword ptr [ecx + 06Ch], eax
mov dword ptr [ecx + 070h], eax
mov dword ptr [ecx + 078h], 02000h
xor eax, eax
ret
.text ends
end
