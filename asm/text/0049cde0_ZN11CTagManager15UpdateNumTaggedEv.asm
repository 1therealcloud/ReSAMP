.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN11CTagManager12ms_numTaggedE:byte
extern unk_a9a8bc:byte
public _ZN11CTagManager15UpdateNumTaggedEv
public loc_49cdf4
public loc_49ce01
public loc_49ce0c
.text segment byte public use32 'CODE'
_ZN11CTagManager15UpdateNumTaggedEv:
mov eax, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
xor ecx, ecx
test eax, eax
mov dword ptr ds:[_ZN11CTagManager12ms_numTaggedE], ecx
je short loc_49ce0c
mov dl, 0E4h
push ebx
loc_49cdf4:
mov bl, byte ptr [eax*8 + unk_a9a8bc]
dec eax
cmp bl, dl
jbe short loc_49ce01
inc ecx
loc_49ce01:
test eax, eax
jne short loc_49cdf4
mov dword ptr ds:[_ZN11CTagManager12ms_numTaggedE], ecx
pop ebx
loc_49ce0c:
ret
db 090h,090h,090h
.text ends
end
