.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public strncmp
public loc_821500
public loc_821502
.text segment byte public use32 'CODE'
strncmp:
push ebp
mov ebp, esp
push edi
push esi
push ebx
mov ecx, dword ptr [ebp + 010h]
jecxz loc_821502
mov ebx, ecx
mov edi, dword ptr [ebp + 8]
mov esi, edi
xor eax, eax
repne scasb
neg ecx
add ecx, ebx
mov edi, esi
mov esi, dword ptr [ebp + 0Ch]
repe cmpsb
mov al, byte ptr [esi - 1]
xor ecx, ecx
cmp al, byte ptr [edi - 1]
ja short loc_821500
je short loc_821502
sub ecx, 2
loc_821500:
not ecx
loc_821502:
mov eax, ecx
pop ebx
pop esi
pop edi
leave
ret
.text ends
end
