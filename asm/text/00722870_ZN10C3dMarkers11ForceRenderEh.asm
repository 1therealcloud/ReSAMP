.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers17IgnoreRenderLimitE:byte
public _ZN10C3dMarkers11ForceRenderEh
.text segment byte public use32 'CODE'
_ZN10C3dMarkers11ForceRenderEh:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN10C3dMarkers17IgnoreRenderLimitE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
