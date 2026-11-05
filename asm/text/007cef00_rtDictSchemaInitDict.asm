.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSListCreate:near
extern __rwSListDestroy:near
extern __rwSListGetNewEntry:near
public __rtDictSchemaInitDict
public loc_7cef27
public loc_7cef4a
.text segment byte public use32 'CODE'
__rtDictSchemaInitDict:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov eax, dword ptr [esi + 4]
or eax, 030000h
push eax
push 4
call near ptr __rwSListCreate
mov edi, dword ptr [esp + 018h]
add esp, 8
test eax, eax
mov dword ptr [edi + 4], eax
jne short loc_7cef27
pop edi
pop esi
ret
loc_7cef27:
mov dword ptr [edi], esi
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi + 010h]
or ecx, 030000h
push ecx
push edx
call near ptr __rwSListGetNewEntry
add esp, 8
test eax, eax
je short loc_7cef4a
mov dword ptr [eax], edi
mov eax, edi
pop edi
pop esi
ret
loc_7cef4a:
mov eax, dword ptr [edi + 4]
push eax
call near ptr __rwSListDestroy
add esp, 4
xor eax, eax
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
