.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_50E150
.text segment byte public use32 'CODE'
_sub_50E150:
fld dword ptr [ecx + 02Ch]
mov edx, dword ptr [ecx + 060h]
fsub dword ptr [ecx + 030h]
xor al, al
mov dword ptr [ecx + 064h], edx
mov edx, dword ptr [ecx + 048h]
fstp dword ptr [ecx + 07Ch]
mov byte ptr [ecx + 040h], al
mov byte ptr [ecx + 05Ch], al
mov byte ptr [ecx + 080h], al
mov byte ptr [ecx + 081h], al
mov dword ptr [ecx + 044h], edx
mov byte ptr [ecx + 088h], al
ret
.text ends
end
