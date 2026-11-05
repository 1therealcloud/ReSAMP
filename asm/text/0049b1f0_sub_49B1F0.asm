.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_a97294:byte
public _sub_49B1F0
.text segment byte public use32 'CODE'
_sub_49B1F0:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[unk_a97294], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
