.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFallAndGetUp__ctor_0:near
extern _ZN20CPedGeometryAnalyser17ComputePedHitSideERK4CPedRK7CVector:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _eh_handler_4bae30:near
extern unk_858b8c:byte
extern unk_858cc4:byte
extern unk_858cc8:byte
public sub_4bae30
public loc_4bae9e
public loc_4baea0
public loc_4baf63
.text segment byte public use32 'CODE'
sub_4bae30:
push -1
push offset _eh_handler_4bae30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
push esi
push edi
mov edi, dword ptr [esp + 028h]
push 0
push 0
push 0
push 03F800000h
mov esi, ecx
mov ecx, dword ptr [esi]
push 0
push 0158h
add edi, 018h
call near ptr _ZN4CPed3SayEtjfhhh
mov eax, dword ptr [esi]
push edi
push eax
call near ptr _ZN20CPedGeometryAnalyser17ComputePedHitSideERK4CPedRK7CVector
push 018h
mov ebx, eax
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je short loc_4bae9e
push 0
push ebx
mov ecx, eax
call near ptr CTaskComplexFallAndGetUp__ctor_0
jmp short loc_4baea0
loc_4bae9e:
xor eax, eax
loc_4baea0:
mov dword ptr [esi + 024h], eax
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
db 0DCh,0C0h ; fadd st(0), st(0)
sub esp, 0Ch
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
fld dword ptr [edi]
fmul dword ptr ds:[unk_858cc8]
mov eax, dword ptr [esi]
fadd dword ptr [eax + 044h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [eax + 044h]
mov eax, dword ptr [esi]
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_858cc8]
fadd dword ptr [eax + 048h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [eax + 048h]
mov ecx, dword ptr [esi]
fld dword ptr [ecx + 048h]
fld dword ptr [ecx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 041h
jne short loc_4baf63
fdivr dword ptr ds:[unk_858cc4]
fld st(0)
fmul dword ptr [ecx + 044h]
fstp dword ptr [ecx + 044h]
mov esi, dword ptr [esi]
fmul dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 018h
ret 0Ch
loc_4baf63:
mov ecx, dword ptr [esp + 018h]
fstp st(0)
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 018h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
