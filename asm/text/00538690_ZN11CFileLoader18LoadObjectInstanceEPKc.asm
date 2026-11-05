.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader18LoadObjectInstanceEP19CFileObjectInstancePKc:near
extern aDSDFFFFFFFD:byte
extern sscanf:near
public _ZN11CFileLoader18LoadObjectInstanceEPKc
.text segment byte public use32 'CODE'
_ZN11CFileLoader18LoadObjectInstanceEPKc:
sub esp, 040h
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 034h]
push edx
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 034h]
push edx
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 058h]
push edx
mov edx, dword ptr [esp + 068h]
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 05Ch]
push ecx
push offset aDSDFFFFFFFD
push edx
call near ptr sscanf
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 050h]
push ecx
call near ptr _ZN11CFileLoader18LoadObjectInstanceEP19CFileObjectInstancePKc
add esp, 07Ch
ret
db 090h,090h,090h,090h
.text ends
end
