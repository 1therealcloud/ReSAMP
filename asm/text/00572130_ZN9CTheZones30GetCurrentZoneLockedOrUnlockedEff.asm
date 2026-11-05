.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859a94:byte
extern unk_865060:byte
extern unk_ba3739:byte
public _ZN9CTheZones30GetCurrentZoneLockedOrUnlockedEff
.text segment byte public use32 'CODE'
_ZN9CTheZones30GetCurrentZoneLockedOrUnlockedEff:
fld dword ptr [esp + 4]
push esi
fadd dword ptr ds:[unk_859a94]
fmul dword ptr ds:[unk_865060]
call near ptr __ftol2
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_859a94]
movzx esi, al
fmul dword ptr ds:[unk_865060]
call near ptr __ftol2
movzx eax, al
lea ecx, [esi + esi*4]
shl ecx, 1
sub ecx, eax
mov al, byte ptr [ecx + unk_ba3739]
test al, al
setne al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
