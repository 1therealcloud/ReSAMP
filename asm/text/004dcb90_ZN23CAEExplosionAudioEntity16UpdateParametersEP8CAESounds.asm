.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public _ZN23CAEExplosionAudioEntity16UpdateParametersEP8CAESounds
public loc_4dcbc7
public loc_4dcbcd
public loc_4dcbcf
.text segment byte public use32 'CODE'
_ZN23CAEExplosionAudioEntity16UpdateParametersEP8CAESounds:
cmp word ptr [esp + 8], 0
jle short loc_4dcbcf
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx + 014h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4dcbcd
fsub dword ptr ds:[fOne]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_4dcbc7
fstp st(0)
fld dword ptr ds:[fZero]
loc_4dcbc7:
fstp dword ptr [ecx + 014h]
ret 8
loc_4dcbcd:
fstp st(0)
loc_4dcbcf:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
