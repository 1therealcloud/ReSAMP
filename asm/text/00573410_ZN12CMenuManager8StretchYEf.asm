.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859524:byte
extern unk_c17048:byte
public _ZN12CMenuManager8StretchYEf
public loc_573423
.text segment byte public use32 'CODE'
_ZN12CMenuManager8StretchYEf:
cmp dword ptr ds:[unk_c17048], 01C0h
jne short loc_573423
fld dword ptr [esp + 4]
ret 4
loc_573423:
fild dword ptr ds:[unk_c17048]
fmul dword ptr [esp + 4]
fmul dword ptr ds:[unk_859524]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
