.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aDDS_0:byte
extern sscanf:near
public _ZN11CFileLoader14LoadPathHeaderEPKcRi
.text segment byte public use32 'CODE'
_ZN11CFileLoader14LoadPathHeaderEPKcRi:
mov edx, dword ptr [esp + 8]
sub esp, 058h
lea eax, [esp + 4]
push eax
mov eax, dword ptr [esp + 060h]
lea ecx, [esp + 4]
push ecx
push edx
push offset aDDS_0
push eax
call near ptr sscanf
mov eax, dword ptr [esp + 014h]
add esp, 06Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
