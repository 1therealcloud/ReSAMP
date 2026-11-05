.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN22CGangWarsSaveStructure9ConstructEv:near
public _ZN9CGangWars4SaveEv
.text segment byte public use32 'CODE'
_ZN9CGangWars4SaveEv:
sub esp, 05Ch
lea ecx, [esp + 4]
db 0C7h,044h,024h,00h,058h,00h,00h,00h ; mov dword ptr [esp], 0x58
call near ptr _ZN22CGangWarsSaveStructure9ConstructEv
db 08Dh,044h,024h,00h ; lea eax, [esp]
push 4
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea ecx, [esp + 0Ch]
push 058h
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov al, 1
add esp, 06Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
