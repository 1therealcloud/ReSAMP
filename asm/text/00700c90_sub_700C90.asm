.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z14RwRasterCreateiiii:near
public _sub_700C90
.text segment byte public use32 'CODE'
_sub_700C90:
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr [eax + 060h]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
push 5
push edx
push eax
push ecx
call near ptr _Z14RwRasterCreateiiii
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
