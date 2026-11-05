.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _vmt_CEvent_85B4C8:byte
public CEvent_85B4C8__ctor
.text segment byte public use32 'CODE'
CEvent_85B4C8__ctor:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], offset _vmt_CEvent_85B4C8
mov dword ptr [eax + 0Ch], ecx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
