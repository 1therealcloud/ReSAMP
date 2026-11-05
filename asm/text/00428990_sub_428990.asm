.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK8CVehicle12IsUpsideDownEv:near
extern __ftol2:near
extern g_blendDistInv_:byte
extern sub_41c760:near
extern unk_858628:byte
extern unk_858cf0:byte
extern unk_858fc0:byte
extern unk_858fc4:byte
public sub_428990
public loc_4289c6
public loc_4289d3
public loc_428a20
public loc_428a25
public loc_428a2a
public loc_428a65
public loc_428abf
public loc_428b32
public loc_428b39
public loc_428ba4
public loc_428bbe
public loc_428bd3
.text segment byte public use32 'CODE'
sub_428990:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
push ebx
xor ebx, ebx
mov dword ptr [eax], ebx
mov eax, dword ptr [esp + 028h]
mov dword ptr [ecx], ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [edx], 03F800000h
mov byte ptr [eax], 1
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
push edi
lea edi, [eax + 030h]
jne short loc_428a20
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_4289c6:
cmp eax, ebx
lea ecx, [eax + 030h]
jne short loc_428a25
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_4289d3:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 018h]
fld dword ptr [ecx + 4]
fsub dword ptr [esp + 018h]
fmulp st(1), st(0)
fld dword ptr [edx]
fsub dword ptr [esp + 014h]
fld dword ptr [edi]
fsub dword ptr [esp + 014h]
fmulp st(1), st(0)
faddp st(1), st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 041h
jne short loc_428a2a
cmp byte ptr [esi + 03BAh], 013h
setne cl
dec cl
and cl, 0Dh
add cl, 5
pop edi
mov byte ptr [esi + 03BAh], cl
pop esi
pop ebx
ret
loc_428a20:
lea edx, [eax + 030h]
jmp short loc_4289c6
loc_428a25:
add eax, 030h
jmp short loc_4289d3
loc_428a2a:
cmp byte ptr [esi + 03BAh], 013h
jne near ptr loc_428abf
mov eax, dword ptr [esi + 0460h]
cmp eax, ebx
je short loc_428a65
mov eax, dword ptr [eax + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
cmp eax, ebx
je short loc_428a65
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0451h
je near ptr loc_428bd3
loc_428a65:
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858fc4]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp near ptr loc_428bd3
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858fc0]
fnstsw ax
test ah, 5
jp near ptr loc_428bd3
test byte ptr [esi + 0428h], 1
je near ptr loc_428bd3
jmp near ptr loc_428bbe
loc_428abf:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_428b32
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [eax + 04Ch]
fld dword ptr [eax + 048h]
add eax, 044h
fld dword ptr [eax]
add esp, 8
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_428b32
movzx eax, word ptr [esi + 04DCh]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858cf0]
mov dword ptr [esp + 018h], eax
fiadd dword ptr [esp + 018h]
call near ptr __ftol2
mov word ptr [esi + 04DCh], ax
jmp short loc_428b39
loc_428b32:
mov word ptr [esi + 04DCh], bx
loc_428b39:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_428ba4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ecx, eax
call near ptr _ZNK8CVehicle12IsUpsideDownEv
test al, al
jne short loc_428ba4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [eax + 04Ch]
fld dword ptr [eax + 048h]
add eax, 044h
fld dword ptr [eax]
add esp, 8
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_428bd3
cmp word ptr [esi + 04DCh], 09C4h
jbe short loc_428bd3
loc_428ba4:
test byte ptr [esi + 0428h], 1
je short loc_428bd3
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 5
jp short loc_428bd3
loc_428bbe:
push esi
call near ptr sub_41c760
add esp, 4
mov byte ptr [esi + 03D0h], bl
mov byte ptr [esi + 03BAh], bl
loc_428bd3:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
