.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN12CPostEffects28ImmediateModeRenderStatesSetEv:near
extern _ZN12CPostEffects29m_fNightVisionSwitchOnFXCountE:byte
extern _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:near
extern _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:near
extern _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern fZero:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c4015c:byte
extern unk_c40160:byte
extern visionRaster:byte
public _ZN12CPostEffects11NightVisionE6RwRGBA
public loc_701207
public loc_701240
public loc_701272
public loc_701277
.text segment byte public use32 'CODE'
_ZN12CPostEffects11NightVisionE6RwRGBA:
fld dword ptr ds:[_ZN12CPostEffects29m_fNightVisionSwitchOnFXCountE]
push edi
fcomp dword ptr ds:[fZero]
mov edi, dword ptr ds:[visionRaster]
fnstsw ax
test ah, 041h
jne near ptr loc_701277
fld dword ptr ds:[_ZN12CPostEffects29m_fNightVisionSwitchOnFXCountE]
fsub dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fst dword ptr ds:[_ZN12CPostEffects29m_fNightVisionSwitchOnFXCountE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_701207
mov dword ptr ds:[_ZN12CPostEffects29m_fNightVisionSwitchOnFXCountE], 0
loc_701207:
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [ecx + 020h]
fld dword ptr ds:[_ZN12CPostEffects29m_fNightVisionSwitchOnFXCountE]
add esp, 010h
call near ptr __ftol2
test eax, eax
jle short loc_701272
push esi
mov esi, eax
nop
loc_701240:
fild dword ptr ds:[unk_c40160]
push edi
push 0FFh
push 8
push 8
push 8
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c4015c]
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
add esp, 024h
dec esi
jne short loc_701240
pop esi
loc_701272:
call near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
loc_701277:
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 3
push 0Bh
call dword ptr [eax + 020h]
fild dword ptr ds:[unk_c17048]
add esp, 010h
push 0
push 0FFh
push 020h
push 0FFh
push 020h
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
add esp, 024h
pop edi
jmp near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
