.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d3010:near
extern sub_7debd0:near
public sub_7d2330
public loc_7d2383
public loc_7d2401
.text segment byte public use32 'CODE'
sub_7d2330:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
je near ptr loc_7d2401
mov ebx, dword ptr [esp + 014h]
test ebx, ebx
je near ptr loc_7d2401
mov ebp, dword ptr [esp + 018h]
test ebp, ebp
je near ptr loc_7d2401
mov eax, dword ptr [esp + 020h]
test eax, eax
je near ptr loc_7d2401
push edi
mov edi, ebp
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
push ecx
push esi
call near ptr sub_7debd0
mov edx, eax
add esp, 8
mov dword ptr [esp + 018h], edx
mov eax, ebp
sub edx, ebp
loc_7d2383:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_7d2383
mov ebp, dword ptr [esp + 028h]
push ebp
push esi
call near ptr sub_7debd0
mov esi, dword ptr [esp + 02Ch]
mov ecx, ebp
mov dword ptr [esp + 024h], eax
mov edi, eax
mov eax, ecx
push 0
shr ecx, 2
rep movsd
mov ecx, eax
push 010h
and ecx, 3
push ebx
rep movsb
mov ecx, dword ptr [esp + 028h]
push ecx
call near ptr sub_7d3010
mov cl, byte ptr [esp + 038h]
mov eax, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 030h]
mov byte ptr [ebx + 0D0h], cl
mov ecx, dword ptr [ebx + 0B8h]
mov dword ptr [ebx + 0C8h], eax
mov eax, dword ptr [ebx + 8]
add esp, 018h
or ecx, 010h
or ah, 010h
mov dword ptr [ebx + 0CCh], ebp
mov dword ptr [ebx + 0C4h], edx
mov dword ptr [ebx + 0B8h], ecx
mov dword ptr [ebx + 8], eax
pop edi
loc_7d2401:
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
