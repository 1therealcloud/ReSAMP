.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859520:byte
extern unk_c17044:byte
public _ZN12CMenuManager8StretchXEf
public loc_5733f3
.text segment byte public use32 'CODE'
_ZN12CMenuManager8StretchXEf:
cmp dword ptr ds:[unk_c17044], 0280h
jne short loc_5733f3
fld dword ptr [esp + 4]
ret 4
loc_5733f3:
fild dword ptr ds:[unk_c17044]
fmul dword ptr [esp + 4]
fmul dword ptr ds:[unk_859520]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
