.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c401ec:byte
extern unk_c401f0:byte
extern unk_c40208:byte
extern unk_c4020c:byte
extern unk_c40224:byte
extern unk_c40228:byte
extern unk_c40240:byte
extern unk_c40244:byte
public _sub_701060
.text segment byte public use32 'CODE'
_sub_701060:
mov dword ptr ds:[unk_c401ec], 0
mov dword ptr ds:[unk_c401f0], 0
mov dword ptr ds:[unk_c40208], 03F800000h
mov dword ptr ds:[unk_c4020c], 0
mov dword ptr ds:[unk_c40224], 0
mov dword ptr ds:[unk_c40228], 03F800000h
mov dword ptr ds:[unk_c40240], 03F800000h
mov dword ptr ds:[unk_c40244], 03F800000h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
