.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d3510
public loc_7d3520
public loc_7d352c
public loc_7d3541
.text segment byte public use32 'CODE'
sub_7d3510:
mov edx, dword ptr [esp + 8]
xor eax, eax
cmp byte ptr [edx], 023h
jne short loc_7d352c
mov eax, 1
loc_7d3520:
cmp byte ptr [eax + edx*1], 020h
je short loc_7d352c
inc eax
cmp eax, 0Fh
jl short loc_7d3520
loc_7d352c:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 044h]
test ecx, ecx
je short loc_7d3541
add eax, edx
push eax
push esi
call ecx
add esp, 8
loc_7d3541:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
