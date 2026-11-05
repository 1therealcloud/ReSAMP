.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CInformGroupEventQueue20ms_informGroupEventsE:byte
extern _ZN22CInformGroupEventQueueD2Ev:near
extern __vector_destructor:near
public sub_856210
.text segment byte public use32 'CODE'
sub_856210:
push offset _ZN22CInformGroupEventQueueD2Ev
push 8
push 010h
push offset _ZN22CInformGroupEventQueue20ms_informGroupEventsE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
