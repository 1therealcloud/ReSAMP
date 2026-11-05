.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSListGetNewEntry:near
public _RtDictAddEntry
.text segment byte public use32 'CODE'
_RtDictAddEntry:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
mov edx, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 4]
or ecx, 030000h
push ecx
push edx
call near ptr __rwSListGetNewEntry
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax], ecx
mov eax, dword ptr [esi]
push ecx
call dword ptr [eax + 018h]
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h
.text ends
end
