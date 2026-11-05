.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CDebug19ms_nCurrentTextLineE:byte
public _ZN6CDebug19DebugInitTextBufferEv
.text segment byte public use32 'CODE'
_ZN6CDebug19DebugInitTextBufferEv:
mov word ptr ds:[_ZN6CDebug19ms_nCurrentTextLineE], 0
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
