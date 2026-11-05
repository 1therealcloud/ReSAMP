.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d95f0
public loc_4d9610
public loc_4d9629
public loc_4d962a
.text segment byte public use32 'CODE'
sub_4d95f0:
push ebx
mov ebx, ecx
cmp byte ptr [ebx], 0
je short loc_4d962a
push esi
xor esi, esi
cmp word ptr [ebx + 08Eh], si
jbe short loc_4d9629
push edi
lea edi, [ebx + 0E64h]
jmp short loc_4d9610
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d9610:
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx]
push 0
call dword ptr [eax + 020h]
movzx ecx, word ptr [ebx + 08Eh]
inc esi
add edi, 4
cmp esi, ecx
jl short loc_4d9610
pop edi
loc_4d9629:
pop esi
loc_4d962a:
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
