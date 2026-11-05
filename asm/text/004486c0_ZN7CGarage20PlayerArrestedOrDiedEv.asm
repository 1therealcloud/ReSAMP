.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CGarage20PlayerArrestedOrDiedEv
public loc_4486d8
public loc_4486e7
public loc_4486ec
public loc_4486fb
public loc_4486fc
public loc_448704
.text segment byte public use32 'CODE'
_ZN7CGarage20PlayerArrestedOrDiedEv:
movzx eax, byte ptr [ecx + 04Ch]
dec eax
cmp eax, 02Ch
db 077h,031h ; ja 0x4486fb
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x448704]
dd offset loc_448704
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4486fc]
dd offset loc_4486fc
loc_4486d8:
mov al, byte ptr [ecx + 04Dh]
test al, al
je short loc_4486e7
cmp al, 1
jbe short loc_4486fb
cmp al, 3
ja short loc_4486fb
loc_4486e7:
mov byte ptr [ecx + 04Dh], 3
ret
loc_4486ec:
mov al, byte ptr [ecx + 04Dh]
test al, al
jbe short loc_4486fb
cmp al, 3
ja short loc_4486fb
mov byte ptr [ecx + 04Dh], 2
loc_4486fb:
ret
loc_4486fc:
dd offset loc_4486ec
dd offset loc_4486d8
loc_448704:
db 00h,01h,01h,01h,01h,00h,00h,00h,00h,00h,00h,00h,01h,00h,00h,00h
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h
db 00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,00h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
