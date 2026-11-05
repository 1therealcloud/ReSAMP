.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public _ZN10CDirectoryC2Ei
.text segment byte public use32 'CODE'
_ZN10CDirectoryC2Ei:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
mov dword ptr [esi + 4], eax
shl eax, 5
push eax
mov dword ptr [esi + 8], 0
call near ptr _Znwj
mov dword ptr [esi], eax
add esp, 4
mov byte ptr [esi + 0Ch], 1
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
