.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba67f4:byte
public dummy_4F3340
public loc_4f334e
.text segment byte public use32 'CODE'
dummy_4F3340:
mov eax, dword ptr [esp + 4]
cmp eax, -1
je short loc_4f334e
mov dword ptr ds:[unk_ba67f4], eax
loc_4f334e:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
