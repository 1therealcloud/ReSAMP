.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_781fdd
public loc_781ff3
public loc_78201e
public loc_782022
public loc_78202d
public loc_782030
public loc_782031
.text segment byte public use32 'CODE'
sub_781fdd:
push edi
mov edi, dword ptr [esp + 8]
push edi
call near ptr sub_781efd
test eax, eax
je short loc_782031
test ecx, ecx
push esi
mov esi, ecx
je short loc_78202d
loc_781ff3:
cmp dword ptr [esi + 4], 1
jne short loc_782022
test edi, edi
je short loc_78201e
cmp dword ptr [edi + 4], 1
jne short loc_78201e
push dword ptr [edi + 8]
push dword ptr [esi + 8]
call near ptr sub_781f36
test eax, eax
je short loc_78201e
mov esi, dword ptr [esi + 0Ch]
test esi, esi
mov edi, dword ptr [edi + 0Ch]
jne short loc_781ff3
jmp short loc_78202d
loc_78201e:
xor eax, eax
jmp short loc_782030
loc_782022:
push edi
push esi
call near ptr sub_781f36
test eax, eax
je short loc_78201e
loc_78202d:
xor eax, eax
inc eax
loc_782030:
pop esi
loc_782031:
pop edi
ret 4
.text ends
end
