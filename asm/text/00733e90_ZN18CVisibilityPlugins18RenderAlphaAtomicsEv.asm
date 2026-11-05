.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins11m_alphaListE:byte
extern unk_c88090:byte
public _ZN18CVisibilityPlugins18RenderAlphaAtomicsEv
public loc_733ea0
public loc_733eb8
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins18RenderAlphaAtomicsEv:
push esi
mov esi, dword ptr ds:[unk_c88090]
cmp esi, offset _ZN18CVisibilityPlugins11m_alphaListE
je short loc_733eb8
nop
loc_733ea0:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi]
push eax
push ecx
call dword ptr [esi + 4]
mov esi, dword ptr [esi + 0Ch]
add esp, 8
cmp esi, offset _ZN18CVisibilityPlugins11m_alphaListE
jne short loc_733ea0
loc_733eb8:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
