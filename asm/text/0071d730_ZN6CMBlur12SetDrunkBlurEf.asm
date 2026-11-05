.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CMBlur9DrunknessE:byte
extern fOne:byte
extern fZero:byte
public _ZN6CMBlur12SetDrunkBlurEf
public loc_71d74c
public loc_71d768
.text segment byte public use32 'CODE'
_ZN6CMBlur12SetDrunkBlurEf:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_71d74c
mov dword ptr ds:[_ZN6CMBlur9DrunknessE], 03F800000h
ret
loc_71d74c:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_71d768
mov dword ptr ds:[_ZN6CMBlur9DrunknessE], 0
ret
loc_71d768:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN6CMBlur9DrunknessE], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
