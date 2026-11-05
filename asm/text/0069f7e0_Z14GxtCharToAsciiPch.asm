.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c1bdd0:byte
public _Z14GxtCharToAsciiPch
public loc_69f7f6
public loc_69f800
public loc_69f826
public loc_69f832
public loc_69f83e
public loc_69f84a
public loc_69f856
public loc_69f862
public loc_69f86e
public loc_69f87a
public loc_69f887
public loc_69f893
public loc_69f89e
public loc_69f8a4
public loc_69f8ae
.text segment byte public use32 'CODE'
_Z14GxtCharToAsciiPch:
mov dl, byte ptr [esp + 8]
mov eax, dword ptr [esp + 4]
xor ecx, ecx
test dl, dl
push esi
mov esi, eax
jbe short loc_69f7f6
movzx esi, dl
add esi, eax
loc_69f7f6:
test esi, esi
je near ptr loc_69f8ae
mov dl, 0F1h
loc_69f800:
cmp ecx, 0FFh
jge near ptr loc_69f8ae
mov al, byte ptr [esi]
test al, al
je near ptr loc_69f8ae
cmp al, 080h
jb near ptr loc_69f89e
cmp al, 083h
ja short loc_69f826
add al, 040h
jmp short loc_69f89e
loc_69f826:
cmp al, 084h
jb short loc_69f832
cmp al, 08Dh
ja short loc_69f832
add al, 042h
jmp short loc_69f89e
loc_69f832:
cmp al, 08Eh
jb short loc_69f83e
cmp al, 091h
ja short loc_69f83e
add al, 044h
jmp short loc_69f89e
loc_69f83e:
cmp al, 092h
jb short loc_69f84a
cmp al, 095h
ja short loc_69f84a
add al, 047h
jmp short loc_69f89e
loc_69f84a:
cmp al, 096h
jb short loc_69f856
cmp al, 09Ah
ja short loc_69f856
add al, 049h
jmp short loc_69f89e
loc_69f856:
cmp al, 09Bh
jb short loc_69f862
cmp al, 0A4h
ja short loc_69f862
add al, 04Bh
jmp short loc_69f89e
loc_69f862:
cmp al, 0A5h
jb short loc_69f86e
cmp al, 0A8h
ja short loc_69f86e
add al, 04Dh
jmp short loc_69f89e
loc_69f86e:
cmp al, 0A9h
jb short loc_69f87a
cmp al, 0CCh
ja short loc_69f87a
add al, 050h
jmp short loc_69f89e
loc_69f87a:
cmp al, 0CDh
jne short loc_69f887
mov byte ptr [ecx + unk_c1bdd0], 0D1h
jmp short loc_69f8a4
loc_69f887:
cmp al, 0CEh
jne short loc_69f893
mov byte ptr [ecx + unk_c1bdd0], dl
jmp short loc_69f8a4
loc_69f893:
cmp al, 0CFh
setne al
dec al
and al, 09Ch
add al, 023h
loc_69f89e:
mov byte ptr [ecx + unk_c1bdd0], al
loc_69f8a4:
inc esi
inc ecx
test esi, esi
jne near ptr loc_69f800
loc_69f8ae:
mov byte ptr [ecx + unk_c1bdd0], 0
mov eax, offset unk_c1bdd0
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
