.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_63b500
public loc_63b520
public loc_63b530
public loc_63b537
.text segment byte public use32 'CODE'
sub_63b500:
push esi
push edi
mov edi, dword ptr [ecx + 0Ch]
movzx edx, byte ptr [edi + 0488h]
xor eax, eax
xor ecx, ecx
test edx, edx
jle short loc_63b537
lea esi, [edi + 0464h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_63b520:
cmp dword ptr [esi], 0
jne short loc_63b530
inc ecx
add esi, 4
cmp ecx, edx
jl short loc_63b520
pop edi
pop esi
ret
loc_63b530:
mov eax, dword ptr [edi + ecx*4 + 0464h]
loc_63b537:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
