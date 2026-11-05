.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _vmt_CEvent_85B2E0:byte
public sub_4afc70
.text segment byte public use32 'CODE'
sub_4afc70:
mov eax, ecx
mov dl, byte ptr [eax + 035h]
xor ecx, ecx
and dl, 0FEh
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov dword ptr [eax], offset _vmt_CEvent_85B2E0
mov dword ptr [eax + 024h], ecx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 02Ch], ecx
mov dword ptr [eax + 030h], ecx
mov byte ptr [eax + 034h], cl
mov byte ptr [eax + 035h], dl
mov byte ptr [eax + 036h], cl
mov byte ptr [eax + 037h], cl
mov dword ptr [eax + 038h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
