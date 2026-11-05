.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8a5a88:byte
public _ZN10CStreaming26SetLoadVehiclesInLoadSceneEb
.text segment byte public use32 'CODE'
_ZN10CStreaming26SetLoadVehiclesInLoadSceneEb:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[unk_8a5a88], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
