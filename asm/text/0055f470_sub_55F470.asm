.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CClock20ms_nGameClockSecondsE:byte
extern unk_859044:byte
public _sub_55F470
.text segment byte public use32 'CODE'
_sub_55F470:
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
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
