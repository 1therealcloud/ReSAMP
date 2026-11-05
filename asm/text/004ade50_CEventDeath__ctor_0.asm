.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vt__CEventDeath:byte
public CEventDeath__ctor_0
.text segment byte public use32 'CODE'
CEventDeath__ctor_0:
mov edx, dword ptr [esp + 8]
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov cl, byte ptr [esp + 4]
mov dword ptr [eax], offset __vt__CEventDeath
mov byte ptr [eax + 0Ch], cl
mov dword ptr [eax + 010h], edx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
