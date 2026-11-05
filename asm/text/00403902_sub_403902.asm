.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4036C1:near
extern _sub_403B7D:near
public _sub_403902
public loc_403935
public loc_403963
public loc_403965
public loc_403996
public loc_4039d5
public loc_4039e3
public loc_403a1e
public loc_403a43
public loc_403a58
public loc_403a6a
public loc_403a7d
public loc_403aa8
public loc_403abe
public loc_403ad2
public loc_403ae0
.text segment byte public use32 'CODE'
_sub_403902:
sub esp, 090h
mov eax, dword ptr [esp + 098h]
push ebx
mov ebx, dword ptr [esp + 098h]
push ebp
lea ebp, [eax + 7]
push esi
shr ebp, 3
and eax, 7
push edi
mov dword ptr [esp + 028h], ebp
mov dword ptr [esp + 020h], eax
jne short loc_403935
mov dword ptr [esp + 020h], 8
loc_403935:
xor edx, edx
cmp ebp, 1
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], edx
jbe near ptr loc_403a1e
lea eax, [ebp - 2]
xor esi, esi
cmp eax, edx
mov dword ptr [esp + 024h], esi
jbe near ptr loc_403a1e
jmp short loc_403965
loc_403963:
xor edx, edx
loc_403965:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [ebx + 4]
cmp esi, edx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], ecx
jne short loc_4039d5
push edx
lea edx, [esp + 034h]
push edx
push ebx
call near ptr _sub_403B7D
mov esi, dword ptr [esp + 03Ch]
add esp, 0Ch
mov dword ptr [esp + 038h], esi
lea eax, [esp + 038h]
mov edi, 019h
loc_403996:
mov ecx, dword ptr [eax]
mov edx, dword ptr [esp + 034h]
add ecx, edx
mov ebp, esi
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [eax]
and edx, 01Fh
mov ecx, 020h
sub ecx, edx
add eax, 4
shl ebp, cl
mov ecx, edx
mov edx, ebp
mov ebp, esi
shr ebp, cl
or edx, ebp
mov ebp, dword ptr [esp + 03Ch]
xor ebp, edx
dec edi
mov dword ptr [esp + 03Ch], ebp
jne short loc_403996
mov ebp, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 024h]
jmp short loc_4039e3
loc_4039d5:
lea eax, [esp + 038h]
push eax
push ebx
call near ptr _sub_4036C1
add esp, 8
loc_4039e3:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [ebx]
mov eax, dword ptr [ebx + 4]
xor edx, ecx
mov dword ptr [ebx], edx
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 01Ch]
xor eax, edx
mov dword ptr [ebx + 4], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 010h], eax
add ebx, 8
inc esi
lea eax, [ebp - 2]
cmp esi, eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 024h], esi
jb near ptr loc_403963
xor edx, edx
loc_403a1e:
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 010h], edx
cmp ecx, edx
mov dword ptr [esp + 014h], edx
jbe short loc_403a43
mov eax, ecx
lea esi, [ebx + 8]
lea edi, [esp + 010h]
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_403a43:
cmp ebp, 1
jne short loc_403a58
push edx
push edx
push ebx
call near ptr _sub_403B7D
add esp, 0Ch
jmp near ptr loc_403ae0
loc_403a58:
cmp ebp, 2
jne short loc_403a6a
push edx
push edx
push ebx
call near ptr _sub_403B7D
add esp, 0Ch
jmp short loc_403a7d
loc_403a6a:
lea ecx, [esp + 038h]
push ecx
push ebx
call near ptr _sub_4036C1
add esp, 8
cmp ebp, 1
jbe short loc_403ae0
loc_403a7d:
mov edx, dword ptr [ebx]
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 4]
mov edi, dword ptr [esp + 020h]
xor esi, edx
mov edx, dword ptr [esp + 014h]
xor edx, eax
xor eax, eax
test edi, edi
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 014h], edx
jbe short loc_403abe
mov ecx, ebx
lea edx, [esp + 010h]
sub ecx, edx
loc_403aa8:
mov dl, byte ptr [ebx + eax*1 + 8]
lea esi, [esp + eax*1 + 010h]
inc eax
mov byte ptr [ecx + esi*1], dl
mov dl, byte ptr [esi]
mov byte ptr [ebx + eax*1 + 7], dl
cmp eax, edi
jb short loc_403aa8
loc_403abe:
cmp ebp, 2
jne short loc_403ad2
push 0
push 0
push ebx
call near ptr _sub_403B7D
add esp, 0Ch
jmp short loc_403ae0
loc_403ad2:
lea eax, [esp + 038h]
push eax
push ebx
call near ptr _sub_4036C1
add esp, 8
loc_403ae0:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [ebx]
mov eax, dword ptr [ebx + 4]
xor edx, ecx
mov dword ptr [ebx], edx
mov edx, dword ptr [esp + 01Ch]
xor eax, edx
pop edi
pop esi
mov dword ptr [ebx + 4], eax
pop ebp
xor eax, eax
pop ebx
add esp, 090h
ret
.text ends
end
