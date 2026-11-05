.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RwRasterDestroyP8RwRaster:near
extern _ZN12CPostEffects14m_pGrainRasterE:byte
extern _ZN12CPostEffects18pRasterFrontBufferE:byte
public _ZN12CPostEffects5CloseEv
public loc_7010ea
.text segment byte public use32 'CODE'
_ZN12CPostEffects5CloseEv:
mov eax, dword ptr ds:[_ZN12CPostEffects14m_pGrainRasterE]
push eax
call near ptr _Z15RwRasterDestroyP8RwRaster
mov eax, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
add esp, 4
test eax, eax
je short loc_7010ea
push eax
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
mov dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE], 0
loc_7010ea:
ret
db 090h,090h,090h,090h,090h
.text ends
end
