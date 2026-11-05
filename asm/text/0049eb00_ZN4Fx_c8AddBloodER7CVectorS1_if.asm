.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN13CLocalisation5BloodEv:near
extern _ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf:near
extern _rand:near
extern fOne:byte
extern g_fx:byte
extern gpBloodPoolTex:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_858ce8:byte
extern unk_858fc4:byte
extern unk_85a6e8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c8AddBloodER7CVectorS1_if
public loc_49eb25
public loc_49eb2a
public loc_49eba0
public loc_49eca2
public loc_49edac
public loc_49edfd
public loc_49edfe
.text segment byte public use32 'CODE'
_ZN4Fx_c8AddBloodER7CVectorS1_if:
sub esp, 038h
push ebp
mov ebp, ecx
mov dword ptr [esp + 4], ebp
call near ptr _ZN13CLocalisation5BloodEv
test al, al
je near ptr loc_49edfe
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_49eb25
add eax, 030h
jmp short loc_49eb2a
loc_49eb25:
mov eax, offset unk_b6f02c
loc_49eb2a:
fld dword ptr [eax]
push edi
mov edi, dword ptr [esp + 044h]
fsub dword ptr [edi]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fld st(2)
fmul st(0), st(3)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85a6e8]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_49edfd
push ebx
push esi
push 03F4CCCCDh
push 0
push 03F4CCCCDh
push 03F800000h
push 0
push 0
push 03F000000h
lea ecx, [esp + 048h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov ebx, dword ptr [esp + 054h]
test ebx, ebx
mov esi, dword ptr [esp + 050h]
jle near ptr loc_49eca2
mov ebp, dword ptr [esp + 058h]
nop
loc_49eba0:
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 04Ch], edx
fild dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_858c24]
fadd dword ptr ds:[unk_858cb0]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esi]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 024h]
fld dword ptr [esi + 8]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 028h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 04Ch], edx
fild dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858fc4]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 04Ch], edx
fild dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858fc4]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov ecx, dword ptr ds:[g_fx]
push 0
push 03F19999Ah
push ebp
push 0BF800000h
lea eax, [esp + 030h]
mov dword ptr [esp + 05Ch], edx
fild dword ptr [esp + 05Ch]
lea edx, [esp + 03Ch]
push edx
push 0
fmul dword ptr ds:[unk_858fc4]
push eax
push edi
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fadd dword ptr [esp + 048h]
fstp dword ptr [esp + 048h]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
dec ebx
jne near ptr loc_49eba0
mov ebp, dword ptr [esp + 010h]
loc_49eca2:
fld dword ptr [esi]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esi + 8]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 028h]
fxch st(1)
fadd dword ptr [edi]
fstp dword ptr [esp + 014h]
fadd dword ptr [edi + 4]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd dword ptr [edi + 8]
fstp dword ptr [esp + 01Ch]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov dword ptr [esp + 04Ch], edx
fild dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_858cc4]
fsub dword ptr ds:[unk_858b1c]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov esi, dword ptr [ebp + 050h]
inc esi
mov eax, esi
mov dword ptr [ebp + 050h], esi
and eax, 7
cmp eax, 5
pop esi
pop ebx
mov dword ptr [esp + 044h], edx
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858fc4]
fmul dword ptr ds:[unk_858cc4]
fsub dword ptr ds:[unk_858b1c]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 014h]
jne short loc_49edac
push 03F800000h
call near ptr _rand
and eax, 0FFFh
add eax, 07D0h
push eax
mov eax, dword ptr ds:[gpBloodPoolTex]
push 040800000h
push 0
push 0
push 0C8h
push 0FFh
push 0BDCCCCCDh
push 0
push 0
push 03DCCCCCDh
lea edx, [esp + 038h]
push edx
push eax
push 1
call near ptr _ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf
add esp, 038h
pop edi
pop ebp
add esp, 038h
ret 010h
loc_49edac:
cmp eax, 2
jne short loc_49edfd
push 03F800000h
call near ptr _rand
mov edx, dword ptr ds:[gpBloodPoolTex]
and eax, 0FFFh
add eax, 01F40h
push eax
push 040800000h
push 0
push 0
push 0C8h
push 0FFh
push 0BE4CCCCDh
push 0
push 0
push 03E4CCCCDh
lea ecx, [esp + 038h]
push ecx
push edx
push 1
call near ptr _ZN8CShadows18AddPermanentShadowEhP9RwTextureP7CVectorffffshhhfjf
add esp, 038h
loc_49edfd:
pop edi
loc_49edfe:
pop ebp
add esp, 038h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
