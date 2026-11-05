.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eb4c0
public loc_5eb4cb
public loc_5eb4d3
public loc_5eb4e2
public loc_5eb4ee
public loc_5eb4f9
public loc_5eb501
public loc_5eb510
public loc_5eb51c
public loc_5eb523
.text segment byte public use32 'CODE'
sub_5eb4c0:
mov edx, dword ptr [ecx + 010h]
test edx, edx
jne short loc_5eb4cb
xor eax, eax
jmp short loc_5eb4d3
loc_5eb4cb:
mov eax, dword ptr [ecx + 014h]
sub eax, edx
sar eax, 2
loc_5eb4d3:
push esi
xor edx, edx
test eax, eax
push edi
mov edi, dword ptr [esp + 0Ch]
jle short loc_5eb4ee
mov esi, dword ptr [ecx + 010h]
loc_5eb4e2:
cmp edi, dword ptr [esi]
je short loc_5eb523
inc edx
add esi, 4
cmp edx, eax
jl short loc_5eb4e2
loc_5eb4ee:
mov edx, dword ptr [ecx + 020h]
test edx, edx
jne short loc_5eb4f9
xor eax, eax
jmp short loc_5eb501
loc_5eb4f9:
mov eax, dword ptr [ecx + 024h]
sub eax, edx
sar eax, 2
loc_5eb501:
xor edx, edx
test eax, eax
jle short loc_5eb51c
mov ecx, dword ptr [ecx + 020h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5eb510:
cmp edi, dword ptr [ecx]
je short loc_5eb523
inc edx
add ecx, 4
cmp edx, eax
jl short loc_5eb510
loc_5eb51c:
pop edi
pop esi
xor al, al
ret 4
loc_5eb523:
pop edi
pop esi
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
