.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffP9RwTexturehhhhfbfbfbb:near
extern gpCoronaTexture:byte
public _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
.text segment byte public use32 'CODE'
_ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb:
movzx edx, byte ptr [esp + 028h]
mov eax, dword ptr [edx*4 + gpCoronaTexture]
mov dword ptr [esp + 028h], eax
jmp near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffP9RwTexturehhhhfbfbfbb
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
