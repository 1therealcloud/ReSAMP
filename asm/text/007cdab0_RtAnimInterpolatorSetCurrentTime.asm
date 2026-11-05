.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimInterpolatorAddAnimTime:near
extern _RtAnimInterpolatorSubAnimTime:near
extern fZero:byte
public _RtAnimInterpolatorSetCurrentTime
public loc_7cdae5
.text segment byte public use32 'CODE'
_RtAnimInterpolatorSetCurrentTime:
mov ecx, dword ptr [esp + 4]
fld dword ptr [esp + 8]
fsub dword ptr [ecx + 4]
fst dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_7cdae5
fld dword ptr [esp + 8]
push ecx
fchs
fstp dword ptr [esp]
push ecx
call near ptr _RtAnimInterpolatorSubAnimTime
add esp, 8
mov eax, 1
ret
loc_7cdae5:
mov eax, dword ptr [esp + 8]
push eax
push ecx
call near ptr _RtAnimInterpolatorAddAnimTime
add esp, 8
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
