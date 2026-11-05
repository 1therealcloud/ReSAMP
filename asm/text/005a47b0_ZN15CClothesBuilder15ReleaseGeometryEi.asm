.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19SetModelIsDeletableEi:near
public _ZN15CClothesBuilder15ReleaseGeometryEi
public loc_5a47c0
public loc_5a47d4
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder15ReleaseGeometryEi:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_5a47d4
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5a47c0:
dec esi
lea eax, [esi + 0180h]
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
test esi, esi
jne short loc_5a47c0
loc_5a47d4:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
