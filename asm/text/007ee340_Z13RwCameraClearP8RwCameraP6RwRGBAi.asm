.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _Z13RwCameraClearP8RwCameraP6RwRGBAi
.text segment byte public use32 'CODE'
_Z13RwCameraClearP8RwCameraP6RwRGBAi:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [eax + 09Ch]
push ecx
push edx
push esi
call eax
add esp, 0Ch
neg eax
sbb eax, eax
and eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
