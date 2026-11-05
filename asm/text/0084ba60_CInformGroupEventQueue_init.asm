.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CInformGroupEventQueue20ms_informGroupEventsE:byte
extern _ZN22CInformGroupEventQueueC2Ev:near
extern _ZN22CInformGroupEventQueueD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_856210:near
public CInformGroupEventQueue_init
.text segment byte public use32 'CODE'
CInformGroupEventQueue_init:
push offset _ZN22CInformGroupEventQueueD2Ev
push offset _ZN22CInformGroupEventQueueC2Ev
push 8
push 010h
push offset _ZN22CInformGroupEventQueue20ms_informGroupEventsE
call near ptr __vector_constructor
push offset sub_856210
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
