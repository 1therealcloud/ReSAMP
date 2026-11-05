.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d2e30:near
extern sub_7da850:near
public sub_7e1a70
.text segment byte public use32 'CODE'
sub_7e1a70:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esp + 014h]
push esi
push edi
push ebx
call near ptr sub_7da850
push esi
push edi
push ebx
call near ptr sub_7d2e30
add esp, 018h
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
