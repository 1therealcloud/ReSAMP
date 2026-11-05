.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPostEffects28ImmediateModeRenderStatesSetEv:near
extern _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:near
extern _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:near
extern _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster:near
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN12CPostEffects14DarknessFilterEi
.text segment byte public use32 'CODE'
_ZN12CPostEffects14DarknessFilterEi:
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr [esp + 4]
push 0
push eax
push 0
push 0
push 0
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
add esp, 024h
jmp near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
db 090h,090h
.text ends
end
