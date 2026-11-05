.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_544280
public loc_544293
public loc_5442b0
public loc_5442ce
public loc_5442d6
public loc_5442d7
public loc_5442e5
.text segment byte public use32 'CODE'
sub_544280:
mov al, byte ptr [ecx + 0B9h]
push esi
xor esi, esi
test al, al
jbe short loc_5442e5
push ebx
push edi
mov edi, dword ptr [esp + 010h]
loc_544293:
movsx eax, si
cmp dword ptr [ecx + eax*4 + 0BCh], edi
jne short loc_5442d6
movzx ebx, byte ptr [ecx + 0B9h]
dec ebx
cmp eax, ebx
mov edx, esi
jge short loc_5442ce
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5442b0:
mov ebx, dword ptr [ecx + eax*4 + 0C0h]
mov dword ptr [ecx + eax*4 + 0BCh], ebx
movzx ebx, byte ptr [ecx + 0B9h]
inc edx
movsx eax, dx
dec ebx
cmp eax, ebx
jl short loc_5442b0
loc_5442ce:
dec byte ptr [ecx + 0B9h]
jmp short loc_5442d7
loc_5442d6:
inc esi
loc_5442d7:
movzx eax, byte ptr [ecx + 0B9h]
cmp si, ax
jl short loc_544293
pop edi
pop ebx
loc_5442e5:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
