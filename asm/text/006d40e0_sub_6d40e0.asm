.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fOne:byte
extern unk_858620:byte
public sub_6d40e0
public loc_6d4103
public loc_6d411f
public loc_6d4125
public loc_6d4147
public loc_6d415e
public loc_6d4175
public loc_6d418c
public loc_6d41a3
public loc_6d41ba
public loc_6d41d4
public loc_6d41f0
.text segment byte public use32 'CODE'
sub_6d40e0:
push ecx
mov eax, dword ptr [ecx + 0594h]
cmp eax, 4
jne short loc_6d4103
movzx eax, byte ptr [ecx + 09D8h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858620]
jmp short loc_6d4125
loc_6d4103:
cmp eax, 3
jne short loc_6d411f
movzx edx, byte ptr [ecx + 0A10h]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858620]
jmp short loc_6d4125
loc_6d411f:
fld dword ptr ds:[fOne]
loc_6d4125:
movsx eax, word ptr [ecx + 022h]
add eax, 0FFFFFE57h
cmp eax, 097h
db 0Fh,087h,081h,00h,00h,00h ; ja 0x6d41ba
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d41f0]
dd offset loc_6d41f0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d41d4]
dd offset loc_6d41d4
loc_6d4147:
db 0C7h,044h,024h,00h,028h,00h,00h,00h ; mov dword ptr [esp], 0x28
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fdiv st(0), st(1)
call near ptr __ftol2
fstp st(0)
pop ecx
ret
loc_6d415e:
db 0C7h,044h,024h,00h,050h,00h,00h,00h ; mov dword ptr [esp], 0x50
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fdiv st(0), st(1)
call near ptr __ftol2
fstp st(0)
pop ecx
ret
loc_6d4175:
db 0C7h,044h,024h,00h,011h,00h,00h,00h ; mov dword ptr [esp], 0x11
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fdiv st(0), st(1)
call near ptr __ftol2
fstp st(0)
pop ecx
ret
loc_6d418c:
db 0C7h,044h,024h,00h,02Dh,00h,00h,00h ; mov dword ptr [esp], 0x2d
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fdiv st(0), st(1)
call near ptr __ftol2
fstp st(0)
pop ecx
ret
loc_6d41a3:
db 0C7h,044h,024h,00h,064h,00h,00h,00h ; mov dword ptr [esp], 0x64
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fdiv st(0), st(1)
call near ptr __ftol2
fstp st(0)
pop ecx
ret
loc_6d41ba:
db 0C7h,044h,024h,00h,03Ch,00h,00h,00h ; mov dword ptr [esp], 0x3c
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fdiv st(0), st(1)
call near ptr __ftol2
fstp st(0)
pop ecx
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6d41d4:
dd offset loc_6d41ba
dd offset loc_6d4147
dd offset loc_6d415e
dd offset loc_6d4175
dd offset loc_6d41a3
dd offset loc_6d418c
dd offset loc_6d41ba
loc_6d41f0:
db 00h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,01h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,01h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,02h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,00h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,00h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,03h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,04h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,05h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
