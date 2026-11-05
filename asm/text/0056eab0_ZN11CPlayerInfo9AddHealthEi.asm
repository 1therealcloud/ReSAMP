.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CPlayerInfo9AddHealthEi
public loc_56eade
public loc_56eae2
public loc_56eb00
public loc_56eb14
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo9AddHealthEi:
fild dword ptr [esp + 4]
movzx eax, byte ptr [ecx + 014Fh]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], eax
fadd dword ptr [edx + 0540h]
fild dword ptr [esp + 4]
fstp dword ptr [esp + 4]
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_56eade
fld st(0)
jmp short loc_56eae2
loc_56eade:
fld dword ptr [esp + 4]
loc_56eae2:
fcomp dword ptr [edx + 0540h]
fnstsw ax
test ah, 5
jp short loc_56eb00
mov ecx, dword ptr [edx + 0540h]
fstp st(0)
mov dword ptr [edx + 0540h], ecx
ret 4
loc_56eb00:
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_56eb14
fstp dword ptr [edx + 0540h]
ret 4
loc_56eb14:
mov eax, dword ptr [esp + 4]
fstp st(0)
mov dword ptr [edx + 0540h], eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
