.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpAnisotTextureGetMaxAnisotropy:near
extern _RpAnisotGetMaxSupportedMaxAnisotropy:near
extern _RpAnisotTextureSetMaxAnisotropy:near
extern _RwEngineInstance:byte
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _ZN4Fx_c12GetFxQualityEv:near
extern _ZN6CTimer22GetCurrentTimeInCyclesEv:near
extern _ZN6CTimer23GetCyclesPerMillisecondEv:near
extern _anisotropySupported:byte
extern gGameState:byte
extern g_fx:byte
extern unk_858c54:byte
extern unk_c87fec:byte
extern unk_c87ff0:byte
public _Z22RwTextureGtaStreamReadP8RwStream
public loc_730e9c
public loc_730eb7
public loc_730efd
public loc_730f18
public loc_730f49
public loc_730f51
public loc_730f58
public loc_730f6c
public loc_730f75
public loc_730f79
public loc_730fb2
public loc_730fb6
.text segment byte public use32 'CODE'
_Z22RwTextureGtaStreamReadP8RwStream:
sub esp, 018h
push esi
mov esi, dword ptr [esp + 020h]
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 010h]
push ecx
push 015h
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_730f51
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
test eax, eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jge short loc_730e9c
fadd dword ptr ds:[unk_858c54]
loc_730e9c:
fstp dword ptr [esp + 8]
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
test eax, eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jge short loc_730eb7
fadd dword ptr ds:[unk_858c54]
loc_730eb7:
fdivr dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
push edx
lea eax, [esp + 8]
push eax
push esi
fstp dword ptr [esp + 01Ch]
call dword ptr [ecx + 0B0h]
add esp, 0Ch
test eax, eax
je short loc_730f51
cmp dword ptr ds:[gGameState], 8
jne short loc_730f49
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
test eax, eax
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
jge short loc_730efd
fadd dword ptr ds:[unk_858c54]
loc_730efd:
fstp dword ptr [esp + 8]
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
test eax, eax
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
jge short loc_730f18
fadd dword ptr ds:[unk_858c54]
loc_730f18:
fdivr dword ptr [esp + 8]
mov eax, dword ptr ds:[unk_c87ff0]
inc eax
fsub dword ptr [esp + 010h]
fild dword ptr ds:[unk_c87ff0]
mov dword ptr [esp + 010h], eax
mov dword ptr ds:[unk_c87ff0], eax
fmul dword ptr ds:[unk_c87fec]
fadd st(0), st(1)
fidiv dword ptr [esp + 010h]
fstp dword ptr ds:[unk_c87fec]
fstp st(0)
loc_730f49:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_730f58
loc_730f51:
xor eax, eax
pop esi
add esp, 018h
ret
loc_730f58:
mov ecx, dword ptr [eax + 050h]
and ecx, 0FFh
cmp ecx, 1
jne short loc_730f6c
mov byte ptr [eax + 050h], 2
jmp short loc_730f75
loc_730f6c:
cmp ecx, 3
jne short loc_730f79
mov byte ptr [eax + 050h], 4
loc_730f75:
mov eax, dword ptr [esp + 4]
loc_730f79:
mov cl, byte ptr ds:[_anisotropySupported]
test cl, cl
je short loc_730fb6
push eax
call near ptr RpAnisotTextureGetMaxAnisotropy
add esp, 4
cmp al, 1
jl short loc_730fb2
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 2
jl short loc_730fb2
call near ptr _RpAnisotGetMaxSupportedMaxAnisotropy
mov edx, dword ptr [esp + 4]
push eax
push edx
call near ptr _RpAnisotTextureSetMaxAnisotropy
add esp, 8
loc_730fb2:
mov eax, dword ptr [esp + 4]
loc_730fb6:
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h
.text ends
end
