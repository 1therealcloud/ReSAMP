.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Scale:near
extern _CEvent_85B2E0__destructor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _eh_handler_6beb20:near
extern max:byte
extern randomf:near
extern sub_4afcf0:near
extern unk_871284:byte
extern unk_8d3230:byte
extern unk_8d3234:byte
public _ZN5CBike9BurstTyreEhb
public loc_6beb74
public loc_6beb76
public loc_6bebba
public loc_6beca0
public loc_6beca5
public loc_6bece7
public loc_6bed1a
public loc_6bed68
public loc_6bed6a
public loc_6bee18
public loc_6bee32
public loc_6bee89
public loc_6bee8b
public loc_6bee91
public loc_6bee93
.text segment byte public use32 'CODE'
_ZN5CBike9BurstTyreEhb:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_6beb20
push eax
mov dword ptr fs:[0], esp
sub esp, 098h
push ebx
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 042Bh]
test al, al
push edi
js near ptr loc_6bee91
test dword ptr [esi + 040h], 020000000h
jne near ptr loc_6bee91
mov bl, byte ptr [esp + 0B8h]
movzx eax, bl
sub eax, 0Dh
je short loc_6beb74
sub eax, 2
jne short loc_6beb76
mov bl, 1
jmp short loc_6beb76
loc_6beb74:
xor bl, bl
loc_6beb76:
movzx eax, bl
mov cl, byte ptr [eax + esi*1 + 065Ch]
test cl, cl
lea eax, [eax + esi*1 + 065Ch]
mov byte ptr [esp + 013h], 0
jne near ptr loc_6beca5
push 0
push 05Ah
lea ecx, [esi + 0138h]
mov byte ptr [eax], 1
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 010h
jne short loc_6bebba
push esi
call near ptr _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle
add esp, 4
loc_6bebba:
mov al, byte ptr [esp + 0BCh]
test al, al
je near ptr loc_6beca0
mov edx, dword ptr ds:[max]
fld dword ptr ds:[max]
mov edi, dword ptr [esi + 014h]
fchs
push edx
push ecx
fstp dword ptr [esp]
call near ptr randomf
fmul dword ptr [esi + 08Ch]
push ecx
mov eax, esp
fst dword ptr [esp + 020h]
fmul dword ptr [edi + 8]
fld dword ptr [esp + 020h]
fmul dword ptr [edi + 4]
fld dword ptr [esp + 020h]
fmul dword ptr [edi]
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax], ecx
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
fld dword ptr ds:[max]
mov edx, dword ptr ds:[max]
fchs
mov edi, dword ptr [esi + 014h]
push edx
push ecx
fstp dword ptr [esp]
call near ptr randomf
fmul dword ptr [esi + 090h]
push ecx
add edi, 010h
mov eax, esp
fst dword ptr [esp + 020h]
sub esp, 0Ch
fmul dword ptr [edi - 8]
fld dword ptr [esp + 02Ch]
fmul dword ptr [edi - 0Ch]
fld dword ptr [esp + 02Ch]
fmul dword ptr [edi - 010h]
mov ecx, dword ptr [edi]
mov edx, dword ptr [edi + 4]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edi + 8]
fstp dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6beca0:
mov byte ptr [esp + 013h], 1
loc_6beca5:
mov eax, dword ptr [esi + 0460h]
test eax, eax
je near ptr loc_6bee8b
cmp bl, 0Dh
jne short loc_6bece7
fld dword ptr [esi + 0720h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp short loc_6bed1a
fld dword ptr [esi + 0724h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp short loc_6bed1a
mov al, byte ptr [esp + 013h]
jmp near ptr loc_6bee93
loc_6bece7:
cmp bl, 0Eh
jne near ptr loc_6bee8b
fld dword ptr [esi + 0728h]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jnp short loc_6bed1a
fld dword ptr [esi + 072Ch]
fcomp dword ptr ds:[unk_871284]
fnstsw ax
test ah, 5
jp near ptr loc_6bee8b
loc_6bed1a:
fld dword ptr [esi + 04Ch]
lea ebp, [esi + 044h]
fld dword ptr [ebp + 4]
fld dword ptr [ebp]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
fcom dword ptr ds:[unk_8d3230]
fnstsw ax
test ah, 041h
jne near ptr loc_6bee89
test byte ptr [esi + 036h], 0F8h
jne short loc_6bed68
fcomp dword ptr ds:[unk_8d3234]
fnstsw ax
test ah, 041h
jne near ptr loc_6bee8b
jmp short loc_6bed6a
loc_6bed68:
fstp st(0)
loc_6bed6a:
cmp bl, 0Dh
jne near ptr loc_6bee32
push 0
push 1
push 0
push 0
push 0
push 031h
push 0
push 0
lea edi, [esi + 0E0h]
push edi
push ebp
push esi
lea ecx, [esp + 098h]
call near ptr sub_4afcf0
mov ecx, dword ptr [esi + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push 0
lea edx, [esp + 070h]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0B8h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
mov eax, dword ptr [esi + 0464h]
test eax, eax
je short loc_6bee18
push 0
push 0
push 0
push 0
push 0
push 031h
push 0
push 0
push edi
push ebp
push esi
lea ecx, [esp + 05Ch]
call near ptr sub_4afcf0
mov eax, dword ptr [esi + 0464h]
mov eax, dword ptr [eax + 047Ch]
push 0
lea ecx, [esp + 034h]
push ecx
lea ecx, [eax + 068h]
mov byte ptr [esp + 0B8h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 030h]
mov byte ptr [esp + 0B0h], 0
call near ptr _CEvent_85B2E0__destructor
loc_6bee18:
lea ecx, [esp + 06Ch]
mov dword ptr [esp + 0B0h], 0FFFFFFFFh
call near ptr _CEvent_85B2E0__destructor
mov al, byte ptr [esp + 013h]
jmp short loc_6bee93
loc_6bee32:
fld dword ptr ds:[max]
mov edi, dword ptr [esi + 014h]
fmul dword ptr [esi + 090h]
push edi
push ecx
lea edx, [esp + 02Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp]
push edx
call near ptr CVector__Scale
add edi, 010h
mov edx, dword ptr [edi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
mov al, byte ptr [esp + 013h]
jmp short loc_6bee93
loc_6bee89:
fstp st(0)
loc_6bee8b:
mov al, byte ptr [esp + 013h]
jmp short loc_6bee93
loc_6bee91:
xor al, al
loc_6bee93:
mov ecx, dword ptr [esp + 0A8h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0A4h
ret 8
db 090h,090h
.text ends
end
