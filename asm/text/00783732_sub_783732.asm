.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_783732
public loc_783767
public loc_783769
.text segment byte public use32 'CODE'
sub_783732:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr sub_781efd
test eax, eax
je short loc_783767
push dword ptr [edi + 010h]
push dword ptr [esi + 010h]
call near ptr sub_781f36
test eax, eax
je short loc_783767
push dword ptr [edi + 014h]
push dword ptr [esi + 014h]
call near ptr sub_781f36
test eax, eax
je short loc_783767
xor eax, eax
inc eax
jmp short loc_783769
loc_783767:
xor eax, eax
loc_783769:
pop edi
pop esi
ret 4
.text ends
end
