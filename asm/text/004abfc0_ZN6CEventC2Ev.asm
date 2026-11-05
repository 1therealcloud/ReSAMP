.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV6CEvent:byte
public _ZN6CEventC2Ev
.text segment byte public use32 'CODE'
_ZN6CEventC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], offset _ZTV6CEvent
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
