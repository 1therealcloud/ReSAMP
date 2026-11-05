.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __shift:near
extern _strcpy_0:near
extern aE000:byte
extern unk_8e37d4:byte
public __cftoe2
public loc_826bc4
public loc_826bd1
public loc_826be8
public loc_826c0d
public loc_826c21
public loc_826c31
public loc_826c41
public loc_826c44
.text segment byte public use32 'CODE'
__cftoe2:
push ebp
mov ebp, esp
cmp byte ptr [ebp + 010h], 0
push esi
mov esi, eax
je short loc_826bc4
xor eax, eax
cmp dword ptr [ebp + 8], eax
push edi
setg al
xor ecx, ecx
cmp dword ptr [esi], 02Dh
sete cl
mov edi, eax
add ecx, ebx
mov eax, ecx
call near ptr __shift
pop edi
loc_826bc4:
cmp dword ptr [esi], 02Dh
mov eax, ebx
jne short loc_826bd1
mov byte ptr [ebx], 02Dh
lea eax, [ebx + 1]
loc_826bd1:
cmp dword ptr [ebp + 8], 0
jle short loc_826be8
lea ecx, [eax + 1]
mov dl, byte ptr [ecx]
mov byte ptr [eax], dl
mov eax, ecx
mov cl, byte ptr ds:[unk_8e37d4]
mov byte ptr [eax], cl
loc_826be8:
xor ecx, ecx
cmp byte ptr [ebp + 010h], cl
push offset aE000
sete cl
add ecx, eax
add ecx, dword ptr [ebp + 8]
push ecx
call near ptr _strcpy_0
cmp dword ptr [ebp + 0Ch], 0
pop ecx
pop ecx
mov ecx, eax
je short loc_826c0d
mov byte ptr [ecx], 045h
loc_826c0d:
mov eax, dword ptr [esi + 0Ch]
inc ecx
cmp byte ptr [eax], 030h
je short loc_826c44
mov eax, dword ptr [esi + 4]
dec eax
jns short loc_826c21
neg eax
mov byte ptr [ecx], 02Dh
loc_826c21:
inc ecx
cmp eax, 064h
jl short loc_826c31
cdq
push 064h
pop esi
idiv esi
add byte ptr [ecx], al
mov eax, edx
loc_826c31:
inc ecx
cmp eax, 0Ah
jl short loc_826c41
cdq
push 0Ah
pop esi
idiv esi
add byte ptr [ecx], al
mov eax, edx
loc_826c41:
add byte ptr [ecx + 1], al
loc_826c44:
mov eax, ebx
pop esi
pop ebp
ret
.text ends
end
