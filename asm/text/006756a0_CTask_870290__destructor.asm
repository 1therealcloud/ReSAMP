.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern __vt__CTask_870290:byte
public CTask_870290__destructor
public loc_6756b1
.text segment byte public use32 'CODE'
CTask_870290__destructor:
mov eax, dword ptr [ecx + 018h]
test eax, eax
mov dword ptr [ecx], offset __vt__CTask_870290
je short loc_6756b1
mov byte ptr [eax + 1], 0
loc_6756b1:
jmp near ptr _ZN12CTaskComplexD2Ev
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
