.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
public _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
public loc_7328ad
public loc_7328bf
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:
mov eax, dword ptr [esp + 8]
test eax, eax
jne short loc_7328ad
mov eax, offset _Z27AtomicDefaultRenderCallBackP8RpAtomic
loc_7328ad:
test eax, eax
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx + 048h], eax
jne short loc_7328bf
mov dword ptr [ecx + 048h], offset _Z27AtomicDefaultRenderCallBackP8RpAtomic
loc_7328bf:
ret
.text ends
end
