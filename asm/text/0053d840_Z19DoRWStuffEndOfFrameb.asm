.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z16FlushObrsPrintfsv:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z18RsCameraShowRasterP8RwCamera:near
extern _ZN6CDebug22DebugDisplayTextBufferEv:near
public _Z19DoRWStuffEndOfFrameb
.text segment byte public use32 'CODE'
_Z19DoRWStuffEndOfFrameb:
call near ptr _ZN6CDebug22DebugDisplayTextBufferEv
call near ptr _Z16FlushObrsPrintfsv
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z18RsCameraShowRasterP8RwCamera
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
