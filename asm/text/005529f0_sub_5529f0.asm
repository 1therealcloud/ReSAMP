.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_552640:near
public sub_5529f0
public loc_552a00
public loc_552a07
public loc_552a17
public loc_552a30
.text segment byte public use32 'CODE'
sub_5529f0:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, ecx
mov edi, edi
loc_552a00:
mov esi, dword ptr [edi + 010h]
test esi, esi
je short loc_552a17
loc_552a07:
mov eax, dword ptr [esi]
push eax
push ebx
call ebp
mov esi, dword ptr [esi + 4]
add esp, 8
test esi, esi
jne short loc_552a07
loc_552a17:
push ebx
mov ecx, edi
call near ptr sub_552640
cmp eax, -1
je short loc_552a30
mov eax, dword ptr [edi + eax*4 + 014h]
test eax, eax
je short loc_552a30
mov edi, eax
jmp short loc_552a00
loc_552a30:
pop edi
pop esi
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
