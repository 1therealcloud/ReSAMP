.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN24CPlayerInfoSaveStructure7ExtractEP11CPlayerInfo:near
public _ZN11CPlayerInfo4LoadEv
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo4LoadEv:
sub esp, 02Ch
push esi
lea eax, [esp + 4]
push 4
push eax
mov esi, ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea ecx, [esp + 010h]
push 028h
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 010h
push esi
lea ecx, [esp + 0Ch]
call near ptr _ZN24CPlayerInfoSaveStructure7ExtractEP11CPlayerInfo
mov al, 1
pop esi
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
