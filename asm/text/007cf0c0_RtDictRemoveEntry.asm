.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSListDestroyEndEntries:near
extern __rwSListGetBegin:near
extern __rwSListGetEnd:near
extern __rwSListGetEntry:near
extern __rwSListGetNumEntries:near
public _RtDictRemoveEntry
public loc_7cf0e8
public loc_7cf0f3
public loc_7cf0f9
.text segment byte public use32 'CODE'
_RtDictRemoveEntry:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 4]
push eax
call near ptr __rwSListGetEnd
mov ecx, dword ptr [edi + 4]
mov ebx, eax
push ecx
call near ptr __rwSListGetBegin
mov esi, eax
add esp, 8
cmp esi, ebx
je short loc_7cf0f3
mov eax, dword ptr [esp + 014h]
loc_7cf0e8:
cmp dword ptr [esi], eax
je short loc_7cf0f9
add esi, 4
cmp esi, ebx
jne short loc_7cf0e8
loc_7cf0f3:
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_7cf0f9:
mov eax, dword ptr [esi]
mov edx, dword ptr [edi]
push eax
call dword ptr [edx + 01Ch]
mov ecx, dword ptr [edi + 4]
push ecx
call near ptr __rwSListGetNumEntries
mov edx, dword ptr [edi + 4]
push eax
push edx
call near ptr __rwSListGetEntry
mov dword ptr [esi], eax
mov eax, dword ptr [edi + 4]
push 1
push eax
call near ptr __rwSListDestroyEndEntries
add esp, 018h
mov eax, edi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
