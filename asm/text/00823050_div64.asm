.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _div64
public loc_823072
public loc_823080
public loc_8230ae
public loc_8230af
public loc_8230b3
.text segment byte public use32 'CODE'
_div64:
push ebx
push esi
mov eax, dword ptr [esp + 018h]
or eax, eax
jne short loc_823072
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
xor edx, edx
div ecx
mov ebx, eax
mov eax, dword ptr [esp + 0Ch]
div ecx
mov edx, ebx
jmp short loc_8230b3
loc_823072:
mov ecx, eax
mov ebx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
loc_823080:
shr ecx, 1
rcr ebx, 1
shr edx, 1
rcr eax, 1
or ecx, ecx
jne short loc_823080
div ebx
mov esi, eax
mul dword ptr [esp + 018h]
mov ecx, eax
mov eax, dword ptr [esp + 014h]
mul esi
add edx, ecx
jb short loc_8230ae
cmp edx, dword ptr [esp + 010h]
ja short loc_8230ae
jb short loc_8230af
cmp eax, dword ptr [esp + 0Ch]
jbe short loc_8230af
loc_8230ae:
dec esi
loc_8230af:
xor edx, edx
mov eax, esi
loc_8230b3:
pop esi
pop ebx
ret 010h
.text ends
end
