.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwD3D9CameraIsSphereFullyInsideFrustum
public loc_7fad4d
public loc_7fad7e
.text segment byte public use32 'CODE'
_RwD3D9CameraIsSphereFullyInsideFrustum:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
push esi
mov esi, 6
fld dword ptr [edx + 0Ch]
fchs
fstp dword ptr [esp + 8]
lea ecx, [eax + 094h]
loc_7fad4d:
fld dword ptr [ecx + 4]
fmul dword ptr [edx + 4]
fld dword ptr [ecx]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fsub dword ptr [ecx + 0Ch]
fcomp dword ptr [esp + 8]
fnstsw ax
and eax, 04100h
je short loc_7fad7e
add ecx, 014h
dec esi
jne short loc_7fad4d
mov eax, 1
pop esi
ret
loc_7fad7e:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
