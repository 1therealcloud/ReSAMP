.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _strrchr
public loc_8214b7
public loc_8214b9
.text segment byte public use32 'CODE'
_strrchr:
push ebp
mov ebp, esp
push edi
mov edi, dword ptr [ebp + 8]
xor eax, eax
or ecx, 0FFFFFFFFh
repne scasb
add ecx, 1
neg ecx
sub edi, 1
mov al, byte ptr [ebp + 0Ch]
std
repne scasb
add edi, 1
cmp byte ptr [edi], al
je short loc_8214b7
xor eax, eax
jmp short loc_8214b9
loc_8214b7:
mov eax, edi
loc_8214b9:
cld
pop edi
leave
ret
.text ends
end
