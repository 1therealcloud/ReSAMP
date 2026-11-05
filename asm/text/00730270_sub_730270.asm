.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_730270
public loc_730293
public loc_7302b8
public loc_7302e8
public loc_7302ea
.text segment byte public use32 'CODE'
sub_730270:
mov eax, dword ptr [esp + 4]
sub esp, 014h
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov esi, dword ptr [edi + 010h]
or ebp, 0FFFFFFFFh
test esi, esi
lea ecx, [eax + eax*1]
mov ebx, 07FFFFFFFh
mov dword ptr [esp + 028h], ecx
je short loc_7302e8
loc_730293:
mov edx, dword ptr [edi + 014h]
mov eax, dword ptr [edx + esi*4 - 4]
mov ecx, dword ptr [eax]
dec esi
lea edx, [esp + 010h]
push edx
push eax
call dword ptr [ecx + 034h]
mov eax, dword ptr [esp + 020h]
cmp eax, ebx
jae short loc_7302b8
cmp eax, dword ptr [esp + 028h]
jb short loc_7302b8
mov ebx, eax
mov ebp, esi
loc_7302b8:
test esi, esi
jne short loc_730293
cmp ebp, -1
je short loc_7302e8
mov esi, dword ptr [edi + 010h]
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [ecx + ebp*4]
dec esi
mov dword ptr [edi + 010h], esi
mov edi, esi
test edi, edi
jle short loc_7302ea
cmp edi, ebp
je short loc_7302ea
mov edx, dword ptr [ecx + edi*4]
pop edi
pop esi
mov dword ptr [ecx + ebp*4], edx
pop ebp
pop ebx
add esp, 014h
ret 4
loc_7302e8:
xor eax, eax
loc_7302ea:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
