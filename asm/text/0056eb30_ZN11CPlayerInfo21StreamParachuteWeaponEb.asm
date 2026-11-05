.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CCamera21CalculateGroundHeightEj:near
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_86501c:byte
public _ZN11CPlayerInfo21StreamParachuteWeaponEb
public loc_56eb44
public loc_56eb6c
public loc_56eb70
public loc_56eba8
public loc_56ebd3
public loc_56ebdf
public loc_56ebe2
public loc_56ec0a
public loc_56ec14
public loc_56ec15
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo21StreamParachuteWeaponEb:
push esi
mov esi, ecx
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
mov al, byte ptr [esp + 8]
je short loc_56eb70
test al, al
jne short loc_56eb6c
loc_56eb44:
mov al, byte ptr [esi + 0188h]
test al, al
je short loc_56eb6c
push 0173h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
mov byte ptr [esi + 0188h], 0
mov dword ptr [esi + 018Ch], 0
loc_56eb6c:
pop esi
ret 4
loc_56eb70:
test al, al
je short loc_56eb44
mov eax, dword ptr [esi]
test eax, eax
je near ptr loc_56ec15
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je near ptr loc_56ec15
push edi
mov edi, dword ptr [eax + 058Ch]
test edi, edi
je short loc_56ec14
mov eax, dword ptr [edi + 0594h]
cmp eax, 4
je short loc_56eba8
cmp eax, 3
jne short loc_56ec14
loc_56eba8:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr [esi + 018Ch]
cmp ecx, eax
jbe short loc_56ebd3
sub ecx, eax
mov dword ptr [esi + 018Ch], ecx
jmp short loc_56ec14
loc_56ebd3:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_56ebdf
lea edi, [eax + 030h]
jmp short loc_56ebe2
loc_56ebdf:
add edi, 4
loc_56ebe2:
push 0
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21CalculateGroundHeightEj
fsubr dword ptr [edi + 8]
fcomp dword ptr ds:[unk_86501c]
fnstsw ax
test ah, 041h
jne short loc_56ec0a
mov dword ptr [esi + 018Ch], 01388h
jmp short loc_56ec14
loc_56ec0a:
mov dword ptr [esi + 018Ch], 0
loc_56ec14:
pop edi
loc_56ec15:
mov eax, dword ptr [esi + 018Ch]
test eax, eax
jbe near ptr loc_56eb44
push 4
push 0173h
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
mov byte ptr [esi + 0188h], 1
pop esi
ret 4
db 090h,090h,090h
.text ends
end
