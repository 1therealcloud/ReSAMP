.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5c89b0:near
public sub_5c8a30
public loc_5c8a47
public loc_5c8a5c
public loc_5c8a6a
.text segment byte public use32 'CODE'
sub_5c8a30:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
push edi
mov edi, dword ptr [ebx + 018h]
jle short loc_5c8a6a
cmp esi, dword ptr [edi + 4]
jle short loc_5c8a5c
loc_5c8a47:
mov eax, dword ptr [edi + 4]
push ebx
sub esi, eax
call near ptr sub_5c89b0
mov eax, dword ptr [edi + 4]
add esp, 4
cmp esi, eax
jg short loc_5c8a47
loc_5c8a5c:
mov ecx, dword ptr [edi]
mov eax, dword ptr [edi + 4]
add ecx, esi
sub eax, esi
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], eax
loc_5c8a6a:
pop edi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
