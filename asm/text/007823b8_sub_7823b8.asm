.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_7823b8
public loc_7823fd
public loc_7823ff
.text segment byte public use32 'CODE'
sub_7823b8:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr sub_781efd
test eax, eax
je short loc_7823fd
mov eax, dword ptr [esi + 010h]
cmp eax, dword ptr [edi + 010h]
jne short loc_7823fd
mov eax, dword ptr [esi + 014h]
cmp eax, dword ptr [edi + 014h]
jne short loc_7823fd
push dword ptr [edi + 018h]
push dword ptr [esi + 018h]
call near ptr sub_781f36
test eax, eax
je short loc_7823fd
push dword ptr [edi + 01Ch]
push dword ptr [esi + 01Ch]
call near ptr sub_781f36
test eax, eax
je short loc_7823fd
xor eax, eax
inc eax
jmp short loc_7823ff
loc_7823fd:
xor eax, eax
loc_7823ff:
pop edi
pop esi
ret 4
.text ends
end
