.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree11FillPaletteEPh:near
extern _ZN8COctTree8ms_levelE:byte
public _ZN12COctTreeBase11FillPaletteEPh
public loc_5a72a6
.text segment byte public use32 'CODE'
_ZN12COctTreeBase11FillPaletteEPh:
xor edx, edx
mov dword ptr ds:[_ZN8COctTree8ms_levelE], edx
cmp dword ptr [ecx + 02Ch], edx
mov eax, dword ptr [esp + 4]
je short loc_5a72a6
mov byte ptr [eax], dl
mov byte ptr [eax + 1], dl
mov byte ptr [eax + 2], dl
mov byte ptr [eax + 3], dl
mov dword ptr ds:[_ZN8COctTree8ms_levelE], 1
loc_5a72a6:
mov dword ptr [esp + 4], eax
jmp near ptr _ZN8COctTree11FillPaletteEPh
db 090h
.text ends
end
