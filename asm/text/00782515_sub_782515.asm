.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_782515
public loc_782581
public loc_782583
.text segment byte public use32 'CODE'
sub_782515:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr sub_781efd
test eax, eax
je short loc_782581
mov eax, dword ptr [esi + 010h]
cmp eax, dword ptr [edi + 010h]
jne short loc_782581
mov eax, dword ptr [esi + 020h]
cmp eax, dword ptr [edi + 020h]
jne short loc_782581
mov eax, dword ptr [esi + 024h]
cmp eax, dword ptr [edi + 024h]
jne short loc_782581
mov eax, dword ptr [esi + 028h]
cmp eax, dword ptr [edi + 028h]
jne short loc_782581
mov eax, dword ptr [esi + 02Ch]
cmp eax, dword ptr [edi + 02Ch]
jne short loc_782581
push dword ptr [edi + 014h]
push dword ptr [esi + 014h]
call near ptr sub_781f36
test eax, eax
je short loc_782581
push dword ptr [edi + 018h]
push dword ptr [esi + 018h]
call near ptr sub_781f36
test eax, eax
je short loc_782581
push dword ptr [edi + 01Ch]
push dword ptr [esi + 01Ch]
call near ptr sub_781f36
test eax, eax
je short loc_782581
xor eax, eax
inc eax
jmp short loc_782583
loc_782581:
xor eax, eax
loc_782583:
pop edi
pop esi
ret 4
.text ends
end
