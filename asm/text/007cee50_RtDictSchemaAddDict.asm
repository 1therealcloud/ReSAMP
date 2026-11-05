.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSListGetNewEntry:near
public _RtDictSchemaAddDict
public loc_7cee70
.text segment byte public use32 'CODE'
_RtDictSchemaAddDict:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 010h]
or eax, 030000h
push eax
push ecx
call near ptr __rwSListGetNewEntry
add esp, 8
test eax, eax
jne short loc_7cee70
pop esi
ret
loc_7cee70:
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax], edx
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
