.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_782a0a
public loc_782abe
public loc_782ac0
.text segment byte public use32 'CODE'
sub_782a0a:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr sub_781efd
test eax, eax
je near ptr loc_782abe
mov eax, dword ptr [esi + 010h]
cmp eax, dword ptr [edi + 010h]
jne near ptr loc_782abe
mov eax, dword ptr [esi + 014h]
cmp eax, dword ptr [edi + 014h]
jne near ptr loc_782abe
mov eax, dword ptr [esi + 018h]
cmp eax, dword ptr [edi + 018h]
jne short loc_782abe
mov eax, dword ptr [esi + 038h]
cmp eax, dword ptr [edi + 038h]
jne short loc_782abe
mov eax, dword ptr [esi + 03Ch]
cmp eax, dword ptr [edi + 03Ch]
jne short loc_782abe
push dword ptr [edi + 01Ch]
push dword ptr [esi + 01Ch]
call near ptr sub_781f36
test eax, eax
je short loc_782abe
push dword ptr [edi + 020h]
push dword ptr [esi + 020h]
call near ptr sub_781f36
test eax, eax
je short loc_782abe
push dword ptr [edi + 024h]
push dword ptr [esi + 024h]
call near ptr sub_781f36
test eax, eax
je short loc_782abe
push dword ptr [edi + 028h]
push dword ptr [esi + 028h]
call near ptr sub_781f36
test eax, eax
je short loc_782abe
push dword ptr [edi + 02Ch]
push dword ptr [esi + 02Ch]
call near ptr sub_781f36
test eax, eax
je short loc_782abe
push dword ptr [edi + 030h]
push dword ptr [esi + 030h]
call near ptr sub_781f36
test eax, eax
je short loc_782abe
push dword ptr [edi + 034h]
push dword ptr [esi + 034h]
call near ptr sub_781f36
test eax, eax
je short loc_782abe
xor eax, eax
inc eax
jmp short loc_782ac0
loc_782abe:
xor eax, eax
loc_782ac0:
pop edi
pop esi
ret 4
.text ends
end
