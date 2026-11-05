.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern gravity:byte
extern unk_863bfc:byte
public _ZN9CPhysical12ApplyGravityEv
public loc_54307b
public loc_543093
.text segment byte public use32 'CODE'
_ZN9CPhysical12ApplyGravityEv:
sub esp, 018h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 040h]
test al, 2
je near ptr loc_543093
test al, 020h
jne near ptr loc_543093
test al, 040h
je short loc_54307b
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, dword ptr [esi + 014h]
fmul dword ptr [esi + 08Ch]
lea eax, [esi + 0A4h]
push eax
push ecx
fmul dword ptr ds:[unk_863bfc]
lea edx, [esp + 018h]
push edx
mov dword ptr [esp + 010h], 0
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 014h], 0
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
add esp, 0Ch
push 1
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
pop esi
add esp, 018h
ret
loc_54307b:
test byte ptr [esi + 01Ch], 1
je short loc_543093
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[gravity]
fsubr dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
loc_543093:
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
