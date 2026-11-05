.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_782c8d
public loc_782d2f
public loc_782d31
.text segment byte public use32 'CODE'
sub_782c8d:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr sub_781efd
test eax, eax
je near ptr loc_782d2f
mov eax, dword ptr [esi + 010h]
cmp eax, dword ptr [edi + 010h]
jne near ptr loc_782d2f
mov eax, dword ptr [esi + 014h]
cmp eax, dword ptr [edi + 014h]
jne short loc_782d2f
mov eax, dword ptr [esi + 018h]
cmp eax, dword ptr [edi + 018h]
jne short loc_782d2f
mov eax, dword ptr [esi + 01Ch]
cmp eax, dword ptr [edi + 01Ch]
jne short loc_782d2f
mov eax, dword ptr [esi + 034h]
cmp eax, dword ptr [edi + 034h]
jne short loc_782d2f
push dword ptr [edi + 020h]
push dword ptr [esi + 020h]
call near ptr sub_781f36
test eax, eax
je short loc_782d2f
push dword ptr [edi + 024h]
push dword ptr [esi + 024h]
call near ptr sub_781f36
test eax, eax
je short loc_782d2f
push dword ptr [edi + 028h]
push dword ptr [esi + 028h]
call near ptr sub_781f36
test eax, eax
je short loc_782d2f
push dword ptr [edi + 02Ch]
push dword ptr [esi + 02Ch]
call near ptr sub_781f36
test eax, eax
je short loc_782d2f
push dword ptr [edi + 030h]
push dword ptr [esi + 030h]
call near ptr sub_781f36
test eax, eax
je short loc_782d2f
mov ecx, dword ptr [esi + 034h]
mov edi, dword ptr [edi + 038h]
mov esi, dword ptr [esi + 038h]
shl ecx, 2
xor eax, eax
repe cmpsb
sete al
jmp short loc_782d31
loc_782d2f:
xor eax, eax
loc_782d31:
pop edi
pop esi
ret 4
.text ends
end
