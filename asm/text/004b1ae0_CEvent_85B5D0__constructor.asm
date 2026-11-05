.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _vmt_CEvent_85B5D0:byte
public _CEvent_85B5D0__constructor
.text segment byte public use32 'CODE'
_CEvent_85B5D0__constructor:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov byte ptr [eax + 0Ch], 1
mov word ptr [eax + 0Eh], 0C8h
mov word ptr [eax + 010h], 0FFFFh
mov dword ptr [eax], offset _vmt_CEvent_85B5D0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
