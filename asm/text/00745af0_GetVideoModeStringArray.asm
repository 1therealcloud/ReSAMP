.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _FreeVideoModeList:near
extern _RwEngineInstance:byte
extern _Z24RwEngineGetNumVideoModesv:near
extern _Z24RwEngineGetVideoModeInfoP11RwVideoModei:near
extern _Z27RwEngineGetCurrentSubSystemv:near
extern _ZN10CMemoryMgr6CallocEjj:near
extern aLuXLuXLu:byte
extern arrayOfVideomode:byte
extern unk_858c98:byte
extern unk_858cc8:byte
extern unk_858f34:byte
extern unk_8652dc:byte
extern unk_8d6248:byte
extern unk_c8cf80:byte
public GetVideoModeStringArray_
public loc_745b12
public loc_745b41
public loc_745bcb
public loc_745bdb
public loc_745bfe
public loc_745c38
public loc_745c46
public loc_745c53
public loc_745c5c
public loc_745c5e
.text segment byte public use32 'CODE'
GetVideoModeStringArray_:
mov eax, dword ptr ds:[arrayOfVideomode]
sub esp, 01Ch
test eax, eax
je short loc_745b12
call near ptr _Z27RwEngineGetCurrentSubSystemv
cmp dword ptr ds:[unk_8d6248], eax
je near ptr loc_745c5e
call near ptr _FreeVideoModeList
loc_745b12:
push esi
push edi
call near ptr _Z27RwEngineGetCurrentSubSystemv
mov dword ptr ds:[unk_8d6248], eax
call near ptr _Z24RwEngineGetNumVideoModesv
push 0
mov edi, eax
push 4
push edi
call near ptr _ZN10CMemoryMgr6CallocEjj
add esp, 0Ch
xor esi, esi
test edi, edi
mov dword ptr ds:[arrayOfVideomode], eax
jle near ptr loc_745c5c
loc_745b41:
lea eax, [esp + 0Ch]
push esi
push eax
call near ptr _Z24RwEngineGetVideoModeInfoP11RwVideoModei
mov al, byte ptr [esp + 020h]
add esp, 8
test al, 1
je near ptr loc_745c46
fild dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
cmp edx, 0280h
fidiv dword ptr [esp + 0Ch]
fstp dword ptr [esp + 8]
jl near ptr loc_745c38
mov ecx, dword ptr [esp + 010h]
cmp ecx, 01E0h
jl near ptr loc_745c38
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858c98]
fnstsw ax
test ah, 044h
jnp short loc_745bcb
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 044h
jnp short loc_745bcb
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858cc8]
fnstsw ax
test ah, 044h
jnp short loc_745bcb
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_8652dc]
fnstsw ax
test ah, 044h
jp short loc_745c38
loc_745bcb:
cmp edx, 0280h
jne short loc_745bdb
cmp ecx, 01E0h
je short loc_745bfe
loc_745bdb:
mov eax, dword ptr [esp + 014h]
imul eax, edx
imul eax, ecx
mov ecx, dword ptr ds:[unk_c8cf80]
cdq
and edx, 7
add eax, edx
sar eax, 3
sub ecx, eax
cmp ecx, 02D00000h
jbe short loc_745c38
loc_745bfe:
push 0
push 1
push 064h
call near ptr _ZN10CMemoryMgr6CallocEjj
mov edx, dword ptr ds:[arrayOfVideomode]
mov dword ptr [edx + esi*4], eax
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push offset aLuXLuXLu
push eax
call dword ptr [edx + 0F0h]
add esp, 020h
jmp short loc_745c53
loc_745c38:
mov eax, dword ptr ds:[arrayOfVideomode]
mov dword ptr [eax + esi*4], 0
jmp short loc_745c53
loc_745c46:
mov ecx, dword ptr ds:[arrayOfVideomode]
mov dword ptr [ecx + esi*4], 0
loc_745c53:
inc esi
cmp esi, edi
jl near ptr loc_745b41
loc_745c5c:
pop edi
pop esi
loc_745c5e:
mov eax, dword ptr ds:[arrayOfVideomode]
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
