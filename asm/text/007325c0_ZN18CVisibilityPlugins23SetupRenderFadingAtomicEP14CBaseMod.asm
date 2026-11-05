.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _ZN18CVisibilityPlugins23SetupRenderFadingAtomicEP14CBaseModelInfoi
public loc_7325e3
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins23SetupRenderFadingAtomicEP14CBaseModelInfoi:
mov eax, dword ptr [esp + 4]
test byte ptr [eax + 012h], 4
je short loc_7325e3
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [esp + 8], 2
mov dword ptr [esp + 4], 0Bh
jmp dword ptr [ecx + 020h]
loc_7325e3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
