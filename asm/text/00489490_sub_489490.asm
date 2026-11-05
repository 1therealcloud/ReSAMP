.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_489490
public loc_4894aa
public loc_4894b7
public loc_4894c4
public loc_4894d1
public loc_4894d8
public loc_4894e8
.text segment byte public use32 'CODE'
sub_489490:
mov eax, dword ptr [esp + 4]
add eax, -4
cmp eax, 012h
db 077h,035h ; ja 0x4894d1
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4894e8]
dd offset loc_4894e8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4894d8]
dd offset loc_4894d8
loc_4894aa:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_4894d1
mov al, 1
ret 010h
loc_4894b7:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_4894d1
mov al, 1
ret 010h
loc_4894c4:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_4894d1
mov al, 1
ret 010h
loc_4894d1:
xor al, al
ret 010h
mov edi, edi
loc_4894d8:
dd offset loc_4894aa
dd offset loc_4894b7
dd offset loc_4894c4
dd offset loc_4894d1
loc_4894e8:
db 00h,00h,03h,01h,01h,01h,01h,01h,01h,01h,01h,01h,03h,03h,03h,03h
db 02h,03h,02h,090h,090h,090h,090h,090h
.text ends
end
