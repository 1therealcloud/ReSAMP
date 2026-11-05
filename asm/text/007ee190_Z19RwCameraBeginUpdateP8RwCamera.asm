.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z19RwCameraBeginUpdateP8RwCamera
.text segment byte public use32 'CODE'
_Z19RwCameraBeginUpdateP8RwCamera:
mov eax, dword ptr [esp + 4]
mov dword ptr [esp + 4], eax
jmp dword ptr [eax + 018h]
db 090h,090h,090h,090h,090h
.text ends
end
