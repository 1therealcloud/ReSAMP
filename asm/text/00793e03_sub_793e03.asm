.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aNonMatrixTypes:byte
extern sub_7921dc:near
extern sub_7925f1:near
public sub_793e03
public loc_793e23
public loc_793e42
public loc_793e5b
public loc_793e62
public loc_793e73
public loc_793e84
public loc_793e86
public loc_793e8c
.text segment byte public use32 'CODE'
sub_793e03:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr [eax + 010h]
test esi, 0200h
push edi
mov edi, dword ptr [esp + 014h]
mov ebx, ecx
je short loc_793e23
push 1
push edi
call near ptr sub_7925f1
loc_793e23:
test edi, edi
je short loc_793e8c
cmp dword ptr [edi + 4], 8
jne short loc_793e8c
cmp dword ptr [edi + 010h], 2
jne short loc_793e8c
mov eax, 0C00h
db 085h,0F0h ; test eax, esi
jne short loc_793e42
mov ecx, dword ptr [ebx + 4]
or esi, dword ptr [ecx + 024h]
loc_793e42:
db 085h,0F0h ; test eax, esi
mov ecx, 0400h
mov edx, 0800h
jne short loc_793e62
mov ebx, dword ptr [ebx]
test bl, 010h
je short loc_793e5b
or esi, ecx
jmp short loc_793e62
loc_793e5b:
test bl, 020h
je short loc_793e62
or esi, edx
loc_793e62:
db 085h,0F1h ; test ecx, esi
je short loc_793e73
mov eax, dword ptr [edi + 020h]
and eax, 0FFFFF7FFh
or eax, ecx
mov dword ptr [edi + 020h], eax
loc_793e73:
db 085h,0F2h ; test edx, esi
je short loc_793e84
mov eax, dword ptr [edi + 020h]
and eax, 0FFFFFBFFh
or eax, edx
mov dword ptr [edi + 020h], eax
loc_793e84:
xor eax, eax
loc_793e86:
pop edi
pop esi
pop ebx
ret 8
loc_793e8c:
test esi, 0C00h
je short loc_793e84
push offset aNonMatrixTypes
push 0C05h
lea eax, [ebx + 020h]
push eax
push ebx
call near ptr sub_7921dc
add esp, 010h
mov eax, 080004005h
jmp short loc_793e86
.text ends
end
