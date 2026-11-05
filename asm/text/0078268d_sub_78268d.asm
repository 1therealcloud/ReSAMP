.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_78268d
public loc_7826ca
public loc_7826cc
.text segment byte public use32 'CODE'
sub_78268d:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr sub_781efd
test eax, eax
je short loc_7826ca
mov eax, dword ptr [esi + 010h]
cmp eax, dword ptr [edi + 010h]
jne short loc_7826ca
push dword ptr [edi + 014h]
push dword ptr [esi + 014h]
call near ptr sub_781f36
test eax, eax
je short loc_7826ca
push dword ptr [edi + 018h]
push dword ptr [esi + 018h]
call near ptr sub_781f36
test eax, eax
je short loc_7826ca
xor eax, eax
inc eax
jmp short loc_7826cc
loc_7826ca:
xor eax, eax
loc_7826cc:
pop edi
pop esi
ret 4
.text ends
end
