.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern testShit:byte
public _Z10LittleTestv
.text segment byte public use32 'CODE'
_Z10LittleTestv:
inc dword ptr ds:[testShit]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
