.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
public sub_7dead0
public loc_7deae8
public loc_7deaf2
public loc_7deb1c
public loc_7deb25
public loc_7deb2d
public loc_7deb45
public loc_7deb50
.text segment byte public use32 'CODE'
sub_7dead0:
mov eax, dword ptr [esp + 4]
sub esp, 01F4h
cmp eax, 2
push esi
push edi
jne short loc_7deae8
mov esi, 0120h
jmp short loc_7deaf2
loc_7deae8:
cmp eax, 1
jne short loc_7deb50
mov esi, 01F4h
loc_7deaf2:
mov eax, dword ptr [esp + 0204h]
push esi
test eax, eax
je short loc_7deb25
mov ecx, dword ptr [esp + 020Ch]
test ecx, ecx
je short loc_7deb1c
mov dword ptr [esp + 01F4h], ecx
lea ecx, [esp + 0Ch]
push ecx
call eax
add esp, 8
jmp short loc_7deb2d
loc_7deb1c:
push 0
call eax
add esp, 8
jmp short loc_7deb2d
loc_7deb25:
call near ptr _malloc
add esp, 4
loc_7deb2d:
mov edx, eax
test edx, edx
je short loc_7deb45
mov ecx, esi
xor eax, eax
mov edi, edx
shr ecx, 2
rep stosd
mov ecx, esi
and ecx, 3
rep stosb
loc_7deb45:
pop edi
mov eax, edx
pop esi
add esp, 01F4h
ret
loc_7deb50:
pop edi
xor eax, eax
pop esi
add esp, 01F4h
ret
db 090h,090h,090h,090h,090h
.text ends
end
