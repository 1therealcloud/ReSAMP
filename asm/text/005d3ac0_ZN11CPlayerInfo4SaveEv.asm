.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN24CPlayerInfoSaveStructure9ConstructEP11CPlayerInfo:near
public _ZN11CPlayerInfo4SaveEv
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo4SaveEv:
sub esp, 02Ch
push ecx
lea ecx, [esp + 8]
mov dword ptr [esp + 4], 028h
call near ptr _ZN24CPlayerInfoSaveStructure9ConstructEP11CPlayerInfo
db 08Dh,044h,024h,00h ; lea eax, [esp]
push 4
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea ecx, [esp + 0Ch]
push 028h
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov al, 1
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
