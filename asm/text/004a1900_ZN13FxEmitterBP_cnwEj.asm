.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14FxMemoryPool_c6GetMemEii:near
extern unk_a9af2c:byte
public _ZN13FxEmitterBP_cnwEj
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_cnwEj:
mov eax, dword ptr [esp + 4]
push 4
push eax
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
