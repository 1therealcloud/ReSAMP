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
public _ZN6CStats20RegisterBestPositionEii
public loc_55a177
public loc_55a17e
public loc_55a1a2
public loc_55a1b7
public loc_55a1c6
public loc_55a1cd
public loc_55a1e6
public loc_55a1f9
.text segment byte public use32 'CODE'
_ZN6CStats20RegisterBestPositionEii:
mov ecx, dword ptr [esp + 4]
cmp cx, 052h
push esi
movzx esi, cx
jae short loc_55a177
fld dword ptr [esi*4 + _ZN6CStats14StatTypesFloatE]
jmp short loc_55a17e
loc_55a177:
fild dword ptr [esi*4 + unk_b78e20]
loc_55a17e:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_55a1b7
cmp cx, 052h
fild dword ptr [esp + 0Ch]
jae short loc_55a1a2
fstp dword ptr [esi*4 + _ZN6CStats14StatTypesFloatE]
pop esi
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55a1a2:
call near ptr __ftol2
movsx eax, ax
mov dword ptr [esi*4 + unk_b78e20], eax
pop esi
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55a1b7:
cmp cx, 052h
jae short loc_55a1c6
fld dword ptr [esi*4 + _ZN6CStats14StatTypesFloatE]
jmp short loc_55a1cd
loc_55a1c6:
fild dword ptr [esi*4 + unk_b78e20]
loc_55a1cd:
fild dword ptr [esp + 0Ch]
fstp dword ptr [esp + 8]
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jnp short loc_55a1e6
fstp st(0)
fld dword ptr [esp + 8]
loc_55a1e6:
cmp cx, 052h
jae short loc_55a1f9
fstp dword ptr [esi*4 + _ZN6CStats14StatTypesFloatE]
pop esi
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55a1f9:
call near ptr __ftol2
movsx ecx, ax
mov dword ptr [esi*4 + unk_b78e20], ecx
pop esi
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
db 090h,090h
.text ends
end
