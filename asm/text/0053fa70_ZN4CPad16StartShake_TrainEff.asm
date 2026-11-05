.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern __ftol2:near
extern fVehicleLODDistance:byte
extern unk_858ca4:byte
extern unk_8599cc:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_ba6768:byte
public _ZN4CPad16StartShake_TrainEff
public loc_53fab8
public loc_53facd
public loc_53fad8
public loc_53fb3c
.text segment byte public use32 'CODE'
_ZN4CPad16StartShake_TrainEff:
mov al, byte ptr ds:[unk_ba6768]
test al, al
push edi
mov edi, ecx
je near ptr loc_53fb3c
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
jne near ptr loc_53fb3c
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_53fab8
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
cmp ecx, 6
je near ptr loc_53fb3c
loc_53fab8:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
push esi
je short loc_53facd
add eax, 030h
mov esi, eax
mov edx, eax
mov ecx, eax
jmp short loc_53fad8
loc_53facd:
mov eax, offset unk_b6f02c
mov esi, eax
mov edx, eax
mov ecx, eax
loc_53fad8:
fld dword ptr [ecx + 4]
fsub dword ptr [esp + 010h]
fld dword ptr [edx + 4]
fsub dword ptr [esp + 010h]
fmulp st(1), st(0)
fld dword ptr [esi]
pop esi
fsub dword ptr [esp + 8]
fld dword ptr [eax]
fsub dword ptr [esp + 8]
fmulp st(1), st(0)
faddp st(1), st(0)
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_8599cc]
fnstsw ax
test ah, 5
jp short loc_53fb3c
mov eax, 064h
cmp word ptr [edi + 010Ch], ax
jge short loc_53fb3c
fld dword ptr [esp + 0Ch]
mov word ptr [edi + 010Ch], ax
fsqrt
fsubr dword ptr ds:[fVehicleLODDistance]
fadd dword ptr ds:[unk_858ca4]
call near ptr __ftol2
mov byte ptr [edi + 0110h], al
loc_53fb3c:
pop edi
ret 8
.text ends
end
