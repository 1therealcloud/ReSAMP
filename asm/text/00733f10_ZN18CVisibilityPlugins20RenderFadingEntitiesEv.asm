.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins17m_alphaEntityListE:byte
extern _ZN18CVisibilityPlugins22RenderBoatAlphaAtomicsEv:near
extern unk_c88140:byte
public _ZN18CVisibilityPlugins20RenderFadingEntitiesEv
public loc_733f20
public loc_733f38
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins20RenderFadingEntitiesEv:
push esi
mov esi, dword ptr ds:[unk_c88140]
cmp esi, offset _ZN18CVisibilityPlugins17m_alphaEntityListE
je short loc_733f38
nop
loc_733f20:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi]
push eax
push ecx
call dword ptr [esi + 4]
mov esi, dword ptr [esi + 0Ch]
add esp, 8
cmp esi, offset _ZN18CVisibilityPlugins17m_alphaEntityListE
jne short loc_733f20
loc_733f38:
pop esi
jmp near ptr _ZN18CVisibilityPlugins22RenderBoatAlphaAtomicsEv
db 090h,090h
.text ends
end
