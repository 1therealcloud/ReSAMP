.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b6dcbc:byte
extern unk_b6dcc0:byte
extern unk_b6dcc4:byte
extern unk_b6dcc8:byte
public _ZN11CAudioZones4InitEv
.text segment byte public use32 'CODE'
_ZN11CAudioZones4InitEv:
xor eax, eax
mov dword ptr ds:[unk_b6dcc8], eax
mov dword ptr ds:[unk_b6dcc4], eax
mov dword ptr ds:[unk_b6dcc0], eax
mov dword ptr ds:[unk_b6dcbc], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
