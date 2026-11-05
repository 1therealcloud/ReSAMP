.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aWeaponInfo:byte
public _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
public loc_743c80
public loc_743c95
public loc_743cad
public loc_743cb9
.text segment byte public use32 'CODE'
_ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:
mov cl, byte ptr [esp + 8]
test cl, cl
mov eax, 02Fh
jne short loc_743c80
mov eax, dword ptr [esp + 4]
add eax, 019h
movsx eax, ax
imul eax, eax, 070h
add eax, offset aWeaponInfo
ret
loc_743c80:
cmp cl, 1
jne short loc_743c95
mov eax, dword ptr [esp + 4]
movsx eax, ax
imul eax, eax, 070h
add eax, offset aWeaponInfo
ret
loc_743c95:
cmp cl, 2
jne short loc_743cad
mov eax, dword ptr [esp + 4]
add eax, 024h
movsx eax, ax
imul eax, eax, 070h
add eax, offset aWeaponInfo
ret
loc_743cad:
cmp cl, 3
jne short loc_743cb9
mov eax, dword ptr [esp + 4]
add eax, 02Fh
loc_743cb9:
movsx eax, ax
imul eax, eax, 070h
add eax, offset aWeaponInfo
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
