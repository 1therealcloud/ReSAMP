.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __aulldvrm
public loc_8335a1
public loc_8335af
public loc_8335dd
public loc_8335e6
public loc_8335e8
.text segment byte public use32 'CODE'
__aulldvrm:
push esi
mov eax, dword ptr [esp + 014h]
or eax, eax
jne short loc_8335a1
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
xor edx, edx
div ecx
mov ebx, eax
mov eax, dword ptr [esp + 8]
div ecx
mov esi, eax
mov eax, ebx
mul dword ptr [esp + 010h]
mov ecx, eax
mov eax, esi
mul dword ptr [esp + 010h]
add edx, ecx
jmp short loc_8335e8
loc_8335a1:
mov ecx, eax
mov ebx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
loc_8335af:
shr ecx, 1
rcr ebx, 1
shr edx, 1
rcr eax, 1
or ecx, ecx
jne short loc_8335af
div ebx
mov esi, eax
mul dword ptr [esp + 014h]
mov ecx, eax
mov eax, dword ptr [esp + 010h]
mul esi
add edx, ecx
jb short loc_8335dd
cmp edx, dword ptr [esp + 0Ch]
ja short loc_8335dd
jb short loc_8335e6
cmp eax, dword ptr [esp + 8]
jbe short loc_8335e6
loc_8335dd:
dec esi
sub eax, dword ptr [esp + 010h]
sbb edx, dword ptr [esp + 014h]
loc_8335e6:
xor ebx, ebx
loc_8335e8:
sub eax, dword ptr [esp + 8]
sbb edx, dword ptr [esp + 0Ch]
neg edx
neg eax
sbb edx, 0
mov ecx, edx
mov edx, ebx
mov ebx, ecx
mov ecx, eax
mov eax, esi
pop esi
ret 010h
.text ends
end
