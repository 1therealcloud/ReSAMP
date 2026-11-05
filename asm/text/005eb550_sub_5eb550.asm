.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eb550
public loc_5eb560
public loc_5eb568
public loc_5eb575
public loc_5eb586
public loc_5eb588
.text segment byte public use32 'CODE'
sub_5eb550:
push esi
mov esi, dword ptr [ecx + 020h]
or eax, 0FFFFFFFFh
test esi, esi
push edi
jne short loc_5eb560
xor edx, edx
jmp short loc_5eb568
loc_5eb560:
mov edx, dword ptr [ecx + 024h]
sub edx, esi
sar edx, 2
loc_5eb568:
xor esi, esi
test edx, edx
jle short loc_5eb588
mov ecx, dword ptr [ecx + 020h]
mov edi, dword ptr [esp + 0Ch]
loc_5eb575:
cmp dword ptr [ecx], edi
je short loc_5eb586
inc esi
add ecx, 4
cmp esi, edx
jl short loc_5eb575
pop edi
pop esi
ret 4
loc_5eb586:
mov eax, esi
loc_5eb588:
pop edi
pop esi
ret 4
db 090h,090h,090h
.text ends
end
