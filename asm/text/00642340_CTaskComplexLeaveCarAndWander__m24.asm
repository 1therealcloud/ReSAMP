.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_63bec0:near
public CTaskComplexLeaveCarAndWander__m24
public loc_64235f
.text segment byte public use32 'CODE'
CTaskComplexLeaveCarAndWander__m24:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
mov dword ptr [esp + 4], 02C0h
jne short loc_64235f
mov dword ptr [esp + 4], 0C8h
loc_64235f:
jmp near ptr sub_63bec0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
