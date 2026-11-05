.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
public _ZN8CVehicle15ProcessCarAlarmEv
public loc_6d223f
public loc_6d224d
.text segment byte public use32 'CODE'
_ZN8CVehicle15ProcessCarAlarmEv:
push esi
push edi
mov edi, ecx
mov si, word ptr [edi + 045Ch]
test si, si
je short loc_6d224d
db 066h,081h,0FEh,0FFh,0FFh ; cmp si, 0xffff
je short loc_6d224d
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
fld st(0)
call near ptr __ftol2
movzx ecx, si
cmp ecx, eax
jae short loc_6d223f
mov word ptr [edi + 045Ch], 0
fstp st(0)
mov dword ptr [edi + 0514h], 0
pop edi
pop esi
ret
loc_6d223f:
call near ptr __ftol2
sub esi, eax
mov word ptr [edi + 045Ch], si
loc_6d224d:
pop edi
pop esi
ret
.text ends
end
