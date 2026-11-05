.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _rand:near
extern pWheeldirtFx:byte
extern unk_858b10:byte
extern unk_858c7c:byte
extern unk_858ca0:byte
extern unk_858cc4:byte
extern unk_858ce8:byte
extern unk_858ee8:byte
extern unk_859a44:byte
extern unk_85a6e8:byte
extern unk_85a700:byte
extern unk_85a704:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c14AddWheelGravelEP8CVehicle7CVectorhf
public loc_4a01a4
public loc_4a01c0
public loc_4a01c5
public loc_4a0220
public loc_4a0231
public loc_4a0241
public loc_4a0247
public loc_4a0280
public loc_4a03b2
public loc_4a03b4
.text segment byte public use32 'CODE'
_ZN4Fx_c14AddWheelGravelEP8CVehicle7CVectorhf:
sub esp, 034h
push esi
mov esi, dword ptr [esp + 03Ch]
push 0
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 0460h]
add esp, 4
cmp ecx, eax
je short loc_4a01a4
push 1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 0460h]
add esp, 4
cmp ecx, eax
jne near ptr loc_4a03b4
loc_4a01a4:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, eax
mov eax, dword ptr ds:[unk_b6f03c]
add esp, 8
test eax, eax
je short loc_4a01c0
add eax, 030h
jmp short loc_4a01c5
loc_4a01c0:
mov eax, offset unk_b6f02c
loc_4a01c5:
fld dword ptr [eax]
fsub dword ptr [esp + 040h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 044h]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 048h]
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
fcom dword ptr ds:[unk_85a6e8]
fnstsw ax
test ah, 041h
jp near ptr loc_4a03b2
fcom dword ptr ds:[unk_85a700]
fnstsw ax
test ah, 041h
jne short loc_4a0220
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
fstp st(0)
xor eax, eax
mov al, byte ptr [esi + 022h]
add eax, edx
test al, 3
jmp short loc_4a0241
loc_4a0220:
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 041h
je short loc_4a0231
test ecx, ecx
jne short loc_4a0247
loc_4a0231:
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
xor ecx, ecx
mov cl, byte ptr [esi + 022h]
add ecx, edx
test cl, 1
loc_4a0241:
jne near ptr loc_4a03b4
loc_4a0247:
push ebx
push ebp
push edi
push 03D4CCCCDh
push 0
push 0
push 03F800000h
push 03E800000h
push 03E800000h
push 03E800000h
lea ecx, [esp + 044h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov ebx, dword ptr [esp + 05Ch]
mov ebp, dword ptr [esp + 050h]
mov edi, 3
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4a0280:
call near ptr _rand
mov dword ptr [esp + 048h], eax
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b10]
fadd dword ptr ds:[unk_858b10]
fstp dword ptr [esp + 038h]
fld dword ptr [esi + 044h]
fmul dword ptr ds:[unk_85a704]
fstp dword ptr [esp + 05Ch]
call near ptr _rand
mov dword ptr [esp + 048h], eax
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 05Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 048h]
fmul dword ptr ds:[unk_85a704]
fstp dword ptr [esp + 05Ch]
call near ptr _rand
mov dword ptr [esp + 048h], eax
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 05Ch]
fstp dword ptr [esp + 020h]
call near ptr _rand
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 048h], eax
fild dword ptr [esp + 048h]
mov eax, dword ptr [esp + 054h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], ebp
fmul dword ptr ds:[unk_858c7c]
mov dword ptr [esp + 018h], eax
fmul dword ptr ds:[unk_858ce8]
fadd dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 024h]
call near ptr _rand
mov dword ptr [esp + 048h], eax
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858ee8]
fadd dword ptr [esp + 010h]
fsub dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 010h]
call near ptr _rand
mov dword ptr [esp + 048h], eax
fild dword ptr [esp + 048h]
push 0
push 03F19999Ah
push ebx
fmul dword ptr ds:[unk_858c7c]
push 0BF800000h
lea ecx, [esp + 038h]
push ecx
fmul dword ptr ds:[unk_858ee8]
mov ecx, dword ptr ds:[pWheeldirtFx]
push 0
lea edx, [esp + 034h]
fadd dword ptr [esp + 02Ch]
push edx
lea eax, [esp + 02Ch]
fsub dword ptr ds:[unk_858cc4]
push eax
fstp dword ptr [esp + 034h]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
dec edi
jne near ptr loc_4a0280
pop edi
pop ebp
pop ebx
pop esi
add esp, 034h
ret 018h
loc_4a03b2:
fstp st(0)
loc_4a03b4:
pop esi
add esp, 034h
ret 018h
db 090h,090h,090h,090h,090h
.text ends
end
