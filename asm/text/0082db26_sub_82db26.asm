.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___initmbctable:near
extern __imp__GetModuleFileNameA@12:byte
extern _malloc:near
extern _parse_cmdline:near
extern unk_c9ac1c:byte
extern unk_c9ac20:byte
extern unk_c9ac38:byte
extern unk_c9add8:byte
extern unk_c9aedc:byte
extern unk_c9c414:byte
extern unk_c9d430:byte
public sub_82db26
public loc_82db3d
public loc_82db6c
public loc_82db6e
public loc_82db9e
public loc_82dbc3
.text segment byte public use32 'CODE'
sub_82db26:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
push edi
xor edi, edi
cmp dword ptr ds:[unk_c9d430], edi
jne short loc_82db3d
call near ptr ___initmbctable
loc_82db3d:
and byte ptr ds:[unk_c9aedc], 0
push 0104h
mov esi, offset unk_c9add8
push esi
push edi
call dword ptr ds:[__imp__GetModuleFileNameA@12]
mov eax, dword ptr ds:[unk_c9c414]
cmp eax, edi
mov dword ptr ds:[unk_c9ac38], esi
je short loc_82db6c
cmp byte ptr [eax], 0
mov ebx, eax
jne short loc_82db6e
loc_82db6c:
mov ebx, esi
loc_82db6e:
lea eax, [ebp - 4]
push eax
push edi
lea esi, [ebp - 8]
xor ecx, ecx
mov eax, ebx
call near ptr _parse_cmdline
mov esi, dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 8]
shl esi, 2
add eax, esi
push eax
call near ptr _malloc
mov edi, eax
add esp, 0Ch
test edi, edi
jne short loc_82db9e
or eax, 0FFFFFFFFh
jmp short loc_82dbc3
loc_82db9e:
lea eax, [ebp - 4]
push eax
lea ecx, [esi + edi*1]
push edi
lea esi, [ebp - 8]
mov eax, ebx
call near ptr _parse_cmdline
mov eax, dword ptr [ebp - 4]
dec eax
pop ecx
mov dword ptr ds:[unk_c9ac1c], eax
pop ecx
mov dword ptr ds:[unk_c9ac20], edi
xor eax, eax
loc_82dbc3:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
