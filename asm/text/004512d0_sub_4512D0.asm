.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_44e000:near
public _sub_4512D0
.text segment byte public use32 'CODE'
_sub_4512D0:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 014h]
push edi
push ebx
mov esi, ecx
call near ptr sub_44e000
push ebx
push edi
mov ecx, esi
call near ptr sub_44e000
pop edi
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
