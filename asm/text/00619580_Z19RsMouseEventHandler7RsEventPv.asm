.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c17068:byte
extern unk_c1706c:byte
public _Z19RsMouseEventHandler7RsEventPv
public loc_61958f
.text segment byte public use32 'CODE'
_Z19RsMouseEventHandler7RsEventPv:
mov eax, dword ptr ds:[unk_c17068]
test eax, eax
je short loc_61958f
jmp dword ptr ds:[unk_c1706c]
loc_61958f:
mov eax, 2
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
