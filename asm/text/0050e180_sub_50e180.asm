.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_50e180
.text segment byte public use32 'CODE'
sub_50e180:
mov eax, 042480000h
mov dword ptr [ecx + 018h], eax
mov dword ptr [ecx + 024h], eax
xor eax, eax
mov edx, 03Ch
mov dword ptr [ecx + 01Ch], 041F00000h
mov dword ptr [ecx + 020h], 0425C0000h
mov dword ptr [ecx + 028h], 03D4CCCCDh
mov dword ptr [ecx + 02Ch], 0428C0000h
mov dword ptr [ecx + 030h], 041B00000h
mov dword ptr [ecx + 034h], 03F800000h
mov dword ptr [ecx + 038h], eax
mov dword ptr [ecx + 03Ch], 041200000h
mov dword ptr [ecx + 048h], 01Eh
mov dword ptr [ecx + 058h], 8
mov dword ptr [ecx + 060h], edx
mov dword ptr [ecx + 068h], 042C80000h
mov dword ptr [ecx + 06Ch], 042DC0000h
mov dword ptr [ecx + 070h], 041200000h
mov dword ptr [ecx + 074h], 040A00000h
mov dword ptr [ecx + 078h], 041400000h
mov dword ptr [ecx + 094h], 03F400000h
mov dword ptr [ecx + 098h], 0FA0h
mov byte ptr [ecx + 040h], al
mov byte ptr [ecx + 05Ch], al
mov byte ptr [ecx + 080h], al
mov byte ptr [ecx + 081h], al
mov dword ptr [ecx + 07Ch], 042400000h
mov dword ptr [ecx + 064h], edx
mov dword ptr [ecx + 044h], 01Eh
mov byte ptr [ecx + 088h], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
