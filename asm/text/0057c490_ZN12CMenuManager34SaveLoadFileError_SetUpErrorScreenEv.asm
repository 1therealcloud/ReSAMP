.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PcSaveHelper:byte
extern _ZN12CMenuManager17SwitchToNewScreenEa:near
public _ZN12CMenuManager34SaveLoadFileError_SetUpErrorScreenEv
public loc_57c4a9
public loc_57c4b1
public loc_57c4b9
public loc_57c4c1
public loc_57c4c8
public loc_57c4cc
public loc_57c4dc
.text segment byte public use32 'CODE'
_ZN12CMenuManager34SaveLoadFileError_SetUpErrorScreenEv:
mov eax, dword ptr ds:[PcSaveHelper]
dec eax
cmp eax, 9
db 077h,02Dh ; ja 0x57c4c8
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x57c4dc]
dd offset loc_57c4dc
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x57c4cc]
dd offset loc_57c4cc
loc_57c4a9:
push 01Dh
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
ret
loc_57c4b1:
push 01Eh
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
ret
loc_57c4b9:
push 01Fh
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
ret
loc_57c4c1:
push 020h
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
loc_57c4c8:
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_57c4cc:
dd offset loc_57c4b1
dd offset loc_57c4b9
dd offset loc_57c4c1
dd offset loc_57c4a9
loc_57c4dc:
db 00h,00h,00h,01h,01h,01h,02h,03h,03h,03h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
