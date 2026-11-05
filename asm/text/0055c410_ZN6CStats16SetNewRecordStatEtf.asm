.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats14StatTypesFloatE:byte
extern _ZN6CStats20CheckForStatsMessageEb:near
extern __ftol2:near
extern unk_b78e20:byte
public _ZN6CStats16SetNewRecordStatEtf
public loc_55c428
public loc_55c42f
public loc_55c440
public loc_55c453
.text segment byte public use32 'CODE'
_ZN6CStats16SetNewRecordStatEtf:
mov cx, word ptr [esp + 4]
cmp cx, 052h
push esi
movzx esi, cx
jae short loc_55c428
fld dword ptr [esi*4 + _ZN6CStats14StatTypesFloatE]
jmp short loc_55c42f
loc_55c428:
fild dword ptr [esi*4 + unk_b78e20]
loc_55c42f:
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
je short loc_55c440
fstp st(0)
fld dword ptr [esp + 0Ch]
loc_55c440:
cmp cx, 052h
jae short loc_55c453
fstp dword ptr [esi*4 + _ZN6CStats14StatTypesFloatE]
pop esi
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55c453:
call near ptr __ftol2
movsx eax, ax
mov dword ptr [esi*4 + unk_b78e20], eax
pop esi
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
