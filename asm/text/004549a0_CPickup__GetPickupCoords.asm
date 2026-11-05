.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c48:byte
public CPickup__GetPickupCoords
.text segment byte public use32 'CODE'
CPickup__GetPickupCoords:
push ecx
movsx eax, word ptr [ecx + 014h]
movsx edx, word ptr [ecx + 012h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
movsx eax, word ptr [ecx + 010h]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
fmul dword ptr ds:[unk_858c48]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c48]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
