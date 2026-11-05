.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e9300:near
extern sub_7ea250:near
public sub_7e1840
public loc_7e187f
public loc_7e189a
public loc_7e18b8
.text segment byte public use32 'CODE'
sub_7e1840:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 014h]
test edi, edi
mov ebx, esi
je short loc_7e18b8
mov eax, dword ptr [edi + 01Ch]
test eax, eax
je short loc_7e18b8
cmp dword ptr [eax], 6
jne short loc_7e18b8
mov ebp, dword ptr [esp + 018h]
push esi
push ebp
push 1
call near ptr sub_7e9300
mov ecx, dword ptr [edi + 030h]
add esp, 0Ch
cmp eax, ecx
je short loc_7e187f
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFDh
pop ebx
ret
loc_7e187f:
mov edx, dword ptr [edi + 01Ch]
mov eax, 1
mov dword ptr [edi + 030h], eax
mov ecx, dword ptr [edx + 010h]
shl eax, cl
cmp esi, eax
jb short loc_7e189a
lea ebx, [eax - 1]
sub esi, ebx
add ebp, esi
loc_7e189a:
mov eax, dword ptr [edx + 014h]
push ebx
push ebp
push eax
call near ptr sub_7ea250
mov ecx, dword ptr [edi + 01Ch]
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
mov dword ptr [ecx], 7
pop ebx
ret
loc_7e18b8:
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFEh
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
