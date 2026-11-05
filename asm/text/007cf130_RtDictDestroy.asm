.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwSListDestroy:near
extern __rwSListDestroyEndEntries:near
extern __rwSListGetBegin:near
extern __rwSListGetEnd:near
extern __rwSListGetEntry:near
extern __rwSListGetNumEntries:near
public _RtDictDestroy
public loc_7cf145
public loc_7cf162
public loc_7cf16f
public loc_7cf195
public loc_7cf1b2
public loc_7cf1c4
.text segment byte public use32 'CODE'
_RtDictDestroy:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi]
cmp edi, dword ptr [eax + 014h]
jne short loc_7cf145
mov dword ptr [eax + 014h], 0
loc_7cf145:
mov ebx, dword ptr [edi]
mov eax, dword ptr [ebx + 010h]
push eax
call near ptr __rwSListGetBegin
mov ecx, dword ptr [ebx + 010h]
mov esi, eax
push ecx
call near ptr __rwSListGetEnd
add esp, 8
cmp esi, eax
je short loc_7cf195
loc_7cf162:
cmp edi, dword ptr [esi]
je short loc_7cf16f
add esi, 4
cmp esi, eax
jne short loc_7cf162
jmp short loc_7cf195
loc_7cf16f:
mov edx, dword ptr [ebx + 010h]
push edx
call near ptr __rwSListGetNumEntries
dec eax
push eax
mov eax, dword ptr [ebx + 010h]
push eax
call near ptr __rwSListGetEntry
mov ecx, dword ptr [eax]
push 1
mov dword ptr [esi], ecx
mov edx, dword ptr [ebx + 010h]
push edx
call near ptr __rwSListDestroyEndEntries
add esp, 014h
loc_7cf195:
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
je short loc_7cf1c4
loc_7cf1b2:
mov eax, dword ptr [esi]
mov edx, dword ptr [edi]
push eax
add esi, 4
call dword ptr [edx + 01Ch]
add esp, 4
cmp esi, ebx
jne short loc_7cf1b2
loc_7cf1c4:
mov eax, dword ptr [edi + 4]
push eax
call near ptr __rwSListDestroy
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [ecx + 0138h]
add esp, 8
mov eax, 1
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
