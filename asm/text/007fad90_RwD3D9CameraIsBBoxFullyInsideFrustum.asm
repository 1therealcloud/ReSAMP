.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwD3D9CameraIsBBoxFullyInsideFrustum
public loc_7fada5
public loc_7fae0d
.text segment byte public use32 'CODE'
_RwD3D9CameraIsBBoxFullyInsideFrustum:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
push esi
push edi
lea ecx, [eax + 094h]
mov esi, 6
loc_7fada5:
xor eax, eax
mov edi, edx
mov al, byte ptr [ecx + 010h]
lea eax, [eax + eax*2]
shl eax, 2
sub edi, eax
xor eax, eax
mov al, byte ptr [ecx + 011h]
fld dword ptr [edi + 0Ch]
lea eax, [eax + eax*2]
mov edi, edx
shl eax, 2
sub edi, eax
xor eax, eax
mov al, byte ptr [ecx + 012h]
fld dword ptr [edi + 010h]
lea eax, [eax + eax*2]
mov edi, edx
shl eax, 2
sub edi, eax
fld dword ptr [edi + 014h]
fld dword ptr [ecx + 4]
fmul st(0), st(2)
fxch st(3)
fmul dword ptr [ecx]
faddp st(3), st(0)
fld dword ptr [ecx + 8]
fmul st(0), st(1)
faddp st(3), st(0)
fxch st(2)
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
fstp st(1)
and eax, 04100h
fstp st(0)
je short loc_7fae0d
add ecx, 014h
dec esi
jne short loc_7fada5
pop edi
mov eax, 1
pop esi
ret
loc_7fae0d:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
