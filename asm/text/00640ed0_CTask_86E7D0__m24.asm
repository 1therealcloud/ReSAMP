.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_63b6c0:near
public CTask_86E7D0__m24
public loc_640ef4
.text segment byte public use32 'CODE'
CTask_86E7D0__m24:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 0Ch]
cmp dword ptr [edx + 0584h], eax
je short loc_640ef4
cmp dword ptr [edx + 0568h], eax
je short loc_640ef4
mov dword ptr [esp + 4], 0516h
jmp near ptr sub_63b6c0
loc_640ef4:
mov dword ptr [esp + 4], 033Eh
jmp near ptr sub_63b6c0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
