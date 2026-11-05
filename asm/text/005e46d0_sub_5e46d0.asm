.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins18ms_weaponPedsForPCE:byte
extern unk_c8822c:byte
extern unk_c88244:byte
extern unk_c88248:byte
public sub_5e46d0
public loc_5e4712
.text segment byte public use32 'CODE'
sub_5e46d0:
mov eax, dword ptr ds:[unk_c88244]
cmp eax, offset unk_c88248
je short loc_5e4712
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr ds:[unk_c8822c]
mov dword ptr [eax + 8], edx
mov ecx, dword ptr ds:[unk_c8822c]
mov dword ptr [ecx + 4], eax
mov dword ptr [eax + 4], offset _ZN18CVisibilityPlugins18ms_weaponPedsForPCE
mov dword ptr ds:[unk_c8822c], eax
loc_5e4712:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
