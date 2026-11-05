.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
public sub_7af7a1
public loc_7af7b6
public loc_7af7ce
public loc_7af7d4
public loc_7af7f3
public loc_7af832
public loc_7af834
.text segment byte public use32 'CODE'
sub_7af7a1:
push ebx
mov ebx, ecx
mov ecx, dword ptr [ebx + 0A8h]
test ecx, ecx
push ebp
mov ebp, ecx
jne short loc_7af7b6
mov ebp, 0400h
loc_7af7b6:
mov edx, dword ptr [ebx + 0A4h]
mov eax, dword ptr [esp + 0Ch]
add edx, eax
cmp edx, ebp
jbe short loc_7af7d4
mov edx, dword ptr [ebx + 0A4h]
add eax, edx
loc_7af7ce:
add ebp, ebp
cmp eax, ebp
ja short loc_7af7ce
loc_7af7d4:
cmp ebp, ecx
je short loc_7af832
mov eax, ebp
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [esp + 0Ch], eax
jne short loc_7af7f3
mov eax, 08007000Eh
jmp short loc_7af834
loc_7af7f3:
mov ecx, dword ptr [ebx + 0A4h]
push esi
mov esi, dword ptr [ebx + 0A0h]
shl ecx, 2
push edi
mov edi, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
push dword ptr [ebx + 0A0h]
call near ptr _ZdlPv
mov eax, dword ptr [esp + 018h]
pop ecx
pop edi
mov dword ptr [ebx + 0A0h], eax
mov dword ptr [ebx + 0A8h], ebp
pop esi
loc_7af832:
xor eax, eax
loc_7af834:
pop ebp
pop ebx
ret 4
.text ends
end
