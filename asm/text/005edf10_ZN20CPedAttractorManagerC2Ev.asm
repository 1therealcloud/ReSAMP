.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _eh_handler_5edf10:near
public _ZN20CPedAttractorManagerC2Ev
.text segment byte public use32 'CODE'
_ZN20CPedAttractorManagerC2Ev:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5edf10
push eax
mov eax, ecx
xor ecx, ecx
mov dword ptr fs:[0], esp
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 024h], ecx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 02Ch], ecx
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 038h], ecx
mov dword ptr [eax + 03Ch], ecx
mov dword ptr [eax + 044h], ecx
mov dword ptr [eax + 048h], ecx
mov dword ptr [eax + 04Ch], ecx
mov dword ptr [eax + 054h], ecx
mov dword ptr [eax + 058h], ecx
mov dword ptr [eax + 05Ch], ecx
mov dword ptr [eax + 064h], ecx
mov dword ptr [eax + 068h], ecx
mov dword ptr [eax + 06Ch], ecx
mov dword ptr [eax + 074h], ecx
mov dword ptr [eax + 078h], ecx
mov dword ptr [eax + 07Ch], ecx
mov dword ptr [eax + 084h], ecx
mov dword ptr [eax + 088h], ecx
mov dword ptr [eax + 08Ch], ecx
mov dword ptr [eax + 094h], ecx
mov dword ptr [eax + 098h], ecx
mov dword ptr [eax + 09Ch], ecx
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
