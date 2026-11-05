.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK12CTaskManager20FindActiveTaskByTypeEi
public loc_681750
public loc_68175e
public loc_681765
public loc_681778
public loc_681789
public loc_681792
public loc_681798
public loc_6817ab
public loc_6817b8
public loc_6817bf
.text segment byte public use32 'CODE'
_ZNK12CTaskManager20FindActiveTaskByTypeEi:
push ebx
push esi
push edi
xor ebx, ebx
mov edi, ecx
xor eax, eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_681750:
cmp dword ptr [edi + eax*4], 0
jne short loc_68175e
inc eax
cmp eax, 5
jl short loc_681750
jmp short loc_681789
loc_68175e:
mov esi, dword ptr [edi + eax*4]
test esi, esi
je short loc_681789
loc_681765:
test ebx, ebx
jne short loc_6817bf
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, dword ptr [esp + 010h]
jne short loc_681778
mov ebx, esi
loc_681778:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
mov esi, eax
test esi, esi
jne short loc_681765
test ebx, ebx
jne short loc_6817bf
loc_681789:
push ebp
add edi, 014h
mov ebp, 6
loc_681792:
mov esi, dword ptr [edi]
test esi, esi
je short loc_6817b8
loc_681798:
test ebx, ebx
jne short loc_6817b8
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, dword ptr [esp + 014h]
jne short loc_6817ab
mov ebx, esi
loc_6817ab:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
mov esi, eax
test esi, esi
jne short loc_681798
loc_6817b8:
add edi, 4
dec ebp
jne short loc_681792
pop ebp
loc_6817bf:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
