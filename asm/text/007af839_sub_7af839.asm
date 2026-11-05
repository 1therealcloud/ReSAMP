.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErr_19:byte
extern aMaximumAddress:byte
extern aMaximumTempReg:byte
extern sub_7899a1:near
public sub_7af839
public loc_7af851
public loc_7af877
public loc_7af88c
public loc_7af8ac
public loc_7af8c2
public loc_7af8e1
public loc_7af8e7
public loc_7af907
public loc_7af919
public loc_7af91c
.text segment byte public use32 'CODE'
sub_7af839:
push ebp
mov ebp, esp
push ecx
push ecx
push esi
mov esi, dword ptr [ebp + 010h]
push edi
xor edi, edi
cmp esi, edi
mov dword ptr [ebp - 4], edi
mov dword ptr [ebp - 8], edi
je short loc_7af851
mov dword ptr [esi], edi
loc_7af851:
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [eax]
cmp dword ptr [ecx + 060h], edx
jne short loc_7af88c
mov eax, dword ptr [eax + 8]
xor edx, edx
cmp eax, dword ptr [ecx + 070h]
mov dword ptr [ebp - 4], edx
mov dword ptr [ebp - 8], eax
jb short loc_7af877
push offset aMaximumTempReg
push 01199h
jmp short loc_7af8ac
loc_7af877:
mov ecx, dword ptr [ecx + 08Ch]
cmp ecx, edi
je short loc_7af8e7
cmp eax, ecx
jb short loc_7af8e7
push 3
sub eax, ecx
pop edx
jmp short loc_7af8e7
loc_7af88c:
cmp dword ptr [ecx + 064h], edx
jne short loc_7af8c2
mov eax, dword ptr [eax + 8]
cmp eax, 1
push 3
pop edx
mov dword ptr [ebp - 4], edx
mov dword ptr [ebp - 8], eax
jb short loc_7af8e7
push offset aMaximumAddress
push 0119Ch
loc_7af8ac:
mov eax, dword ptr [ecx + 098h]
push dword ptr [eax + 034h]
push ecx
call near ptr sub_7899a1
mov eax, 088760B59h
jmp short loc_7af919
loc_7af8c2:
cmp dword ptr [ecx + 05Ch], edx
jne short loc_7af907
mov edx, dword ptr [ecx]
push esi
lea esi, [ebp - 4]
push esi
lea esi, [ebp - 8]
push esi
push eax
call dword ptr [edx + 070h]
test eax, eax
jge short loc_7af8e1
mov eax, 080004005h
jmp short loc_7af91c
loc_7af8e1:
mov edx, dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 8]
loc_7af8e7:
mov ecx, edx
or ecx, 0FFFFFFF8h
shl ecx, 014h
and edx, 018h
or ecx, edx
and eax, 07FFh
shl ecx, 8
or ecx, eax
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], ecx
xor eax, eax
jmp short loc_7af91c
loc_7af907:
push offset aInternalErr_19
push edi
push edi
push ecx
call near ptr sub_7899a1
mov eax, 080004005h
loc_7af919:
add esp, 010h
loc_7af91c:
pop edi
pop esi
leave
ret 0Ch
.text ends
end
