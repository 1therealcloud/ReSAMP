.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_78350c
public loc_783550
public loc_783552
.text segment byte public use32 'CODE'
sub_78350c:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr sub_781efd
test eax, eax
je short loc_783550
push dword ptr [edi + 010h]
push dword ptr [esi + 010h]
call near ptr sub_781f36
test eax, eax
je short loc_783550
push dword ptr [edi + 014h]
push dword ptr [esi + 014h]
call near ptr sub_781f36
test eax, eax
je short loc_783550
push dword ptr [edi + 018h]
push dword ptr [esi + 018h]
call near ptr sub_781f36
test eax, eax
je short loc_783550
xor eax, eax
inc eax
jmp short loc_783552
loc_783550:
xor eax, eax
loc_783552:
pop edi
pop esi
ret 4
.text ends
end
