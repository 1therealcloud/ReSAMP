.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _vmt_length_error:byte
extern sub_4f4230:near
public sub_4f42a0
.text segment byte public use32 'CODE'
sub_4f42a0:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr sub_4f4230
mov dword ptr [esi], offset _vmt_length_error
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
