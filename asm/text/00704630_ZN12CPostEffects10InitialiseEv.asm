.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwRasterCreateiiii:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _ZN12CPostEffects14m_pGrainRasterE:byte
extern _ZN12CPostEffects21SetupBackBufferVertexEv:near
extern _rand:near
public _ZN12CPostEffects10InitialiseEv
public loc_704670
public loc_704696
.text segment byte public use32 'CODE'
_ZN12CPostEffects10InitialiseEv:
call near ptr _ZN12CPostEffects21SetupBackBufferVertexEv
push 0504h
push 020h
push 0100h
push 0100h
call near ptr _Z14RwRasterCreateiiii
add esp, 010h
test eax, eax
mov dword ptr ds:[_ZN12CPostEffects14m_pGrainRasterE], eax
je short loc_704696
push esi
push edi
push 1
push 0
push eax
call near ptr _Z12RwRasterLockP8RwRasterhi
add esp, 0Ch
lea esi, [eax + 2]
mov edi, 010000h
mov edi, edi
loc_704670:
call near ptr _rand
mov byte ptr [esi + 1], al
mov byte ptr [esi], al
mov byte ptr [esi - 1], al
mov byte ptr [esi - 2], al
add esi, 4
dec edi
jne short loc_704670
mov eax, dword ptr ds:[_ZN12CPostEffects14m_pGrainRasterE]
push eax
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
pop edi
pop esi
loc_704696:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
