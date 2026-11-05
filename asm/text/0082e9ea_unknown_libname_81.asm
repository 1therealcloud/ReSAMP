.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __XcptActTab:byte
extern ___doserrno:near
extern __errno:near
extern __getptd:near
extern __imp__GetLastError@0:byte
extern __imp__SetConsoleCtrlHandler@8:byte
extern __local_unwind2:near
extern __lock:near
extern __try:near
extern __unlock:near
extern _ctrlevent_capture@4:near
extern _malloc:near
extern _siglookup:near
extern sub_8266f0:near
extern sub_82eb93:near
extern unk_88c290:byte
extern unk_8e3590:byte
extern unk_8e3594:byte
extern unk_c9aee4:byte
extern unk_c9aee8:byte
extern unk_c9aeec:byte
extern unk_c9aef0:byte
extern unk_c9aef4:byte
public unknown_libname_81
public loc_82ea4e
public loc_82ea86
public loc_82ea9b
public loc_82eabb
public loc_82eac5
public loc_82eadb
public loc_82eafc
public loc_82eb1d
public loc_82eb41
public loc_82eb4f
public loc_82eb55
public loc_82eb65
public loc_82eb75
public loc_82eb83
public loc_82eb8f
.text segment byte public use32 'CODE'
unknown_libname_81:
call near ptr __getptd
add eax, 058h
ret
push 0Ch
push offset unk_88c290
call near ptr __try
mov ebx, dword ptr [ebp + 0Ch]
cmp ebx, 4
je near ptr loc_82eb41
cmp ebx, 3
je near ptr loc_82eb41
mov esi, dword ptr [ebp + 8]
cmp esi, 2
je near ptr loc_82eac5
cmp esi, 015h
je near ptr loc_82eac5
cmp esi, 016h
je near ptr loc_82eac5
cmp esi, 0Fh
je near ptr loc_82eac5
cmp esi, 8
je short loc_82ea4e
cmp esi, 4
je short loc_82ea4e
cmp esi, 0Bh
jne near ptr loc_82eb41
loc_82ea4e:
call near ptr __getptd
mov edi, eax
mov ebx, offset __XcptActTab
cmp dword ptr [edi + 054h], ebx
jne short loc_82ea86
push dword ptr ds:[unk_8e3590]
call near ptr _malloc
pop ecx
mov dword ptr [edi + 054h], eax
test eax, eax
je near ptr loc_82eb41
push dword ptr ds:[unk_8e3590]
push ebx
push eax
call near ptr sub_8266f0
add esp, 0Ch
loc_82ea86:
mov edx, dword ptr [edi + 054h]
call near ptr _siglookup
test eax, eax
je near ptr loc_82eb41
mov edx, dword ptr [eax + 8]
jmp short loc_82eabb
loc_82ea9b:
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [eax + 8], ecx
add eax, 0Ch
mov ecx, dword ptr ds:[unk_8e3594]
lea ecx, [ecx + ecx*2]
mov ebx, dword ptr [edi + 054h]
lea ecx, [ebx + ecx*4]
cmp eax, ecx
jae near ptr loc_82eb8f
loc_82eabb:
cmp dword ptr [eax + 4], esi
je short loc_82ea9b
jmp near ptr loc_82eb8f
loc_82eac5:
xor edi, edi
push edi
call near ptr __lock
pop ecx
mov dword ptr [ebp - 4], edi
cmp esi, 2
je short loc_82eadb
cmp esi, 015h
jne short loc_82eafc
loc_82eadb:
cmp dword ptr ds:[unk_c9aef4], edi
jne short loc_82eafc
xor edi, edi
inc edi
push edi
push offset _ctrlevent_capture@4
call dword ptr ds:[__imp__SetConsoleCtrlHandler@8]
cmp eax, edi
jne short loc_82eb1d
mov dword ptr ds:[unk_c9aef4], edi
loc_82eafc:
dec esi
dec esi
je short loc_82eb75
sub esi, 0Dh
je short loc_82eb65
sub esi, 6
je short loc_82eb55
dec esi
jne short loc_82eb83
mov eax, dword ptr ds:[unk_c9aeec]
mov dword ptr [ebp - 01Ch], eax
mov dword ptr ds:[unk_c9aeec], ebx
jmp short loc_82eb83
loc_82eb1d:
call near ptr ___doserrno
mov esi, eax
call dword ptr ds:[__imp__GetLastError@0]
mov dword ptr [esi], eax
push 0
call near ptr __unlock
push -1
lea eax, [ebp - 010h]
push eax
call near ptr __local_unwind2
add esp, 0Ch
loc_82eb41:
call near ptr __errno
mov dword ptr [eax], 016h
or eax, 0FFFFFFFFh
loc_82eb4f:
call near ptr __SEH_epilog
ret
loc_82eb55:
mov eax, dword ptr ds:[unk_c9aee8]
mov dword ptr [ebp - 01Ch], eax
mov dword ptr ds:[unk_c9aee8], ebx
jmp short loc_82eb83
loc_82eb65:
mov eax, dword ptr ds:[unk_c9aef0]
mov dword ptr [ebp - 01Ch], eax
mov dword ptr ds:[unk_c9aef0], ebx
jmp short loc_82eb83
loc_82eb75:
mov eax, dword ptr ds:[unk_c9aee4]
mov dword ptr [ebp - 01Ch], eax
mov dword ptr ds:[unk_c9aee4], ebx
loc_82eb83:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_82eb93
mov edx, dword ptr [ebp - 01Ch]
loc_82eb8f:
mov eax, edx
jmp short loc_82eb4f
.text ends
end
