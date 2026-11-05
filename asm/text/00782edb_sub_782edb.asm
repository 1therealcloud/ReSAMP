.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_782edb
public loc_782f45
public loc_782f47
.text segment byte public use32 'CODE'
sub_782edb:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr sub_781efd
test eax, eax
je short loc_782f45
mov eax, dword ptr [esi + 010h]
cmp eax, dword ptr [edi + 010h]
jne short loc_782f45
push dword ptr [edi + 014h]
push dword ptr [esi + 014h]
call near ptr sub_781f36
test eax, eax
je short loc_782f45
push dword ptr [edi + 018h]
push dword ptr [esi + 018h]
call near ptr sub_781f36
test eax, eax
je short loc_782f45
push dword ptr [edi + 01Ch]
push dword ptr [esi + 01Ch]
call near ptr sub_781f36
test eax, eax
je short loc_782f45
push dword ptr [edi + 020h]
push dword ptr [esi + 020h]
call near ptr sub_781f36
test eax, eax
je short loc_782f45
push dword ptr [edi + 024h]
push dword ptr [esi + 024h]
call near ptr sub_781f36
test eax, eax
je short loc_782f45
xor eax, eax
inc eax
jmp short loc_782f47
loc_782f45:
xor eax, eax
loc_782f47:
pop edi
pop esi
ret 4
.text ends
end
