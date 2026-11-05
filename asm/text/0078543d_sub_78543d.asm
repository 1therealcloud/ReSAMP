.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public sub_78543d
public loc_785453
public loc_7854da
public loc_7854df
.text segment byte public use32 'CODE'
sub_78543d:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
test ebp, ebp
mov ebx, ecx
jne short loc_785453
mov eax, 080004005h
jmp near ptr loc_7854df
loc_785453:
mov eax, dword ptr [ebp]
mov dword ptr [ebx], eax
mov eax, dword ptr [ebp + 4]
mov dword ptr [ebx + 4], eax
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebx + 0Ch], eax
mov eax, dword ptr [ebx + 4]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebx + 8], eax
je short loc_7854da
mov eax, dword ptr [ebx + 0Ch]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebx + 010h], eax
je short loc_7854da
mov ecx, dword ptr [ebx + 4]
shl ecx, 2
mov eax, ecx
shr ecx, 2
push esi
mov esi, dword ptr [ebp + 8]
push edi
mov edi, dword ptr [ebx + 8]
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx + 0Ch]
mov esi, dword ptr [ebp + 010h]
mov edi, dword ptr [ebx + 010h]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebp + 024h]
mov dword ptr [ebx + 024h], eax
mov eax, dword ptr [ebp + 02Ch]
mov dword ptr [ebx + 02Ch], eax
mov eax, dword ptr [ebp + 034h]
pop edi
mov dword ptr [ebx + 034h], eax
xor eax, eax
pop esi
jmp short loc_7854df
loc_7854da:
mov eax, 08007000Eh
loc_7854df:
pop ebp
pop ebx
ret 4
.text ends
end
