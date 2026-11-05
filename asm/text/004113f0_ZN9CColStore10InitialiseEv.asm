.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CCollisionFile__constructor:near
extern _ZN13CQuadTreeNodeC2ERK5CRecti:near
extern _ZN13CQuadTreeNodenwEj:near
extern _ZN9CColStore10AddColSlotEPKc:near
extern _ZN9CColStore11ms_pColPoolE:byte
extern _ZN9CColStore12ms_pQuadTreeE:byte
extern _Znwj:near
extern _eh_handler_4113f0:near
extern aCollisionfiles:byte
extern aGeneric:byte
extern unk_965558:byte
public _ZN9CColStore10InitialiseEv
public loc_411465
public loc_411467
public loc_411474
public loc_4114ba
.text segment byte public use32 'CODE'
_ZN9CColStore10InitialiseEv:
push -1
push offset _eh_handler_4113f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
test eax, eax
mov dword ptr [esp + 4], 0C53B8000h
mov dword ptr [esp + 010h], 0C53B8000h
mov dword ptr [esp + 0Ch], 0453B8000h
mov dword ptr [esp + 8], 0453B8000h
mov byte ptr ds:[unk_965558], 0
jne short loc_411474
push 014h
call near ptr _Znwj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_411465
push offset aCollisionfiles
push 0FFh
mov ecx, eax
call near ptr _CPool_CCollisionFile__constructor
jmp short loc_411467
loc_411465:
xor eax, eax
loc_411467:
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
mov dword ptr ds:[_ZN9CColStore11ms_pColPoolE], eax
loc_411474:
push offset aGeneric
call near ptr _ZN9CColStore10AddColSlotEPKc
push 028h
call near ptr _ZN13CQuadTreeNodenwEj
add esp, 8
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je short loc_4114ba
push 3
lea ecx, [esp + 8]
push ecx
mov ecx, eax
call near ptr _ZN13CQuadTreeNodeC2ERK5CRecti
mov dword ptr ds:[_ZN9CColStore12ms_pQuadTreeE], eax
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret
loc_4114ba:
mov ecx, dword ptr [esp + 014h]
xor eax, eax
mov dword ptr ds:[_ZN9CColStore12ms_pQuadTreeE], eax
mov dword ptr fs:[0], ecx
add esp, 020h
ret
.text ends
end
