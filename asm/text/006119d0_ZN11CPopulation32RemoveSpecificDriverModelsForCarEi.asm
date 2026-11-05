.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN10CStreaming22SetModelTxdIsDeletableEi:near
extern _ZN10CStreaming24GetDefaultCabDriverModelEv:near
public _ZN11CPopulation32RemoveSpecificDriverModelsForCarEi
public loc_6119ec
public loc_611a03
public loc_611a1d
public loc_611a35
public loc_611a36
public loc_611a64
public loc_611a7e
public loc_611a98
public loc_611ab0
public loc_611ad0
.text segment byte public use32 'CODE'
_ZN11CPopulation32RemoveSpecificDriverModelsForCarEi:
mov eax, dword ptr [esp + 4]
add eax, 0FFFFFE67h
cmp eax, 048h
db 077h,057h ; ja 0x611a35
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x611ad0]
dd offset loc_611ad0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x611ab0]
dd offset loc_611ab0
loc_6119ec:
push 017h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov dword ptr [esp + 8], 017h
add esp, 4
jmp near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
loc_611a03:
push 09Bh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov dword ptr [esp + 8], 09Bh
add esp, 4
jmp near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
loc_611a1d:
push esi
call near ptr _ZN10CStreaming24GetDefaultCabDriverModelEv
mov esi, eax
push esi
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push esi
call near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
add esp, 8
pop esi
loc_611a35:
ret
loc_611a36:
push 0F7h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0F7h
call near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
push 0F8h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 0Ch
mov dword ptr [esp + 4], 0F8h
jmp near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
loc_611a64:
push 0FFh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov dword ptr [esp + 8], 0FFh
add esp, 4
jmp near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
loc_611a7e:
push 0108h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov dword ptr [esp + 8], 0108h
add esp, 4
jmp near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
loc_611a98:
push 047h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov dword ptr [esp + 8], 047h
add esp, 4
jmp near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
nop
loc_611ab0:
dd offset loc_611a64
dd offset loc_611a1d
dd offset loc_611a7e
dd offset loc_611a98
dd offset loc_611a03
dd offset loc_611a36
dd offset loc_6119ec
dd offset loc_611a35
loc_611ad0:
db 00h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,01h,07h,07h,02h,07h
db 07h,07h,07h,03h,07h,07h,07h,07h,07h,07h,07h,07h,07h,01h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,04h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,05h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,06h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
