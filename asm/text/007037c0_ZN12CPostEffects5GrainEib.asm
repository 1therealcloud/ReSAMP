.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _ZN12CPostEffects14m_pGrainRasterE:byte
extern _ZN12CPostEffects28ImmediateModeRenderStatesSetEv:near
extern _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:near
extern _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:near
extern _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster:near
extern _ZN6CTimer22GetCurrentTimeInCyclesEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer23GetCyclesPerMillisecondEv:near
extern _rand:near
extern _srand:near
extern _time:near
extern unk_858ce8:byte
extern unk_859520:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c401ec:byte
extern unk_c401f0:byte
extern unk_c40208:byte
extern unk_c4020c:byte
extern unk_c40224:byte
extern unk_c40228:byte
extern unk_c40240:byte
extern unk_c40244:byte
extern unk_c4031c:byte
public _ZN12CPostEffects5GrainEib
public loc_703820
public loc_703852
public loc_70387b
public loc_7038c7
.text segment byte public use32 'CODE'
_ZN12CPostEffects5GrainEib:
mov al, byte ptr [esp + 8]
sub esp, 8
test al, al
je near ptr loc_70387b
mov eax, dword ptr ds:[_ZN12CPostEffects14m_pGrainRasterE]
push ebx
push ebp
push esi
push edi
push 1
push 0
push eax
call near ptr _Z12RwRasterLockP8RwRasterhi
mov ebx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
xor edi, edi
push edi
mov esi, eax
call near ptr _time
add eax, ebx
push eax
call near ptr _srand
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
mov ebx, eax
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
mov ecx, eax
xor edx, edx
mov eax, ebx
div ecx
push eax
call near ptr _srand
add esp, 018h
add esi, 2
mov ebp, 010000h
nop
loc_703820:
inc edi
cmp edi, 064h
jb short loc_703852
mov ecx, dword ptr ds:[unk_c4031c]
mov ebx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
xor edi, edi
inc ecx
push edi
mov dword ptr ds:[unk_c4031c], ecx
call near ptr _time
add eax, dword ptr ds:[unk_c4031c]
add eax, ebx
push eax
call near ptr _srand
add esp, 8
loc_703852:
call near ptr _rand
mov byte ptr [esi + 1], al
mov byte ptr [esi], al
mov byte ptr [esi - 1], al
mov byte ptr [esi - 2], al
add esi, 4
dec ebp
jne short loc_703820
mov edx, dword ptr ds:[_ZN12CPostEffects14m_pGrainRasterE]
push edx
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
loc_70387b:
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 2
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [ecx + 020h]
fld dword ptr ds:[unk_858ce8]
mov eax, dword ptr ds:[unk_c17044]
add esp, 010h
cmp eax, 0280h
jle short loc_7038c7
fstp st(0)
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858ce8]
loc_7038c7:
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[_ZN12CPostEffects14m_pGrainRasterE]
mov ecx, dword ptr [esp + 0Ch]
push eax
fstp dword ptr [esp + 014h]
push ecx
fild dword ptr ds:[unk_c17044]
push 0FFh
push 0FFh
push 0FFh
fstp dword ptr [esp + 014h]
mov dword ptr ds:[unk_c401ec], 0
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 014h]
fdiv dword ptr [esp + 014h]
mov dword ptr ds:[unk_c401f0], 0
mov dword ptr ds:[unk_c4020c], 0
mov dword ptr ds:[unk_c40224], 0
fmul st(0), st(1)
fst dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
fld st(1)
mov dword ptr ds:[unk_c40244], edx
fstp dword ptr ds:[unk_c40208]
mov edx, dword ptr [esp + 024h]
push edx
fstp dword ptr ds:[unk_c40228]
push eax
push 0
fstp dword ptr ds:[unk_c40240]
push 0
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
mov dword ptr ds:[unk_c401ec], 0
mov dword ptr ds:[unk_c401f0], 0
mov dword ptr ds:[unk_c40208], 03F800000h
mov dword ptr ds:[unk_c4020c], 0
mov dword ptr ds:[unk_c40224], 0
mov dword ptr ds:[unk_c40228], 03F800000h
mov dword ptr ds:[unk_c40240], 03F800000h
mov dword ptr ds:[unk_c40244], 03F800000h
add esp, 02Ch
jmp near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
