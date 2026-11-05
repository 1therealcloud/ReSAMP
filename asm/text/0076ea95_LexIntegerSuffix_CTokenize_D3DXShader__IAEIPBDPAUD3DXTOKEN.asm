.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _tolower:near
public ?LexIntegerSuffix@CTokenize@D3DXShader@@IAEIPBDPAUD3DXTOKEN@2@@Z
public loc_76eab0
public loc_76eace
public loc_76eaea
public loc_76eaf0
public loc_76eb05
public loc_76eb11
.text segment byte public use32 'CODE'
?LexIntegerSuffix@CTokenize@D3DXShader@@IAEIPBDPAUD3DXTOKEN@2@@Z:
push ebp
mov ebp, esp
push ecx
and dword ptr [ebp - 4], 0
push ebx
mov ebx, dword ptr [ebp + 8]
and dword ptr [ebp + 8], 0
push esi
mov esi, ecx
cmp ebx, dword ptr [esi + 4]
push edi
mov edi, ebx
jae short loc_76eaf0
loc_76eab0:
cmp dword ptr [ebp + 8], 0
jne short loc_76eace
movsx eax, byte ptr [edi]
push eax
call near ptr _tolower
cmp eax, 075h
pop ecx
jne short loc_76eace
mov dword ptr [ebp + 8], 1
jmp short loc_76eaea
loc_76eace:
cmp dword ptr [ebp - 4], 0
jne short loc_76eaf0
movsx eax, byte ptr [edi]
push eax
call near ptr _tolower
cmp eax, 06Ch
pop ecx
jne short loc_76eaf0
mov dword ptr [ebp - 4], 1
loc_76eaea:
inc edi
cmp edi, dword ptr [esi + 4]
jb short loc_76eab0
loc_76eaf0:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_76eb11
cmp dword ptr [ebp + 8], 0
je short loc_76eb05
mov dword ptr [eax], 4
jmp short loc_76eb11
loc_76eb05:
cmp dword ptr [ebp - 4], 0
je short loc_76eb11
mov dword ptr [eax], 3
loc_76eb11:
mov eax, edi
pop edi
pop esi
sub eax, ebx
pop ebx
leave
ret 8
.text ends
end
