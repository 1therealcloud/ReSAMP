.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern fOne:byte
extern fZero:byte
extern unk_858b3c:byte
extern unk_863c00:byte
public _ZN9CPhysical20ApplySpringCollisionEfR7CVectorS1_ffRf
public loc_543cb6
public loc_543cd1
public loc_543cd7
.text segment byte public use32 'CODE'
_ZN9CPhysical20ApplySpringCollisionEfR7CVectorS1_ffRf:
fld dword ptr ds:[fOne]
sub esp, 0Ch
fsub dword ptr [esp + 01Ch]
push esi
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_543cb6
fstp st(0)
mov al, 1
pop esi
add esp, 0Ch
ret 018h
loc_543cb6:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
jp short loc_543cd1
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
jmp short loc_543cd7
loc_543cd1:
fld dword ptr ds:[unk_858b3c]
loc_543cd7:
mov eax, dword ptr [esp + 028h]
fxch st(1)
fmul dword ptr [ecx + 08Ch]
mov edx, dword ptr [esp + 01Ch]
push 1
sub esp, 0Ch
fmul dword ptr [esp + 024h]
fmul dword ptr ds:[unk_863c00]
fmul st(0), st(1)
fmul dword ptr [esp + 034h]
fstp st(1)
fld st(0)
fstp dword ptr [eax]
mov eax, dword ptr [esp + 028h]
mov esi, dword ptr [edx]
fchs
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [esp + 014h]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
fmul dword ptr [eax + 8]
mov eax, esp
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], edx
mov edx, dword ptr [esp + 014h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], edx
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
mov al, 1
pop esi
add esp, 0Ch
ret 018h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
