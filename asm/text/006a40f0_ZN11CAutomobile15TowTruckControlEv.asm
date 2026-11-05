.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN4CPad15GetCarGunUpDownEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZNK4CPed8IsPlayerEv:near
extern __fabs:near
extern __ftol2:near
extern fZero:byte
extern unk_85862c:byte
extern unk_87108c:byte
extern unk_871090:byte
extern unk_871094:byte
extern unk_871098:byte
extern unk_8d313c:byte
extern unk_8d3140:byte
public _ZN11CAutomobile15TowTruckControlEv
public loc_6a416a
public loc_6a41d2
public loc_6a420d
public loc_6a4262
public loc_6a4299
public loc_6a42a0
public loc_6a4345
public loc_6a43c1
public loc_6a43d5
public loc_6a43eb
public loc_6a43ee
.text segment byte public use32 'CODE'
_ZN11CAutomobile15TowTruckControlEv:
sub esp, 06Ch
push esi
mov esi, ecx
test byte ptr [esi + 036h], 0F8h
jne near ptr loc_6a43ee
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je near ptr loc_6a43ee
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_6a43ee
mov ecx, dword ptr [esi + 0460h]
push ebx
push ebp
push edi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov edi, eax
test edi, edi
je near ptr loc_6a43eb
mov ecx, edi
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx eax, ax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fabs
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 041h
jne near ptr loc_6a42a0
mov eax, dword ptr [esi + 04C8h]
xor ebx, ebx
test eax, eax
je short loc_6a416a
mov ebx, dword ptr ds:[unk_8d3140]
loc_6a416a:
mov ecx, edi
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx ecx, ax
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6a420d
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, edi
mov dword ptr [esp + 014h], edx
movzx ebx, bx
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx eax, ax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_871090]
fmul dword ptr [esp + 014h]
call near ptr __ftol2
movzx edx, word ptr [esi + 086Ch]
movsx ecx, ax
sub edx, ecx
cmp ebx, edx
jle short loc_6a41d2
mov eax, ebx
jmp near ptr loc_6a4299
loc_6a41d2:
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, edi
mov dword ptr [esp + 010h], eax
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx ecx, ax
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_871090]
fmul dword ptr [esp + 010h]
call near ptr __ftol2
movsx edx, ax
movzx eax, word ptr [esi + 086Ch]
sub eax, edx
jmp near ptr loc_6a4299
loc_6a420d:
mov ax, word ptr ds:[unk_8d313c]
cmp word ptr [esi + 086Ch], ax
jae near ptr loc_6a42a0
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 010h], ecx
mov ecx, edi
movzx ebx, ax
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx edx, ax
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_87108c]
fmul dword ptr [esp + 010h]
call near ptr __ftol2
movzx ecx, word ptr [esi + 086Ch]
movsx eax, ax
sub ecx, eax
cmp ebx, ecx
jge short loc_6a4262
mov eax, ebx
jmp short loc_6a4299
loc_6a4262:
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, edi
mov dword ptr [esp + 010h], edx
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx eax, ax
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_87108c]
fmul dword ptr [esp + 010h]
call near ptr __ftol2
movsx ecx, ax
movzx eax, word ptr [esi + 086Ch]
sub eax, ecx
loc_6a4299:
mov word ptr [esi + 086Ch], ax
loc_6a42a0:
mov dx, word ptr ds:[unk_8d313c]
cmp word ptr [esi + 086Ch], dx
jne near ptr loc_6a43eb
mov eax, dword ptr [esi + 04C8h]
test eax, eax
jne near ptr loc_6a43eb
mov eax, dword ptr [esi]
push esi
push 0
lea ecx, [esp + 020h]
push ecx
mov ecx, esi
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
call dword ptr [eax + 0F0h]
test al, al
je near ptr loc_6a43eb
push 0
push 0
push 0
push 1
push 0
lea edx, [esp + 050h]
push edx
push 010h
lea eax, [esp + 02Ch]
push eax
push 1
lea ecx, [esp + 03Ch]
push 041200000h
push ecx
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
xor ebp, ebp
add esp, 02Ch
cmp word ptr [esp + 010h], bp
jle near ptr loc_6a43eb
mov bl, 8
loc_6a4345:
movsx edx, bp
mov edi, dword ptr [esp + edx*4 + 03Ch]
cmp edi, esi
je short loc_6a43c1
mov eax, dword ptr [edi]
push esi
push 1
lea ecx, [esp + 02Ch]
push ecx
mov ecx, edi
call dword ptr [eax + 0ECh]
test al, al
je short loc_6a43c1
test byte ptr [edi + 0428h], bl
jne short loc_6a43c1
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 038h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_871094]
fnstsw ax
test ah, 5
jp short loc_6a43c1
mov edx, dword ptr [esp + 038h]
push edx
call near ptr __fabs
fcomp dword ptr ds:[unk_871098]
add esp, 4
fnstsw ax
test ah, 5
jnp short loc_6a43d5
loc_6a43c1:
inc ebp
cmp bp, word ptr [esp + 010h]
jl near ptr loc_6a4345
pop edi
pop ebp
pop ebx
pop esi
add esp, 06Ch
ret
loc_6a43d5:
mov eax, dword ptr [edi]
push 0
push esi
mov ecx, edi
call dword ptr [eax + 0F4h]
db 066h,081h,086h,06Ch,08h,00h,00h,09Ch,0FFh ; add word ptr [esi + 0x86c], 0xff9c
loc_6a43eb:
pop edi
pop ebp
pop ebx
loc_6a43ee:
pop esi
add esp, 06Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
