.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CRealTimeShadow18GetShadowRwTextureEv
public loc_7059fb
.text segment byte public use32 'CODE'
_ZN15CRealTimeShadow18GetShadowRwTextureEv:
mov al, byte ptr [ecx + 010h]
test al, al
je short loc_7059fb
mov eax, dword ptr [ecx + 018h]
ret
loc_7059fb:
mov eax, dword ptr [ecx + 0Ch]
ret
db 090h
.text ends
end
