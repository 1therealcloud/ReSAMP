.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwSListGetBegin:near
extern __rwSListGetEnd:near
public _RtDictFindNamedEntry
public loc_7cf011
public loc_7cf03e
public loc_7cf048
.text segment byte public use32 'CODE'
_RtDictFindNamedEntry:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
push ecx
mov ebp, dword ptr [eax + 020h]
call near ptr __rwSListGetEnd
mov edx, dword ptr [esi + 4]
mov edi, eax
push edx
mov dword ptr [esp + 01Ch], edi
call near ptr __rwSListGetBegin
mov esi, eax
add esp, 8
cmp esi, edi
je short loc_7cf03e
loc_7cf011:
mov ecx, dword ptr [esp + 020h]
mov edi, dword ptr [esi]
mov eax, dword ptr ds:[_RwEngineInstance]
push ecx
push edi
lea ebx, [eax + 0114h]
call ebp
add esp, 4
push eax
call dword ptr [ebx]
add esp, 8
test eax, eax
je short loc_7cf048
mov eax, dword ptr [esp + 014h]
add esi, 4
cmp esi, eax
jne short loc_7cf011
loc_7cf03e:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 8
ret
loc_7cf048:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
