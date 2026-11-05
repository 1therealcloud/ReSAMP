.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN12CPostEffects19SetFilterMainColourEP8RwRaster6RwRGBA:near
extern _ZN12CPostEffects28ImmediateModeRenderStatesSetEv:near
extern _ZN12CPostEffects29m_fInfraredVisionFilterRadiusE:byte
extern _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:near
extern _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:near
extern _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster:near
extern unk_858628:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c40164:byte
extern unk_c40168:byte
extern unk_c4016c:byte
extern unk_c40170:byte
extern unk_c401ec:byte
extern unk_c401f0:byte
extern unk_c40208:byte
extern unk_c4020c:byte
extern unk_c40224:byte
extern unk_c40228:byte
extern unk_c40240:byte
extern unk_c40244:byte
extern visionRaster:byte
public _ZN12CPostEffects14InfraredVisionE6RwRGBAS0_
public loc_703fe0
.text segment byte public use32 'CODE'
_ZN12CPostEffects14InfraredVisionE6RwRGBAS0_:
sub esp, 8
mov eax, dword ptr ds:[visionRaster]
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 014h], eax
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
mov ecx, dword ptr ds:[_ZN12CPostEffects29m_fInfraredVisionFilterRadiusE]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
mov dword ptr [esp + 018h], ecx
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [eax + 020h]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858628]
mov edi, dword ptr [esp + 02Eh]
mov ebx, dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 02Dh]
add esp, 010h
fstp dword ptr [esp + 010h]
xor eax, eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_703fe0:
mov ecx, dword ptr ds:[unk_c40164]
lea esi, [eax + 1]
mov eax, dword ptr ds:[visionRaster]
mov edx, dword ptr ds:[unk_c40168]
mov dword ptr [esp + 01Ch], esi
fild dword ptr [esp + 01Ch]
push eax
push 0FFh
push edi
fmul dword ptr [esp + 01Ch]
push ebp
push ebx
sub esp, 8
fld st(0)
mov dword ptr ds:[unk_c401ec], ecx
mov ecx, dword ptr ds:[unk_c4016c]
fadd st(0), st(1)
fxch st(1)
mov dword ptr ds:[unk_c40208], ecx
mov ecx, dword ptr ds:[unk_c40164]
fchs
fstp dword ptr [esp + 038h]
mov dword ptr ds:[unk_c401f0], edx
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr [esp + 038h]
mov dword ptr ds:[unk_c4020c], edx
mov edx, dword ptr ds:[unk_c40170]
fadd st(0), st(1)
mov dword ptr ds:[unk_c40224], ecx
mov ecx, dword ptr ds:[unk_c4016c]
mov dword ptr ds:[unk_c40228], edx
fstp dword ptr [esp + 4]
mov dword ptr ds:[unk_c40240], ecx
fild dword ptr ds:[unk_c17044]
mov dword ptr ds:[unk_c40244], edx
fadd st(0), st(1)
fstp dword ptr [esp]
push eax
push eax
fstp st(0)
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
mov eax, esi
add esp, 024h
cmp eax, 4
jl near ptr loc_703fe0
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ah
mov dword ptr ds:[unk_c401ec], 0
mov dword ptr ds:[unk_c401f0], 0
mov dword ptr ds:[unk_c40208], 03F800000h
mov dword ptr ds:[unk_c4020c], 0
mov dword ptr ds:[unk_c40224], 0
mov dword ptr ds:[unk_c40228], 03F800000h
mov dword ptr ds:[unk_c40240], 03F800000h
mov dword ptr ds:[unk_c40244], 03F800000h
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 3
push 0Bh
call dword ptr [edx + 020h]
fild dword ptr ds:[unk_c17048]
add esp, 010h
push 0
push 0FFh
push 0FFh
push 040h
push 0FFh
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
add esp, 024h
call near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN12CPostEffects19SetFilterMainColourEP8RwRaster6RwRGBA
db 090h,090h,090h
.text ends
end
