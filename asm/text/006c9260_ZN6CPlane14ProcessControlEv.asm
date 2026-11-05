.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN10FxSystem_c18GetCompositeMatrixEP11RwMatrixTag:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN11CAutomobile14ProcessControlEv:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN14CDamageManager14SetWheelStatusEij:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CVehicle14ProcessWeaponsEv:near
extern __ftol2:near
extern pSmokehugeFx:byte
extern unk_858b38:byte
extern unk_858c80:byte
extern unk_859948:byte
public _ZN6CPlane14ProcessControlEv
public loc_6c927d
public loc_6c9297
public loc_6c92bf
public loc_6c92e5
public loc_6c92ec
public loc_6c9300
public loc_6c9311
public loc_6c9338
public loc_6c9346
public loc_6c936f
public loc_6c9476
public loc_6c948b
.text segment byte public use32 'CODE'
_ZN6CPlane14ProcessControlEv:
sub esp, 074h
push esi
mov esi, ecx
test byte ptr [esi + 036h], 0F8h
push edi
jne short loc_6c92bf
mov ax, word ptr [esi + 022h]
cmp ax, 0200h
je short loc_6c927d
cmp ax, 0201h
jne short loc_6c92bf
loc_6c927d:
mov eax, dword ptr [esi + 0460h]
xor ecx, ecx
test eax, eax
je short loc_6c9297
cmp dword ptr [eax + 0598h], 1
jne short loc_6c9297
mov ecx, 1
loc_6c9297:
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 026h], 0
je short loc_6c92bf
cmp word ptr [eax + 056h], 0
jne short loc_6c92bf
mov al, byte ptr [esi + 0A00h]
test al, al
sete al
mov byte ptr [esi + 0A00h], al
loc_6c92bf:
mov al, byte ptr [esi + 0A00h]
test al, al
je short loc_6c92ec
test byte ptr [esi + 0428h], 010h
je short loc_6c92e5
test byte ptr [esi + 042Bh], 040h
jne short loc_6c92e5
mov eax, dword ptr [esi + 0460h]
test eax, eax
jne short loc_6c92ec
loc_6c92e5:
mov byte ptr [esi + 0A00h], 0
loc_6c92ec:
cmp word ptr [esi + 022h], 01CCh
jne short loc_6c9311
push ebp
xor edi, edi
lea ebp, [esi + 05A0h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6c9300:
push 2
push edi
mov ecx, ebp
call near ptr _ZN14CDamageManager14SetWheelStatusEij
inc edi
cmp edi, 4
jl short loc_6c9300
pop ebp
loc_6c9311:
mov ecx, esi
call near ptr _ZN11CAutomobile14ProcessControlEv
mov eax, dword ptr [esi + 09A0h]
test eax, eax
jbe short loc_6c9338
mov cx, ax
mov word ptr [esi + 01B4h], cx
mov dword ptr [esi + 09A0h], 0
jmp short loc_6c9346
loc_6c9338:
mov dx, word ptr [esi + 09A0h]
mov word ptr [esi + 01B4h], dx
loc_6c9346:
mov ecx, esi
call near ptr _ZN8CVehicle14ProcessWeaponsEv
cmp word ptr [esi + 022h], 021Bh
jne short loc_6c936f
xor eax, eax
mov dword ptr [esi + 0968h], eax
mov dword ptr [esi + 096Ch], eax
mov dword ptr [esi + 0970h], eax
mov dword ptr [esi + 0974h], eax
loc_6c936f:
mov edi, dword ptr [esi + 09F8h]
test edi, edi
je near ptr loc_6c948b
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add dword ptr [esi + 09FCh], eax
lea ecx, [esp + 03Ch]
push ecx
mov ecx, edi
call near ptr _ZN10FxSystem_c18GetCompositeMatrixEP11RwMatrixTag
fld dword ptr [esi + 044h]
fchs
push 03DCCCCCDh
fld dword ptr [esi + 048h]
push 03F800000h
fchs
push 03F800000h
fld dword ptr [esi + 04Ch]
push 03E4CCCCDh
fchs
push 0
fstp dword ptr [esp + 030h]
fxch st(1)
push 0
fmul dword ptr ds:[unk_858c80]
push 0
lea ecx, [esp + 03Ch]
fstp dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c80]
fstp dword ptr [esp + 02Ch]
call near ptr _ZN11FxPrtMult_cC2Efffffff
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea edx, [esp + 030h]
push edx
push 0
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 088h]
push ecx
mov ecx, dword ptr ds:[pSmokehugeFx]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea edx, [esp + 030h]
push edx
push 03D4CCCCDh
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 088h]
push ecx
mov ecx, dword ptr ds:[pSmokehugeFx]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
mov eax, dword ptr [esi + 09FCh]
test eax, eax
jle short loc_6c9476
test byte ptr [esi + 042Bh], 040h
je short loc_6c948b
loc_6c9476:
mov ecx, dword ptr [esi + 09F8h]
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 09F8h], 0
loc_6c948b:
pop edi
pop esi
add esp, 074h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
