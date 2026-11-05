.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects13m_bRainEnableE:byte
extern _ZN12CPostEffects18pRasterFrontBufferE:byte
extern _ZN12CPostEffects21SetupBackBufferVertexEv:near
extern _ZN8CWeather4RainE:byte
extern fZero:byte
public _ZN12CPostEffects6UpdateEv
public loc_7046c1
public loc_7046cf
.text segment byte public use32 'CODE'
_ZN12CPostEffects6UpdateEv:
fld dword ptr ds:[_ZN8CWeather4RainE]
mov byte ptr ds:[_ZN12CPostEffects13m_bRainEnableE], 1
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_7046c1
mov byte ptr ds:[_ZN12CPostEffects13m_bRainEnableE], 0
loc_7046c1:
mov eax, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
test eax, eax
jne short loc_7046cf
jmp near ptr _ZN12CPostEffects21SetupBackBufferVertexEv
loc_7046cf:
ret
.text ends
end
