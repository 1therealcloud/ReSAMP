.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cc8e0:byte
extern unk_8ccb80:byte
extern unk_b6fe88:byte
public sub_84d750
.text segment byte public use32 'CODE'
sub_84d750:
movzx eax, byte ptr ds:[unk_8ccb80]
lea eax, [eax + eax*2]
lea ecx, [eax*8 + unk_8cc8e0]
mov dword ptr ds:[unk_b6fe88], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
