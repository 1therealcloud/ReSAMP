.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern String_base___Xlen:near
extern _ZdlPv:near
extern sub_4f39c0:near
public sub_4f3bd0
public loc_4f3be2
public loc_4f3c09
public loc_4f3c22
public loc_4f3c40
public loc_4f3c5f
public loc_4f3c7e
public loc_4f3c84
.text segment byte public use32 'CODE'
sub_4f3bd0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
cmp edi, -2
mov esi, ecx
jbe short loc_4f3be2
call near ptr String_base___Xlen
loc_4f3be2:
mov eax, dword ptr [esi + 018h]
cmp eax, edi
jae short loc_4f3c22
mov al, byte ptr [esp + 010h]
test al, al
je short loc_4f3c09
xor eax, eax
push eax
push edi
mov ecx, esi
call near ptr sub_4f39c0
xor eax, eax
cmp eax, edi
sbb eax, eax
pop edi
neg eax
pop esi
ret 8
loc_4f3c09:
mov eax, dword ptr [esi + 014h]
push eax
push edi
mov ecx, esi
call near ptr sub_4f39c0
xor eax, eax
cmp eax, edi
sbb eax, eax
pop edi
neg eax
pop esi
ret 8
loc_4f3c22:
mov cl, byte ptr [esp + 010h]
test cl, cl
je short loc_4f3c5f
cmp edi, 010h
jae short loc_4f3c5f
cmp eax, 010h
jb short loc_4f3c40
mov eax, dword ptr [esi + 4]
push eax
call near ptr _ZdlPv
add esp, 4
loc_4f3c40:
xor eax, eax
cmp eax, edi
mov dword ptr [esi + 018h], 0Fh
mov dword ptr [esi + 014h], 0
sbb eax, eax
pop edi
mov byte ptr [esi + 4], 0
neg eax
pop esi
ret 8
loc_4f3c5f:
test edi, edi
jne short loc_4f3c84
cmp eax, 010h
mov dword ptr [esi + 014h], edi
jb short loc_4f3c7e
mov esi, dword ptr [esi + 4]
xor eax, eax
cmp eax, edi
sbb eax, eax
pop edi
mov byte ptr [esi], 0
neg eax
pop esi
ret 8
loc_4f3c7e:
add esi, 4
mov byte ptr [esi], 0
loc_4f3c84:
xor eax, eax
cmp eax, edi
sbb eax, eax
pop edi
neg eax
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
