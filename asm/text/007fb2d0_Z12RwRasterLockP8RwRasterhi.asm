.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z12RwRasterLockP8RwRasterhi
.text segment byte public use32 'CODE'
_Z12RwRasterLockP8RwRasterhi:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
and eax, 0FFh
shl eax, 8
add eax, edx
lea edx, [esp + 8]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push ecx
push edx
call dword ptr [eax + 084h]
mov ecx, dword ptr [esp + 014h]
add esp, 0Ch
neg eax
sbb eax, eax
and eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
