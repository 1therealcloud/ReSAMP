.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_63a040:near
public _sub_655E10
.text segment byte public use32 'CODE'
_sub_655E10:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr sub_63a040
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
