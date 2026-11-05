.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __shift:near
extern _memset:near
extern unk_8e37d4:byte
public __cftof2
public loc_826cea
public loc_826cf6
public loc_826d0d
public loc_826d0f
public loc_826d38
public loc_826d3b
public loc_826d51
.text segment byte public use32 'CODE'
__cftof2:
push ebp
mov ebp, esp
push ebx
push esi
mov esi, eax
mov eax, dword ptr [esi + 4]
dec eax
cmp byte ptr [ebp + 010h], 0
push edi
je short loc_826cea
cmp eax, dword ptr [ebp + 0Ch]
jne short loc_826cea
xor ecx, ecx
cmp dword ptr [esi], 02Dh
sete cl
add ecx, eax
add ecx, dword ptr [ebp + 8]
mov eax, ecx
mov byte ptr [eax], 030h
and byte ptr [eax + 1], 0
loc_826cea:
cmp dword ptr [esi], 02Dh
mov ebx, dword ptr [ebp + 8]
jne short loc_826cf6
mov byte ptr [ebx], 02Dh
inc ebx
loc_826cf6:
mov eax, dword ptr [esi + 4]
xor edi, edi
inc edi
test eax, eax
jg short loc_826d0d
mov eax, ebx
call near ptr __shift
mov byte ptr [ebx], 030h
inc ebx
jmp short loc_826d0f
loc_826d0d:
add ebx, eax
loc_826d0f:
cmp dword ptr [ebp + 0Ch], 0
jle short loc_826d51
mov eax, ebx
call near ptr __shift
mov al, byte ptr ds:[unk_8e37d4]
mov byte ptr [ebx], al
mov esi, dword ptr [esi + 4]
inc ebx
test esi, esi
jge short loc_826d51
neg esi
cmp byte ptr [ebp + 010h], 0
jne short loc_826d38
cmp dword ptr [ebp + 0Ch], esi
jl short loc_826d3b
loc_826d38:
mov dword ptr [ebp + 0Ch], esi
loc_826d3b:
mov edi, dword ptr [ebp + 0Ch]
mov eax, ebx
call near ptr __shift
push edi
push 030h
push ebx
call near ptr _memset
add esp, 0Ch
loc_826d51:
mov eax, dword ptr [ebp + 8]
pop edi
pop esi
pop ebx
pop ebp
ret
.text ends
end
