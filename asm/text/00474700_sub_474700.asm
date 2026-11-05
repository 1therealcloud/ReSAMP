.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager12ms_numTaggedE:byte
public _sub_474700
.text segment byte public use32 'CODE'
_sub_474700:
mov eax, dword ptr ds:[_ZN11CTagManager12ms_numTaggedE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
