.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86c52c:byte
public sub_5fff90
public loc_5fffa0
public loc_5fffc4
.text segment byte public use32 'CODE'
sub_5fff90:
push esi
xor esi, esi
xor edx, edx
lea eax, [ecx + 068h]
jmp short loc_5fffa0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5fffa0:
cmp edx, 4
mov dword ptr [eax - 050h], esi
mov dword ptr [eax - 028h], esi
fld dword ptr ds:[unk_86c52c]
fmul dword ptr ds:[unk_86c52c]
fstp dword ptr [eax]
je short loc_5fffc4
cmp edx, 7
je short loc_5fffc4
mov dword ptr [eax], 041C80000h
loc_5fffc4:
inc edx
add eax, 4
cmp edx, 0Ah
jl short loc_5fffa0
pop esi
ret
db 090h
.text ends
end
