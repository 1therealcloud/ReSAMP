.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public sub_80c5a0
public loc_80c5c1
public loc_80c5d9
public loc_80c5f2
.text segment byte public use32 'CODE'
sub_80c5a0:
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
je short loc_80c5f2
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [esp + 010h]
test ebx, ebx
jle short loc_80c5d9
push edi
dec ebx
add esi, 01Ch
mov edi, 010h
loc_80c5c1:
mov eax, dword ptr [esi]
push ebx
push eax
push ebp
call near ptr sub_80c5a0
add esp, 0Ch
add esi, 4
dec edi
jne short loc_80c5c1
mov esi, dword ptr [esp + 018h]
pop edi
loc_80c5d9:
mov ecx, dword ptr [ebp + 04004h]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push ecx
call dword ptr [edx + 0148h]
add esp, 8
pop ebp
pop ebx
loc_80c5f2:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
