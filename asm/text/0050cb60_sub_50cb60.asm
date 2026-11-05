.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gCurDistForCam:byte
extern unk_8cc8e0:byte
extern unk_8ccb80:byte
extern unk_b6fe88:byte
public sub_50cb60
public loc_50cb8d
.text segment byte public use32 'CODE'
sub_50cb60:
movzx ecx, byte ptr ds:[unk_8ccb80]
mov eax, dword ptr [esp + 4]
cmp eax, ecx
je short loc_50cb8d
lea edx, [eax + eax*2]
mov byte ptr ds:[unk_8ccb80], al
lea eax, [edx*8 + unk_8cc8e0]
mov dword ptr ds:[gCurDistForCam], 03F800000h
mov dword ptr ds:[unk_b6fe88], eax
loc_50cb8d:
ret
db 090h,090h
.text ends
end
