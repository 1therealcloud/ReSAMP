.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventStuckInAir__m2C
public loc_4b15d7
.text segment byte public use32 'CODE'
CEventStuckInAir__m2C:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
push edi
mov edi, ecx
mov ecx, esi
call dword ptr [eax + 8]
cmp eax, 04Ah
jge short loc_4b15d7
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 05Dh
je short loc_4b15d7
pop edi
mov al, 1
pop esi
ret 4
loc_4b15d7:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
mov edx, dword ptr [edi]
mov ecx, edi
mov esi, eax
call dword ptr [edx + 8]
xor ecx, ecx
cmp eax, esi
setge cl
pop edi
mov al, cl
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
