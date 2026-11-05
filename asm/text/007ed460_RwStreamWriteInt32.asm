.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
public _RwStreamWriteInt32
.text segment byte public use32 'CODE'
_RwStreamWriteInt32:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push eax
push ecx
push esi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
