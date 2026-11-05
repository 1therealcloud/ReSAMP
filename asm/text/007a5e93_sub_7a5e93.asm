.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a5e93
.text segment byte public use32 'CODE'
sub_7a5e93:
and dword ptr [ecx + 074h], 0
and dword ptr [ecx + 08Ch], 0
lea eax, [ecx + 090h]
mov dword ptr [ecx + 06Ch], 2
mov dword ptr [ecx + 070h], 0Ch
mov dword ptr [ecx + 078h], 02000h
mov dword ptr [ecx + 080h], 0Ah
mov dword ptr [ecx + 084h], 4
mov dword ptr [ecx + 088h], 010h
mov ecx, dword ptr [eax]
and ecx, 0FA9FFFE3h
or ecx, 021000A3h
mov dword ptr [eax], ecx
xor eax, eax
ret
.text ends
end
