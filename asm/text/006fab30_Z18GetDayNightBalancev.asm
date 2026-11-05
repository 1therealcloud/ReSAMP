.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CClock20ms_nGameClockSecondsE:byte
extern fOne:byte
extern fZero:byte
extern unk_859044:byte
extern unk_859e2c:byte
extern unk_86be94:byte
extern unk_86be98:byte
extern unk_86be9c:byte
public _Z18GetDayNightBalancev
public loc_6fab97
public loc_6fabb0
public loc_6fabd9
.text segment byte public use32 'CODE'
_Z18GetDayNightBalancev:
push ecx
movzx eax, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
movzx ecx, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
imul eax, eax, 03Ch
movzx edx, word ptr ds:[_ZN6CClock20ms_nGameClockSecondsE]
add eax, ecx
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_859044]
faddp st(1), st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 5
jnp short loc_6fabd9
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_86be9c]
fnstsw ax
test ah, 5
jp short loc_6fab97
fld dword ptr ds:[unk_86be9c]
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fmul dword ptr ds:[unk_859044]
pop ecx
ret
loc_6fab97:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_86be98]
fnstsw ax
test ah, 5
jp short loc_6fabb0
fld dword ptr ds:[fZero]
pop ecx
ret
loc_6fabb0:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_86be94]
fnstsw ax
test ah, 5
jp short loc_6fabd9
fld dword ptr ds:[unk_86be94]
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fmul dword ptr ds:[unk_859044]
fsubr dword ptr ds:[fOne]
pop ecx
ret
loc_6fabd9:
fld dword ptr ds:[fOne]
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
