.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN22CGangWarsSaveStructure7ExtractEv:near
public _ZN9CGangWars4LoadEv
.text segment byte public use32 'CODE'
_ZN9CGangWars4LoadEv:
sub esp, 05Ch
db 08Dh,044h,024h,00h ; lea eax, [esp]
push 4
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea ecx, [esp + 0Ch]
push 058h
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 010h
lea ecx, [esp + 4]
call near ptr _ZN22CGangWarsSaveStructure7ExtractEv
mov al, 1
add esp, 05Ch
ret
db 090h,090h,090h
.text ends
end
