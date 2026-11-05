.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eb4c0:near
public sub_5eb640
public loc_5eb653
public loc_5eb65b
public loc_5eb665
public loc_5eb679
public loc_5eb682
.text segment byte public use32 'CODE'
sub_5eb640:
mov eax, dword ptr [esp + 8]
push ebx
mov ebx, dword ptr [eax + 4]
test ebx, ebx
push ebp
push esi
push edi
jne short loc_5eb653
xor esi, esi
jmp short loc_5eb65b
loc_5eb653:
mov esi, dword ptr [eax + 8]
sub esi, ebx
sar esi, 2
loc_5eb65b:
xor edi, edi
test esi, esi
jle short loc_5eb679
mov ebp, dword ptr [esp + 014h]
loc_5eb665:
mov ecx, dword ptr [ebx]
push ebp
call near ptr sub_5eb4c0
test al, al
jne short loc_5eb682
inc edi
add ebx, 4
cmp edi, esi
jl short loc_5eb665
loc_5eb679:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 8
loc_5eb682:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
