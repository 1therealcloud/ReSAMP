.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CAnimGroup__copyAnimGroup:near
public _sub_5BD4A0
.text segment byte public use32 'CODE'
_sub_5BD4A0:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _CAnimGroup__copyAnimGroup
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
