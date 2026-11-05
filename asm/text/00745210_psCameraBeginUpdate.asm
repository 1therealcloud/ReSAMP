.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z14RsEventHandler7RsEventPv:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
public _psCameraBeginUpdate
public loc_745230
.text segment byte public use32 'CODE'
_psCameraBeginUpdate:
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
jne short loc_745230
push eax
push 026h
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
xor eax, eax
ret
loc_745230:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
