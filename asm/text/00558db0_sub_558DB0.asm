.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
public _sub_558DB0
.text segment byte public use32 'CODE'
_sub_558DB0:
mov eax, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
