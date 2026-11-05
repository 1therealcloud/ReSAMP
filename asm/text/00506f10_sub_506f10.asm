.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4da190:near
public sub_506f10
.text segment byte public use32 'CODE'
sub_506f10:
mov eax, dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esp + 8]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 01Ch]
add ecx, 04BCh
mov dword ptr [edx + 8], eax
call near ptr sub_4da190
ret 010h
db 090h,090h,090h,090h
.text ends
end
