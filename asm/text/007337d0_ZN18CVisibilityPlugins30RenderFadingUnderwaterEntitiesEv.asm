.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins27m_alphaUnderwaterEntityListE:byte
extern unk_c88198:byte
public _ZN18CVisibilityPlugins30RenderFadingUnderwaterEntitiesEv
public loc_7337e0
public loc_7337f8
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins30RenderFadingUnderwaterEntitiesEv:
push esi
mov esi, dword ptr ds:[unk_c88198]
cmp esi, offset _ZN18CVisibilityPlugins27m_alphaUnderwaterEntityListE
je short loc_7337f8
nop
loc_7337e0:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi]
push eax
push ecx
call dword ptr [esi + 4]
mov esi, dword ptr [esi + 0Ch]
add esp, 8
cmp esi, offset _ZN18CVisibilityPlugins27m_alphaUnderwaterEntityListE
jne short loc_7337e0
loc_7337f8:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
