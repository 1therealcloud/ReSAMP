.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSListCreate:near
public _RtDictSchemaInit
public loc_7ced61
.text segment byte public use32 'CODE'
_RtDictSchemaInit:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
or eax, 040000h
push eax
push 4
call near ptr __rwSListCreate
add esp, 8
mov dword ptr [esi + 010h], eax
test eax, eax
jne short loc_7ced61
pop esi
ret
loc_7ced61:
mov dword ptr [esi + 014h], 0
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
