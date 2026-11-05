.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_699e20:near
public sub_69a420
public loc_69a430
public loc_69a443
public loc_69a44a
.text segment byte public use32 'CODE'
sub_69a420:
mov edx, dword ptr [ecx]
test edx, edx
jle short loc_69a44a
lea eax, [ecx + 4]
push esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69a430:
mov esi, dword ptr [eax]
test byte ptr [esi + 0474h], 020h
je short loc_69a443
mov dword ptr [eax], 0
dec dword ptr [ecx]
loc_69a443:
add eax, 4
dec edx
jne short loc_69a430
pop esi
loc_69a44a:
jmp near ptr sub_699e20
db 090h
.text ends
end
