.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
extern sub_7820b8:near
public sub_7830aa
public loc_78311d
public loc_78311f
.text segment byte public use32 'CODE'
sub_7830aa:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr sub_781efd
test eax, eax
je short loc_78311d
mov eax, dword ptr [esi + 014h]
cmp eax, dword ptr [edi + 014h]
jne short loc_78311d
mov eax, dword ptr [esi + 018h]
cmp eax, dword ptr [edi + 018h]
jne short loc_78311d
mov eax, dword ptr [esi + 01Ch]
cmp eax, dword ptr [edi + 01Ch]
jne short loc_78311d
mov eax, dword ptr [esi + 028h]
cmp eax, dword ptr [edi + 028h]
jne short loc_78311d
lea eax, [edi + 030h]
lea ecx, [esi + 030h]
call near ptr sub_7820b8
test eax, eax
je short loc_78311d
push dword ptr [edi + 010h]
push dword ptr [esi + 010h]
call near ptr sub_781f36
test eax, eax
je short loc_78311d
push dword ptr [edi + 020h]
push dword ptr [esi + 020h]
call near ptr sub_781f36
test eax, eax
je short loc_78311d
push dword ptr [edi + 024h]
push dword ptr [esi + 024h]
call near ptr sub_781f36
test eax, eax
je short loc_78311d
xor eax, eax
inc eax
jmp short loc_78311f
loc_78311d:
xor eax, eax
loc_78311f:
pop edi
pop esi
ret 4
.text ends
end
