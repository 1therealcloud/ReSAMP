.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_562300
public loc_562310
public loc_56231c
.text segment byte public use32 'CODE'
sub_562300:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
xor eax, eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_562310:
cmp dword ptr [ecx + eax*4], edx
je short loc_56231c
inc eax
cmp eax, 0Ah
jl short loc_562310
ret
loc_56231c:
mov dword ptr [ecx + eax*4], 0
mov eax, dword ptr [esp + 0Ch]
dec byte ptr [eax]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
