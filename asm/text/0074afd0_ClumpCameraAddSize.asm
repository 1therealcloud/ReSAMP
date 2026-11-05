.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwCameraStreamGetSize:near
public _ClumpCameraAddSize
.text segment byte public use32 'CODE'
_ClumpCameraAddSize:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esi]
add edi, 010h
mov dword ptr [esi], edi
mov edi, dword ptr [esp + 0Ch]
push edi
call near ptr _RwCameraStreamGetSize
mov ecx, dword ptr [esi]
add eax, 0Ch
add esp, 4
add ecx, eax
mov eax, edi
mov dword ptr [esi], ecx
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
