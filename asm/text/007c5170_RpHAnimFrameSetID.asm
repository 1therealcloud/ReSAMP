.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9b8c8:byte
public _RpHAnimFrameSetID
.text segment byte public use32 'CODE'
_RpHAnimFrameSetID:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[unk_c9b8c8]
mov eax, dword ptr [esp + 8]
mov dword ptr [edx + ecx*1], eax
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
