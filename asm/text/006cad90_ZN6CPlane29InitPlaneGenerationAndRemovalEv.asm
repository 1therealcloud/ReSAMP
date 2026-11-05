.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPlane15GenPlane_ActiveE:byte
extern _ZN6CPlane15GenPlane_StatusE:byte
extern _ZN6CPlane26GenPlane_LastTimeGeneratedE:byte
public _ZN6CPlane29InitPlaneGenerationAndRemovalEv
.text segment byte public use32 'CODE'
_ZN6CPlane29InitPlaneGenerationAndRemovalEv:
xor eax, eax
mov dword ptr ds:[_ZN6CPlane15GenPlane_StatusE], eax
mov dword ptr ds:[_ZN6CPlane26GenPlane_LastTimeGeneratedE], eax
mov byte ptr ds:[_ZN6CPlane15GenPlane_ActiveE], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
