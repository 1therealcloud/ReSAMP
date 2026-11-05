.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aFesz_ca:byte
extern aProp_3:byte
extern aProp_4:byte
public _ZN7CPickup22FindStringForTextIndexEi
public loc_455550
public loc_455556
.text segment byte public use32 'CODE'
_ZN7CPickup22FindStringForTextIndexEi:
mov eax, dword ptr [esp + 4]
dec eax
je short loc_455556
dec eax
je short loc_455550
mov eax, offset aFesz_ca
ret
loc_455550:
mov eax, offset aProp_4
ret
loc_455556:
mov eax, offset aProp_3
ret
db 090h,090h,090h,090h
.text ends
end
