.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei
public loc_64f1a2
public loc_64f1a8
public loc_64f1bd
public loc_64f1da
public loc_64f1df
.text segment byte public use32 'CODE'
_ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei:
mov edx, dword ptr [esp + 4]
mov cl, byte ptr [edx + 0429h]
or eax, 0FFFFFFFFh
test cl, 2
je short loc_64f1a8
loc_64f1a2:
mov eax, 8
ret
loc_64f1a8:
mov ecx, dword ptr [esp + 8]
sub ecx, 0
je short loc_64f1bd
dec ecx
je short loc_64f1da
dec ecx
jne short loc_64f1df
mov eax, 9
ret
loc_64f1bd:
cmp dword ptr [edx + 0590h], 9
je short loc_64f1da
mov eax, dword ptr [edx + 0384h]
mov ecx, dword ptr [eax + 0CCh]
shr ecx, 9
test cl, 1
je short loc_64f1a2
loc_64f1da:
mov eax, 0Bh
loc_64f1df:
ret
.text ends
end
