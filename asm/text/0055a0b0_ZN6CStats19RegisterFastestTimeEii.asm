.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats14StatTypesFloatE:byte
extern _ZN6CStats20CheckForStatsMessageEb:near
extern __ftol2:near
extern fZero:byte
extern unk_b78e20:byte
public _ZN6CStats19RegisterFastestTimeEii
public loc_55a0c7
public loc_55a0ce
public loc_55a0f2
public loc_55a107
public loc_55a116
public loc_55a11d
public loc_55a136
public loc_55a149
.text segment byte public use32 'CODE'
_ZN6CStats19RegisterFastestTimeEii:
mov ecx, dword ptr [esp + 4]
cmp cx, 052h
push esi
movzx esi, cx
jae short loc_55a0c7
fld dword ptr [esi*4 + _ZN6CStats14StatTypesFloatE]
jmp short loc_55a0ce
loc_55a0c7:
fild dword ptr [esi*4 + unk_b78e20]
loc_55a0ce:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_55a107
cmp cx, 052h
fild dword ptr [esp + 0Ch]
jae short loc_55a0f2
fstp dword ptr [esi*4 + _ZN6CStats14StatTypesFloatE]
pop esi
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55a0f2:
call near ptr __ftol2
movsx eax, ax
mov dword ptr [esi*4 + unk_b78e20], eax
pop esi
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55a107:
cmp cx, 052h
jae short loc_55a116
fld dword ptr [esi*4 + _ZN6CStats14StatTypesFloatE]
jmp short loc_55a11d
loc_55a116:
fild dword ptr [esi*4 + unk_b78e20]
loc_55a11d:
fild dword ptr [esp + 0Ch]
fstp dword ptr [esp + 8]
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jnp short loc_55a136
fstp st(0)
fld dword ptr [esp + 8]
loc_55a136:
cmp cx, 052h
jae short loc_55a149
fstp dword ptr [esi*4 + _ZN6CStats14StatTypesFloatE]
pop esi
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55a149:
call near ptr __ftol2
movsx ecx, ax
mov dword ptr [esi*4 + unk_b78e20], ecx
pop esi
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
db 090h,090h
.text ends
end
