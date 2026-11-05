.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13DecrementStatEtf:near
extern _ZN6CStats13IncrementStatEtf:near
extern fZero:byte
public _ZN6CStats10ModifyStatEtf
public loc_55d0a6
.text segment byte public use32 'CODE'
_ZN6CStats10ModifyStatEtf:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_55d0a6
jmp near ptr _ZN6CStats13IncrementStatEtf
loc_55d0a6:
fld dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push ecx
fchs
fstp dword ptr [esp]
push edx
call near ptr _ZN6CStats13DecrementStatEtf
add esp, 8
ret
db 090h,090h
.text ends
end
