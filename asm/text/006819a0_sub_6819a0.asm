.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6819a0
public loc_6819b0
public loc_6819bd
.text segment byte public use32 'CODE'
sub_6819a0:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov edi, ecx
xor esi, esi
jmp short loc_6819b0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6819b0:
mov ecx, dword ptr [edi + esi*4]
test ecx, ecx
je short loc_6819bd
mov eax, dword ptr [ecx]
push ebx
call dword ptr [eax + 014h]
loc_6819bd:
inc esi
cmp esi, 5
jl short loc_6819b0
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
