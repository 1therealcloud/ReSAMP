.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN11CTagManager12ms_numTaggedE:byte
extern unk_a9a8c4:byte
public _ZN11CTagManager18ShutdownForRestartEv
public loc_49cc70
public loc_49cc7a
.text segment byte public use32 'CODE'
_ZN11CTagManager18ShutdownForRestartEv:
mov eax, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
xor ecx, ecx
cmp eax, ecx
je short loc_49cc7a
jmp short loc_49cc70
nop
nop
nop
loc_49cc70:
dec eax
mov byte ptr [eax*8 + unk_a9a8c4], cl
jne short loc_49cc70
loc_49cc7a:
mov dword ptr ds:[_ZN11CTagManager12ms_numTaggedE], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
