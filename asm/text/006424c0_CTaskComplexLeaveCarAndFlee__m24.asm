.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_63c0a0:near
public CTaskComplexLeaveCarAndFlee__m24
public loc_6424df
.text segment byte public use32 'CODE'
CTaskComplexLeaveCarAndFlee__m24:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
mov dword ptr [esp + 4], 02C0h
jne short loc_6424df
mov dword ptr [esp + 4], 038Eh
loc_6424df:
jmp near ptr sub_63c0a0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
