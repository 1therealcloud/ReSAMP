.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN10CEntryExit13ms_spawnPointE:byte
extern _ZN17CEntryExitManager21ms_entryExitStackPosnE:byte
extern _ZN5CGame8currAreaE:byte
extern strncpy:near
extern unk_96a7b8:byte
extern unk_96a7bc:byte
extern unk_96a7d4:byte
extern unk_96a7fc:byte
extern unk_96a804:byte
extern unk_96a808:byte
extern unk_96a80c:byte
extern unk_96a810:byte
extern unk_96a81c:byte
extern unk_96a820:byte
extern unk_96a824:byte
extern unk_96a82c:byte
extern unk_96a82e:byte
extern unk_96a82f:byte
extern unk_96a834:byte
extern unk_96a838:byte
public _sub_43FDB0
public loc_43fdeb
public loc_43fe83
public loc_43fe9b
.text segment byte public use32 'CODE'
_sub_43FDB0:
mov al, byte ptr ds:[unk_96a838]
sub esp, 0Ch
test al, 1
jne short loc_43fdeb
or dword ptr ds:[unk_96a838], 1
mov dword ptr ds:[unk_96a804], 049742400h
mov dword ptr ds:[unk_96a810], 049742400h
mov dword ptr ds:[unk_96a80c], 0C9742400h
mov dword ptr ds:[unk_96a808], 0C9742400h
loc_43fdeb:
mov eax, dword ptr ds:[unk_96a7d4]
test eax, eax
jne near ptr loc_43fe9b
push esi
lea eax, [esp + 4]
push 0
push eax
mov dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE], 0
call near ptr _Z15FindPlayerCoorsi
mov cl, byte ptr ds:[_ZN5CGame8currAreaE]
mov esi, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
push 7
mov byte ptr ds:[unk_96a82e], cl
mov ecx, dword ptr [esp + 018h]
push esi
push offset unk_96a7fc
mov dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE], esi
mov dword ptr ds:[unk_96a7bc], 0
mov byte ptr ds:[unk_96a7b8], 1
mov dword ptr ds:[unk_96a81c], edx
mov dword ptr ds:[unk_96a820], eax
mov dword ptr ds:[unk_96a824], ecx
mov byte ptr ds:[unk_96a82f], 0
call near ptr strncpy
mov word ptr ds:[unk_96a82c], 04002h
mov al, byte ptr [esi + 030h]
add esp, 014h
test al, 8
je short loc_43fe83
mov word ptr ds:[unk_96a82c], 04012h
loc_43fe83:
mov dword ptr [esi + 038h], offset unk_96a7fc
mov dword ptr ds:[unk_96a834], esi
mov dword ptr ds:[unk_96a7d4], offset unk_96a7fc
pop esi
loc_43fe9b:
add esp, 0Ch
ret
db 090h
.text ends
end
