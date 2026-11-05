.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ef5d0
public loc_4ef5e0
public loc_4ef60c
public loc_4ef622
.text segment byte public use32 'CODE'
sub_4ef5d0:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 018h]
xor bl, bl
xor edx, edx
loc_4ef5e0:
movsx eax, dx
imul eax, eax, 074h
add eax, ecx
cmp word ptr [eax + 05Ch], 0
je short loc_4ef60c
movsx ebp, word ptr [esp + 014h]
cmp dword ptr [eax + 010h], ebp
jne short loc_4ef60c
cmp dword ptr [eax + 8], edi
jne short loc_4ef60c
cmp dword ptr [eax + 0Ch], esi
jne short loc_4ef60c
cmp word ptr [eax + 062h], 0
jne short loc_4ef622
mov bl, 1
loc_4ef60c:
inc edx
cmp dx, 012Ch
jl short loc_4ef5e0
pop edi
pop esi
xor eax, eax
test bl, bl
pop ebp
setne al
pop ebx
ret 0Ch
loc_4ef622:
pop edi
pop esi
pop ebp
mov ax, 2
pop ebx
ret 0Ch
db 090h,090h,090h
.text ends
end
