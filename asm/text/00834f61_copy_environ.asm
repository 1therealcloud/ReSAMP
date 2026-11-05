.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __amsg_exit:near
extern __strdup:near
extern _malloc:near
public _copy_environ
public loc_834f6f
public loc_834f74
public loc_834f7d
public loc_834f9e
public loc_834fa4
public loc_834fb5
.text segment byte public use32 'CODE'
_copy_environ:
push ebp
mov ebp, esp
push ecx
xor ecx, ecx
test edi, edi
mov eax, edi
jne short loc_834f6f
leave
ret
loc_834f6f:
cmp dword ptr [edi], 0
je short loc_834f7d
loc_834f74:
add eax, 4
inc ecx
cmp dword ptr [eax], 0
jne short loc_834f74
loc_834f7d:
push ebx
lea eax, [ecx*4 + 4]
push esi
push eax
call near ptr _malloc
mov esi, eax
test esi, esi
pop ecx
mov dword ptr [ebp - 4], esi
jne short loc_834f9e
push 9
call near ptr __amsg_exit
pop ecx
loc_834f9e:
mov eax, dword ptr [edi]
mov ebx, edi
jmp short loc_834fb5
loc_834fa4:
push eax
call near ptr __strdup
mov dword ptr [esi], eax
add esi, 4
add ebx, 4
mov eax, dword ptr [ebx]
pop ecx
loc_834fb5:
test eax, eax
jne short loc_834fa4
and dword ptr [esi], eax
mov eax, dword ptr [ebp - 4]
pop esi
pop ebx
leave
ret
.text ends
end
