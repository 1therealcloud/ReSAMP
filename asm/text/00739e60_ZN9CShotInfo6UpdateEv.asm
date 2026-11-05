.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _Z13FindPlayerPedi:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CFireManager24ExtinguishPointWithWaterE7CVectorff:near
extern _ZN12CFireManager9StartFireEP7CEntityS1_fhja:near
extern _ZN4CPed14IsPedInControlEv:near
extern _ZN4CPed14IsPointerValidEv:near
extern _ZN4CPed17GetLocalDirectionERK9CVector2D:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld15SprayPaintWorldER7CVectorS1_fb:near
extern _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi:near
extern __CIpow:near
extern fOne:byte
extern gFireManager:byte
extern sub_5659f0:near
extern sub_56b910:near
extern unk_858c54:byte
extern unk_86f0e0:byte
extern unk_8714a8:byte
extern unk_c896a8:byte
extern unk_c8a7d8:byte
public _ZN9CShotInfo6UpdateEv
public loc_739e80
public loc_739ea0
public loc_739ed6
public loc_739ee4
public loc_739f11
public loc_739f2b
public loc_739f8c
public loc_739fa0
public loc_739fd6
public loc_739fd9
public loc_73a06a
public loc_73a07e
public loc_73a08d
public loc_73a090
public loc_73a0d1
public loc_73a0d9
public loc_73a1af
public loc_73a1f0
public loc_73a21c
public loc_73a239
.text segment byte public use32 'CODE'
_ZN9CShotInfo6UpdateEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 048h
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 014h], 0
mov esi, offset unk_c896a8
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_739e80:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_739ea0
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 3
jne short loc_739ea0
call near ptr _ZN4CPed14IsPointerValidEv
test al, al
jne short loc_739ea0
mov dword ptr [esi + 8], 0
loc_739ea0:
mov al, byte ptr [esi + 010h]
test al, al
je near ptr loc_73a239
mov ecx, dword ptr [esi - 018h]
push 1
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edi, dword ptr [eax + 018h]
add esp, 8
test edx, edx
mov dword ptr [esp + 018h], eax
jge short loc_739ed6
fadd dword ptr ds:[unk_858c54]
loc_739ed6:
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_739ee4
mov byte ptr [esi + 010h], 0
loc_739ee4:
test edi, 010000h
je short loc_739f11
fld qword ptr ds:[unk_86f0e0]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld st(0)
fmul dword ptr [esi - 8]
fstp dword ptr [esi - 8]
fld st(0)
fmul dword ptr [esi - 4]
fstp dword ptr [esi - 4]
fmul dword ptr [esi]
fstp dword ptr [esi]
loc_739f11:
test edi, 080000h
je short loc_739f2b
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8714a8]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
loc_739f2b:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi - 8]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi - 4]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi]
fstp dword ptr [esp + 054h]
fxch st(1)
fadd dword ptr [esi - 014h]
fstp dword ptr [esi - 014h]
fadd dword ptr [esi - 010h]
fstp dword ptr [esi - 010h]
fld dword ptr [esp + 054h]
fadd dword ptr [esi - 0Ch]
fstp dword ptr [esi - 0Ch]
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je near ptr loc_73a0d9
mov eax, dword ptr [esi + 4]
mov dword ptr [esp + 010h], eax
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_739f8c
mov dword ptr [esp + 010h], 03F800000h
loc_739f8c:
mov ebx, dword ptr [ecx + 047Ch]
mov ebp, 010h
add ebx, 0130h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_739fa0:
mov edi, dword ptr [ebx + ebp*4]
dec ebp
test edi, edi
je near ptr loc_73a0d1
mov ecx, edi
call near ptr _ZN4CPed14IsPointerValidEv
test al, al
je near ptr loc_73a0d1
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne near ptr loc_73a0d1
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_739fd6
add eax, 030h
jmp short loc_739fd9
loc_739fd6:
lea eax, [edi + 4]
loc_739fd9:
fld dword ptr [eax]
fsub dword ptr [esi - 014h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 4]
fsub dword ptr [esi - 010h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax + 8]
mov eax, dword ptr [edi + 040h]
test eax, 080000h
fsub dword ptr [esi - 0Ch]
fstp dword ptr [esp + 030h]
jne near ptr loc_73a0d1
mov ecx, edi
call near ptr _ZN4CPed14IsPedInControlEv
test al, al
je near ptr loc_73a0d1
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_73a0d1
mov eax, dword ptr [esi - 018h]
cmp eax, 029h
je short loc_73a06a
cmp eax, 02Ah
je short loc_73a06a
mov ecx, dword ptr [esi + 8]
push 064h
push 01B58h
push 1
push 03F4CCCCDh
push ecx
push edi
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager9StartFireEP7CEntityS1_fhja
jmp short loc_73a0d1
loc_73a06a:
mov al, byte ptr [esi + 011h]
test al, al
jne short loc_73a0d1
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_73a07e
lea ecx, [edi + 4]
loc_73a07e:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_73a08d
lea eax, [edx + 030h]
jmp short loc_73a090
loc_73a08d:
add eax, 4
loc_73a090:
fld dword ptr [eax]
lea edx, [esp + 020h]
fsub dword ptr [ecx]
push edx
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
mov ecx, edi
fxch st(1)
fstp dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
call near ptr _ZN4CPed17GetLocalDirectionERK9CVector2D
mov edx, dword ptr [esi - 018h]
push eax
mov eax, dword ptr [esp + 01Ch]
movsx ecx, word ptr [eax + 022h]
mov eax, dword ptr [esi + 8]
push 3
push ecx
push edx
push eax
push edi
call near ptr _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi
add esp, 018h
mov byte ptr [esi + 011h], 1
loc_73a0d1:
test ebp, ebp
jg near ptr loc_739fa0
loc_73a0d9:
mov eax, dword ptr [esi - 018h]
cmp eax, 029h
jne near ptr loc_73a1af
mov al, byte ptr [esi + 011h]
test al, al
jne near ptr loc_73a239
mov ecx, dword ptr [esi + 4]
push 1
push ecx
lea edx, [esp + 03Ch]
push edx
lea eax, [esi - 014h]
push eax
call near ptr _ZN6CWorld15SprayPaintWorldER7CVectorS1_fb
add esp, 010h
test eax, eax
je near ptr loc_73a239
cmp eax, 2
fld dword ptr [esp + 038h]
mov byte ptr [esi + 011h], 1
fmul dword ptr [esi - 4]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esi]
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fmul dword ptr [esi - 8]
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fld dword ptr [esp + 038h]
fmul st(0), st(2)
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 03Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 048h]
fld dword ptr [esi - 8]
fsub st(0), st(1)
fstp dword ptr [esi - 8]
fstp st(0)
fstp st(0)
fld dword ptr [esi - 4]
fsub dword ptr [esp + 044h]
fstp dword ptr [esi - 4]
fld dword ptr [esi]
fsub dword ptr [esp + 048h]
fstp dword ptr [esi]
fld dword ptr [esi - 8]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esi - 8]
fld dword ptr [esi - 4]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esi - 4]
fld dword ptr [esi]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esi]
jne near ptr loc_73a239
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 8]
add esp, 4
cmp ecx, eax
jne near ptr loc_73a239
push 03F800000h
push 0
push 02Bh
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
jmp near ptr loc_73a239
loc_73a1af:
cmp eax, 02Ah
jne short loc_73a1f0
mov al, byte ptr [esi + 011h]
test al, al
jne short loc_73a239
mov ecx, dword ptr [esi + 4]
push 040000000h
push ecx
lea edx, [esi - 014h]
mov ecx, dword ptr [edx]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov ecx, offset gFireManager
mov dword ptr [eax + 8], edx
call near ptr _ZN12CFireManager24ExtinguishPointWithWaterE7CVectorff
test al, al
je short loc_73a239
mov byte ptr [esi + 011h], 1
jmp short loc_73a239
loc_73a1f0:
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov ecx, dword ptr [esp + 014h]
add eax, ecx
test al, 3
jne short loc_73a21c
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [esi - 0Ch]
mov ecx, dword ptr [esi - 010h]
push edx
mov edx, dword ptr [esi - 014h]
push 040800000h
push eax
push ecx
push edx
call near ptr sub_5659f0
add esp, 014h
loc_73a21c:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi - 0Ch]
mov edx, dword ptr [esi - 010h]
push eax
mov eax, dword ptr [esi - 014h]
push 03DCCCCCDh
push ecx
push edx
push eax
call near ptr sub_56b910
add esp, 014h
loc_73a239:
mov edx, dword ptr [esp + 014h]
inc edx
add esi, 02Ch
cmp esi, offset unk_c8a7d8
mov dword ptr [esp + 014h], edx
jl near ptr loc_739e80
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
