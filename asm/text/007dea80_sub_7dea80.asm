.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
public sub_7dea80
public loc_7dea91
public loc_7dea9b
public loc_7deabe
public loc_7deac2
.text segment byte public use32 'CODE'
sub_7dea80:
mov eax, dword ptr [esp + 4]
push esi
cmp eax, 2
jne short loc_7dea91
mov esi, 0120h
jmp short loc_7dea9b
loc_7dea91:
cmp eax, 1
jne short loc_7deac2
mov esi, 01F4h
loc_7dea9b:
push esi
call near ptr _malloc
mov edx, eax
add esp, 4
test edx, edx
je short loc_7deabe
mov ecx, esi
push edi
xor eax, eax
mov edi, edx
shr ecx, 2
rep stosd
mov ecx, esi
and ecx, 3
rep stosb
pop edi
loc_7deabe:
mov eax, edx
pop esi
ret
loc_7deac2:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
