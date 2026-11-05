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
public _RtDictSchemaRemoveDict
public loc_7ceea5
public loc_7ceeb0
public loc_7ceeb5
.text segment byte public use32 'CODE'
_RtDictSchemaRemoveDict:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 010h]
push eax
call near ptr __rwSListGetBegin
mov ecx, dword ptr [edi + 010h]
mov esi, eax
push ecx
call near ptr __rwSListGetEnd
add esp, 8
cmp esi, eax
je short loc_7ceeb0
mov ecx, dword ptr [esp + 010h]
loc_7ceea5:
cmp ecx, dword ptr [esi]
je short loc_7ceeb5
add esi, 4
cmp esi, eax
jne short loc_7ceea5
loc_7ceeb0:
pop edi
xor eax, eax
pop esi
ret
loc_7ceeb5:
mov edx, dword ptr [edi + 010h]
push edx
call near ptr __rwSListGetNumEntries
dec eax
push eax
mov eax, dword ptr [edi + 010h]
push eax
call near ptr __rwSListGetEntry
mov ecx, dword ptr [eax]
push 1
mov dword ptr [esi], ecx
mov edx, dword ptr [edi + 010h]
push edx
call near ptr __rwSListDestroyEndEntries
add esp, 014h
mov eax, edi
pop edi
pop esi
ret
.text ends
end
