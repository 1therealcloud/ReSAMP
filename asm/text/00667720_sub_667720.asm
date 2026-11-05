.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_667720
public loc_667740
public loc_66778f
.text segment byte public use32 'CODE'
sub_667720:
mov eax, dword ptr [ecx]
sub esp, 0Ch
push esi
xor esi, esi
dec eax
test eax, eax
jle short loc_66778f
push ebx
lea edx, [eax + eax*2]
push ebp
lea edx, [ecx + edx*4 + 4]
add ecx, 4
push edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_667740:
mov edi, ecx
mov ebx, dword ptr [edi]
mov dword ptr [esp + 010h], ebx
mov ebx, dword ptr [edi + 4]
mov edi, dword ptr [edi + 8]
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 014h], ebx
mov edi, edx
mov ebp, dword ptr [edi]
mov ebx, ecx
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edi + 4]
mov dword ptr [ebx + 4], ebp
mov edi, dword ptr [edi + 8]
mov dword ptr [ebx + 8], edi
mov ebx, dword ptr [esp + 010h]
mov edi, edx
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 014h]
inc esi
add ecx, 0Ch
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 018h]
dec eax
sub edx, 0Ch
cmp esi, eax
mov dword ptr [edi + 8], ebx
jl short loc_667740
pop edi
pop ebp
pop ebx
loc_66778f:
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
