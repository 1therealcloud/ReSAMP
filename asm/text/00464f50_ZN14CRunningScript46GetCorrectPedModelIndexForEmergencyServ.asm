.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CRunningScript46GetCorrectPedModelIndexForEmergencyServiceTypeEiPi
public loc_464f68
public loc_464f78
public loc_464f88
public loc_464f98
public loc_464fa8
public loc_464fb5
public loc_464fb8
.text segment byte public use32 'CODE'
_ZN14CRunningScript46GetCorrectPedModelIndexForEmergencyServiceTypeEiPi:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
add ecx, 0FFFFFEE8h
cmp ecx, 7
db 077h,054h ; ja 0x464fb5
db 0FFh,024h,08Dh,0B8h,04Fh,046h,00h ; jmp dword ptr [ecx*4 + 0x464fb8]
loc_464f68:
cmp dword ptr [esp + 4], 6
jne short loc_464fb5
mov dword ptr [eax], 0
ret 8
loc_464f78:
cmp dword ptr [esp + 4], 6
jne short loc_464fb5
mov dword ptr [eax], 2
ret 8
loc_464f88:
cmp dword ptr [esp + 4], 6
jne short loc_464fb5
mov dword ptr [eax], 4
ret 8
loc_464f98:
cmp dword ptr [esp + 4], 6
jne short loc_464fb5
mov dword ptr [eax], 5
ret 8
loc_464fa8:
cmp dword ptr [esp + 4], 6
jne short loc_464fb5
mov dword ptr [eax], 7
loc_464fb5:
ret 8
loc_464fb8:
dd offset loc_464f68
db 068h,04Fh,046h,00h,068h,04Fh,046h,00h,0A8h,04Fh,046h,00h,068h,04Fh,046h,00h
db 078h,04Fh,046h,00h,088h,04Fh,046h,00h,098h,04Fh,046h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
