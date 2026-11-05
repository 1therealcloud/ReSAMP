.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c1705c:byte
extern unk_c17060:byte
public _Z22RsKeyboardEventHandler7RsEventPv
public loc_61956f
.text segment byte public use32 'CODE'
_Z22RsKeyboardEventHandler7RsEventPv:
mov eax, dword ptr ds:[unk_c1705c]
test eax, eax
je short loc_61956f
jmp dword ptr ds:[unk_c17060]
loc_61956f:
mov eax, 2
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
