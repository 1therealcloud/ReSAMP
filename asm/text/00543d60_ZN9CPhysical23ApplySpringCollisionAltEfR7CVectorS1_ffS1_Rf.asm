.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_858b3c:byte
extern unk_858f34:byte
extern unk_863c00:byte
public _ZN9CPhysical23ApplySpringCollisionAltEfR7CVectorS1_ffS1_Rf
public loc_543d88
public loc_543dd3
public loc_543dee
public loc_543df4
public loc_543e24
public loc_543e26
.text segment byte public use32 'CODE'
_ZN9CPhysical23ApplySpringCollisionAltEfR7CVectorS1_ffS1_Rf:
fld dword ptr ds:[fOne]
sub esp, 0Ch
fsub dword ptr [esp + 01Ch]
push ebx
push esi
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_543d88
fstp st(0)
mov al, 1
pop esi
pop ebx
add esp, 0Ch
ret 01Ch
loc_543d88:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 02Ch]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 4]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [edx]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_543dd3
fld dword ptr [edx]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [edx]
fld dword ptr [edx + 4]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [edx + 4]
fld dword ptr [edx + 8]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [edx + 8]
loc_543dd3:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
jp short loc_543dee
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
jmp short loc_543df4
loc_543dee:
fld dword ptr ds:[unk_858b3c]
loc_543df4:
fmul dword ptr [ecx + 08Ch]
mov eax, dword ptr [esp + 030h]
fmulp st(1), st(0)
fmul dword ptr [esp + 018h]
fmul dword ptr [esp + 028h]
fmul dword ptr ds:[unk_863c00]
fld st(0)
fstp dword ptr [eax]
mov bl, byte ptr [ecx + 040h]
test bl, 1
je short loc_543e24
fmul dword ptr ds:[unk_858f34]
fstp dword ptr [eax]
jmp short loc_543e26
loc_543e24:
fstp st(0)
loc_543e26:
fld dword ptr [eax]
mov eax, dword ptr [esp + 020h]
mov esi, dword ptr [eax]
fld st(0)
fmul dword ptr [edx]
push 1
sub esp, 0Ch
fstp dword ptr [esp + 018h]
fld st(0)
fmul dword ptr [edx + 4]
fstp dword ptr [esp + 01Ch]
fmul dword ptr [edx + 8]
mov edx, esp
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], esi
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 018h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], eax
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
pop esi
mov al, 1
pop ebx
add esp, 0Ch
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
