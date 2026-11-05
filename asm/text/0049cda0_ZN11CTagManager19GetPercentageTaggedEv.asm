.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN11CTagManager12ms_numTaggedE:byte
extern __ftol2:near
extern unk_858628:byte
extern unk_858c54:byte
public _ZN11CTagManager19GetPercentageTaggedEv
public loc_49cdb6
public loc_49cdcc
.text segment byte public use32 'CODE'
_ZN11CTagManager19GetPercentageTaggedEv:
push ecx
mov eax, dword ptr ds:[_ZN11CTagManager12ms_numTaggedE]
fild dword ptr ds:[_ZN11CTagManager12ms_numTaggedE]
test eax, eax
jge short loc_49cdb6
fadd dword ptr ds:[unk_858c54]
loc_49cdb6:
mov ecx, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
fild dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
test ecx, ecx
jge short loc_49cdcc
fadd dword ptr ds:[unk_858c54]
loc_49cdcc:
fdivp st(1), st(0)
fmul dword ptr ds:[unk_858628]
add esp, 4
jmp near ptr __ftol2
db 090h,090h,090h,090h
.text ends
end
