.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CObject12CanBeDeletedEv
public loc_59f134
public loc_59f137
public loc_59f13c
.text segment byte public use32 'CODE'
_ZN7CObject12CanBeDeletedEv:
movzx eax, byte ptr [ecx + 013Ch]
dec eax
cmp eax, 5
db 077h,0Ah ; ja 0x59f137
db 0FFh,024h,085h,03Ch,0F1h,059h,00h ; jmp dword ptr [eax*4 + 0x59f13c]
loc_59f134:
xor al, al
ret
loc_59f137:
mov al, 1
ret
db 08Bh,0FFh
loc_59f13c:
dd offset loc_59f137
db 034h,0F1h,059h,00h,037h,0F1h,059h,00h,034h,0F1h,059h,00h,034h,0F1h,059h,00h
db 034h,0F1h,059h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
