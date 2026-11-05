.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z24RwEngineGetNumVideoModesv:near
extern _Z24RwEngineGetVideoModeInfoP11RwVideoModei:near
extern __imp__SendMessageA@16:byte
extern _printf:near
extern aF_0:byte
extern aFullscreen:byte
extern aLuXLuXLuS:byte
extern aWidescreen:byte
extern unk_858c98:byte
extern unk_858cc8:byte
extern unk_858f34:byte
extern unk_8652dc:byte
public Resolutions
public loc_745947
public loc_7459e3
public loc_745a0e
public loc_745a38
public loc_745a54
public loc_745a61
.text segment byte public use32 'CODE'
Resolutions:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 088h
push esi
push edi
call near ptr _Z24RwEngineGetNumVideoModesv
xor esi, esi
test eax, eax
mov dword ptr [esp + 0Ch], eax
jle near ptr loc_745a61
mov edi, dword ptr ds:[__imp__SendMessageA@16]
loc_745947:
lea eax, [esp + 010h]
push esi
push eax
call near ptr _Z24RwEngineGetVideoModeInfoP11RwVideoModei
mov ecx, dword ptr [esp + 024h]
and ecx, 1
add esp, 8
test cl, cl
je near ptr loc_745a54
cmp dword ptr [esp + 010h], 0280h
jl near ptr loc_745a54
cmp dword ptr [esp + 014h], 01E0h
jl near ptr loc_745a54
fild dword ptr [esp + 014h]
sub esp, 8
fidiv dword ptr [esp + 018h]
fst dword ptr [esp + 010h]
fstp qword ptr [esp]
push offset aF_0
call near ptr _printf
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858f34]
add esp, 0Ch
fnstsw ax
test ah, 044h
jnp short loc_745a0e
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858c98]
fnstsw ax
test ah, 044h
jnp short loc_745a0e
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858cc8]
fnstsw ax
test ah, 044h
jnp short loc_7459e3
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_8652dc]
fnstsw ax
test ah, 044h
jp short loc_745a54
loc_7459e3:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
push offset aWidescreen
push edx
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push ecx
lea edx, [esp + 038h]
push offset aLuXLuXLuS
push edx
call dword ptr [eax + 0F0h]
jmp short loc_745a38
loc_745a0e:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
push offset aFullscreen
push ecx
push edx
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
lea ecx, [esp + 038h]
push offset aLuXLuXLuS
push ecx
call dword ptr [edx + 0F0h]
loc_745a38:
add esp, 018h
lea eax, [esp + 028h]
push eax
push 0
push 0143h
push ebx
call edi
push esi
push eax
push 0151h
push ebx
call edi
loc_745a54:
mov eax, dword ptr [esp + 0Ch]
inc esi
cmp esi, eax
jl near ptr loc_745947
loc_745a61:
pop edi
pop esi
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
