.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MaxPaletteIndexFree:byte
extern _NumPaletteIndexFree:byte
extern _PaletteIndexFree:byte
extern _RwEngineInstance:byte
public _AddAvailablePaletteIndex
public loc_4cb781
public loc_4cb7ab
.text segment byte public use32 'CODE'
_AddAvailablePaletteIndex:
mov ecx, dword ptr ds:[_MaxPaletteIndexFree]
mov eax, dword ptr ds:[_NumPaletteIndexFree]
cmp ecx, eax
jb short loc_4cb7ab
mov ecx, dword ptr ds:[_PaletteIndexFree]
add eax, 0200h
test ecx, ecx
mov dword ptr ds:[_NumPaletteIndexFree], eax
push 01030411h
jne short loc_4cb781
mov ecx, dword ptr ds:[_RwEngineInstance]
add eax, eax
push eax
call dword ptr [ecx + 0134h]
mov ecx, dword ptr ds:[_MaxPaletteIndexFree]
add esp, 8
mov word ptr [eax + ecx*2], si
inc ecx
mov dword ptr ds:[_PaletteIndexFree], eax
mov dword ptr ds:[_MaxPaletteIndexFree], ecx
ret
loc_4cb781:
lea edx, [eax + eax*1]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push ecx
call dword ptr [eax + 013Ch]
mov ecx, dword ptr ds:[_MaxPaletteIndexFree]
add esp, 0Ch
mov word ptr [eax + ecx*2], si
inc ecx
mov dword ptr ds:[_PaletteIndexFree], eax
mov dword ptr ds:[_MaxPaletteIndexFree], ecx
ret
loc_4cb7ab:
mov edx, dword ptr ds:[_PaletteIndexFree]
mov word ptr [edx + ecx*2], si
inc ecx
mov dword ptr ds:[_MaxPaletteIndexFree], ecx
ret
db 090h,090h,090h
.text ends
end
