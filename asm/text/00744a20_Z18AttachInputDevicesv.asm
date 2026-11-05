.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10PadHandler7RsEventPv:near
extern _Z15KeyboardHandler7RsEventPv:near
extern _Z19RsInputDeviceAttach17RsInputDeviceTypePF13RsEventStatus7RsEventPvE:near
public _Z18AttachInputDevicesv
.text segment byte public use32 'CODE'
_Z18AttachInputDevicesv:
push offset _Z15KeyboardHandler7RsEventPv
push 0
call near ptr _Z19RsInputDeviceAttach17RsInputDeviceTypePF13RsEventStatus7RsEventPvE
push offset _Z10PadHandler7RsEventPv
push 2
call near ptr _Z19RsInputDeviceAttach17RsInputDeviceTypePF13RsEventStatus7RsEventPvE
add esp, 010h
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
