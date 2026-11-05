.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eae40
public loc_5eae53
public loc_5eae62
public loc_5eae6e
.text segment byte public use32 'CODE'
sub_5eae40:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 0Ch]
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp edx, ebx
je short loc_5eae6e
push esi
push edi
loc_5eae53:
test eax, eax
je short loc_5eae62
mov ecx, 5
mov esi, edx
mov edi, eax
rep movsd
loc_5eae62:
add edx, 014h
add eax, 014h
cmp edx, ebx
jne short loc_5eae53
pop edi
pop esi
loc_5eae6e:
pop ebx
ret
.text ends
end
