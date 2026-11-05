.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _ZN14CBaseModelInfo11SetColModelEP9CColModelb
public loc_4c4bd0
public loc_4c4bf8
public loc_4c4bfc
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfo11SetColModelEP9CColModelb:
mov dl, byte ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4c4bd0:
test dl, dl
mov dword ptr [ecx + 014h], esi
je short loc_4c4bf8
mov eax, dword ptr [ecx]
or byte ptr [ecx + 012h], 080h
call dword ptr [eax + 014h]
test eax, eax
je short loc_4c4bfc
movsx eax, word ptr [eax + 2]
cmp eax, -1
je short loc_4c4bfc
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor dl, dl
jmp short loc_4c4bd0
loc_4c4bf8:
and byte ptr [ecx + 012h], 07Fh
loc_4c4bfc:
pop esi
ret 8
.text ends
end
