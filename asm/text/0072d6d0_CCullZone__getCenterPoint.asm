.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public CCullZone__getCenterPoint
.text segment byte public use32 'CODE'
CCullZone__getCenterPoint:
push ecx
movsx edx, word ptr [ecx + 0Ch]
movsx eax, word ptr [ecx + 0Eh]
add eax, edx
movsx edx, word ptr [ecx + 6]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
movsx eax, word ptr [ecx + 0Ah]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
movsx eax, word ptr [ecx + 2]
fmul dword ptr ds:[unk_858b8c]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
movsx edx, word ptr [ecx + 8]
db 0DAh,044h,024h,00h ; fiadd dword ptr [esp]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
movsx eax, word ptr [ecx + 4]
movsx ecx, word ptr [ecx]
fmul dword ptr ds:[unk_858b8c]
db 0DAh,044h,024h,00h ; fiadd dword ptr [esp]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 8]
db 0DAh,044h,024h,00h ; fiadd dword ptr [esp]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
fmul dword ptr ds:[unk_858b8c]
db 0DAh,044h,024h,00h ; fiadd dword ptr [esp]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
pop ecx
ret 4
db 090h,090h,090h,090h
.text ends
end
