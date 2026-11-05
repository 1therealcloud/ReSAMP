.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern __vt__CTask_8702E8:byte
public CTask_8702E8__destructor
public loc_675aa1
.text segment byte public use32 'CODE'
CTask_8702E8__destructor:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
mov dword ptr [ecx], offset __vt__CTask_8702E8
je short loc_675aa1
mov byte ptr [eax + 1], 0
loc_675aa1:
jmp near ptr _ZN12CTaskComplexD2Ev
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
