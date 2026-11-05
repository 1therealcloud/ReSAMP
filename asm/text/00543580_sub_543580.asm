.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_543580
public loc_54358d
public loc_5435a1
public loc_5435b0
public loc_5435b8
public loc_5435bc
.text segment byte public use32 'CODE'
_sub_543580:
mov eax, dword ptr [ecx + 040h]
shr eax, 01Ch
test al, 1
jne short loc_54358d
xor al, al
ret
loc_54358d:
push esi
movzx esi, byte ptr [ecx + 0B9h]
xor edx, edx
test esi, esi
jle short loc_5435b8
add ecx, 0BCh
loc_5435a1:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_5435b0
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 4
je short loc_5435bc
loc_5435b0:
inc edx
add ecx, 4
cmp edx, esi
jl short loc_5435a1
loc_5435b8:
xor al, al
pop esi
ret
loc_5435bc:
mov al, 1
pop esi
ret
.text ends
end
