.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo12ms_compsUsedE:byte
extern unk_b4e479:byte
public _sub_6D0AD0
.text segment byte public use32 'CODE'
_sub_6D0AD0:
mov al, byte ptr ds:[_ZN17CVehicleModelInfo12ms_compsUsedE]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov byte ptr [ecx], al
mov al, byte ptr ds:[unk_b4e479]
mov byte ptr [edx], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
