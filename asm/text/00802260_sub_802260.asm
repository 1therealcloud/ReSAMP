.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2690:byte
extern unk_8e2694:byte
public sub_802260
.text segment byte public use32 'CODE'
sub_802260:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[unk_8e2690], eax
mov dword ptr ds:[unk_8e2694], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
