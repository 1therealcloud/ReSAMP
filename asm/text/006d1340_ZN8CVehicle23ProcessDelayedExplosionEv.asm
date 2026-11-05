.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern unk_858cf0:byte
public _ZN8CVehicle23ProcessDelayedExplosionEv
public loc_6d1373
public loc_6d137c
public loc_6d1399
.text segment byte public use32 'CODE'
_ZN8CVehicle23ProcessDelayedExplosionEv:
push esi
mov esi, ecx
push edi
mov di, word ptr [esi + 04DEh]
test di, di
je short loc_6d1399
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858cf0]
call near ptr __ftol2
movzx ecx, di
cmp ecx, eax
ja short loc_6d1373
mov word ptr [esi + 04DEh], 0
jmp short loc_6d137c
loc_6d1373:
sub edi, eax
mov word ptr [esi + 04DEh], di
loc_6d137c:
cmp word ptr [esi + 04DEh], 0
ja short loc_6d1399
mov eax, dword ptr [esi + 04E0h]
mov edx, dword ptr [esi]
push 0
push eax
mov ecx, esi
call dword ptr [edx + 0A4h]
loc_6d1399:
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
