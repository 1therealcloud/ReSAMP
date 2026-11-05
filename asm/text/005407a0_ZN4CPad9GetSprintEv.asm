.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad9GetSprintEv
public loc_5407bd
public loc_5407c6
public loc_5407cf
public loc_5407d4
.text segment byte public use32 'CODE'
_ZN4CPad9GetSprintEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,025h ; jne 0x5407cf
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,019h ; ja 0x5407cf
db 0FFh,024h,085h,0D4h,07h,054h,00h ; jmp dword ptr [eax*4 + 0x5407d4]
loc_5407bd:
cmp word ptr [ecx + 020h], 0
setne al
ret
loc_5407c6:
cmp word ptr [ecx + 022h], 0
setne al
ret
loc_5407cf:
xor al, al
ret
db 08Bh,0FFh
loc_5407d4:
dd offset loc_5407bd
db 0BDh,07h,054h,00h,0C6h,07h,054h,00h,0BDh,07h,054h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
