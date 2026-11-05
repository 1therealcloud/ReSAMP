.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859044:byte
public _sub_4CF250
.text segment byte public use32 'CODE'
_sub_4CF250:
movsx eax, word ptr [esp + 4]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_859044]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
