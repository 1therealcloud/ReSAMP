.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public __rwFreeListFreeReal
public loc_801d69
public loc_801d7d
public loc_801d83
public loc_801d8a
public loc_801dc2
public loc_801dd3
public loc_801df2
.text segment byte public use32 'CODE'
__rwFreeListFreeReal:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [edi + 010h]
mov ebp, dword ptr [edi + 8]
lea edx, [edi + 010h]
cmp esi, edx
je short loc_801d83
mov eax, dword ptr [esp + 018h]
loc_801d69:
lea ecx, [esi + ebp*1 + 8]
cmp eax, ecx
jb short loc_801d7d
mov ebx, dword ptr [edi + 4]
imul ebx, dword ptr [edi]
add ebx, ecx
cmp eax, ebx
jbe short loc_801d8a
loc_801d7d:
mov esi, dword ptr [esi]
cmp esi, edx
jne short loc_801d69
loc_801d83:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_801d8a:
sub eax, ecx
xor edx, edx
div dword ptr [edi]
mov edx, eax
mov ecx, eax
shr edx, 3
mov eax, 080h
lea ebx, [edx*8]
sub ecx, ebx
sar eax, cl
mov cl, byte ptr [esi + edx*1 + 8]
not al
and cl, al
mov byte ptr [esi + edx*1 + 8], cl
mov al, byte ptr [edi + 018h]
test al, 2
je short loc_801df2
xor ecx, ecx
xor eax, eax
test ebp, ebp
jbe short loc_801dd3
loc_801dc2:
xor edx, edx
mov dl, byte ptr [eax + esi*1 + 8]
add ecx, edx
inc eax
cmp eax, ebp
jb short loc_801dc2
test ecx, ecx
jne short loc_801df2
loc_801dd3:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
push esi
mov dword ptr [eax], ecx
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 0138h]
add esp, 4
loc_801df2:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
