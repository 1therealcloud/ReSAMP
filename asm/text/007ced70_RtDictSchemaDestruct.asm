.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSListDestroy:near
public _RtDictSchemaDestruct
.text segment byte public use32 'CODE'
_RtDictSchemaDestruct:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 010h]
push ecx
call near ptr __rwSListDestroy
add esp, 4
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
