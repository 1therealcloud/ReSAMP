.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN18CVisibilityPlugins21m_alphaBoatAtomicListE:byte
extern unk_c880e8:byte
public _ZN18CVisibilityPlugins22RenderBoatAlphaAtomicsEv
public loc_733ee0
public loc_733ef8
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins22RenderBoatAlphaAtomicsEv:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push 1
push 014h
call dword ptr [eax + 020h]
mov esi, dword ptr ds:[unk_c880e8]
add esp, 8
cmp esi, offset _ZN18CVisibilityPlugins21m_alphaBoatAtomicListE
je short loc_733ef8
mov edi, edi
loc_733ee0:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi]
push ecx
push edx
call dword ptr [esi + 4]
mov esi, dword ptr [esi + 0Ch]
add esp, 8
cmp esi, offset _ZN18CVisibilityPlugins21m_alphaBoatAtomicListE
jne short loc_733ee0
loc_733ef8:
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [eax + 020h]
add esp, 8
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
