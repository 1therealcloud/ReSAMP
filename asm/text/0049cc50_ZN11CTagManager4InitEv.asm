.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN11CTagManager12ms_numTaggedE:byte
public _ZN11CTagManager4InitEv
.text segment byte public use32 'CODE'
_ZN11CTagManager4InitEv:
xor eax, eax
mov dword ptr ds:[_ZN11CTagManager10ms_numTagsE], eax
mov dword ptr ds:[_ZN11CTagManager12ms_numTaggedE], eax
ret
db 090h,090h,090h
.text ends
end
