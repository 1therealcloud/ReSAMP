.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0strstreambuf@@QAE@H@Z:near
extern _vmt_length_error:byte
public _sub_4F40F0
.text segment byte public use32 'CODE'
_sub_4F40F0:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr ??0strstreambuf@@QAE@H@Z
mov dword ptr [esi], offset _vmt_length_error
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
