.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_784bd1:near
extern sub_7ad12b:near
extern unk_880780:byte
public sub_7a4b64
public loc_7a4b7f
public loc_7a4b93
public loc_7a4b9a
public loc_7a4ba5
public loc_7a4bb9
public loc_7a4bc0
.text segment byte public use32 'CODE'
sub_7a4b64:
push ebx
push esi
mov esi, ecx
cmp dword ptr [esi + 0140h], 0
push edi
mov dword ptr [esi], offset unk_880780
mov ebx, 0800h
je short loc_7a4b9a
xor edi, edi
loc_7a4b7f:
mov eax, dword ptr [esi + 0140h]
mov ecx, dword ptr [edi + eax*1]
test ecx, ecx
je short loc_7a4b93
push 1
call near ptr sub_784bd1
loc_7a4b93:
add edi, 4
cmp edi, ebx
jb short loc_7a4b7f
loc_7a4b9a:
cmp dword ptr [esi + 0144h], 0
je short loc_7a4bc0
xor edi, edi
loc_7a4ba5:
mov eax, dword ptr [esi + 0144h]
mov ecx, dword ptr [edi + eax*1]
test ecx, ecx
je short loc_7a4bb9
push 1
call near ptr sub_784bd1
loc_7a4bb9:
add edi, 4
cmp edi, ebx
jb short loc_7a4ba5
loc_7a4bc0:
push dword ptr [esi + 0140h]
call near ptr _ZdlPv
push dword ptr [esi + 0144h]
call near ptr _ZdlPv
pop ecx
pop ecx
pop edi
mov ecx, esi
pop esi
pop ebx
jmp near ptr sub_7ad12b
.text ends
end
