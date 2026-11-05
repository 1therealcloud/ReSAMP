.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859a94:byte
extern unk_859a98:byte
public dummy_44D910
.text segment byte public use32 'CODE'
dummy_44D910:
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_859a98]
fsub dword ptr ds:[unk_859a94]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
