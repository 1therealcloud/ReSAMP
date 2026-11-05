.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MaxPaletteIndexFree:byte
extern _PaletteIndexFree:byte
extern unk_b4e9f0:byte
public _ReleasePalette
public loc_4cb71a
.text segment byte public use32 'CODE'
_ReleasePalette:
mov eax, dword ptr ds:[_MaxPaletteIndexFree]
test eax, eax
je short loc_4cb71a
mov ecx, dword ptr ds:[_PaletteIndexFree]
dec eax
mov dword ptr ds:[_MaxPaletteIndexFree], eax
movzx eax, word ptr [ecx + eax*2]
ret
loc_4cb71a:
mov ecx, dword ptr ds:[unk_b4e9f0]
mov eax, ecx
inc ecx
mov dword ptr ds:[unk_b4e9f0], ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
