.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aRudderAngle3_2f:byte
extern aThrust3_2f:byte
extern sprintf:near
public _ZN5CBoat19DisplayHandlingDataEv
.text segment byte public use32 'CODE'
_ZN5CBoat19DisplayHandlingDataEv:
sub esp, 040h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0384h]
fld dword ptr [eax + 07Ch]
sub esp, 8
fmul dword ptr [eax + 4]
lea eax, [esp + 0Ch]
fstp qword ptr [esp]
push offset aThrust3_2f
push eax
call near ptr sprintf
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [ecx + 0A0h]
add esp, 8
fstp qword ptr [esp]
lea edx, [esp + 0Ch]
push offset aRudderAngle3_2f
push edx
call near ptr sprintf
add esp, 010h
pop esi
add esp, 040h
ret
.text ends
end
