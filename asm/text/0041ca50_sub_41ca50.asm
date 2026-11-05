.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _Z17FindPlayerVehicleib:near
public sub_41ca50
public loc_41ca7f
.text segment byte public use32 'CODE'
sub_41ca50:
push -1
call near ptr _Z16FindPlayerWantedi
mov eax, dword ptr [eax + 02Ch]
add esp, 4
cmp eax, 2
jl short loc_41ca7f
cmp eax, 6
jg short loc_41ca7f
db 068h,00h,00h,00h,00h ; push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
neg eax
sbb al, al
and al, 0D5h
add al, 040h
ret
loc_41ca7f:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
neg eax
sbb al, al
and al, 0C4h
add al, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
