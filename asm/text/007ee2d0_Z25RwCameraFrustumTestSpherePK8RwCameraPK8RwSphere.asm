.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z25RwCameraFrustumTestSpherePK8RwCameraPK8RwSphere
public loc_7ee2ea
public loc_7ee325
public loc_7ee331
.text segment byte public use32 'CODE'
_Z25RwCameraFrustumTestSpherePK8RwCameraPK8RwSphere:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
push esi
push edi
mov edi, 2
lea ecx, [eax + 094h]
mov esi, 6
loc_7ee2ea:
fld dword ptr [ecx + 4]
fmul dword ptr [edx + 4]
dec esi
fld dword ptr [ecx]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fsub dword ptr [ecx + 0Ch]
fcom dword ptr [edx + 0Ch]
fnstsw ax
and eax, 04100h
je short loc_7ee331
fld dword ptr [edx + 0Ch]
fchs
fxch st(1)
fcompp
fnstsw ax
and eax, 04100h
jne short loc_7ee325
mov edi, 1
loc_7ee325:
add ecx, 014h
test esi, esi
jne short loc_7ee2ea
mov eax, edi
pop edi
pop esi
ret
loc_7ee331:
pop edi
xor eax, eax
fstp st(0)
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
