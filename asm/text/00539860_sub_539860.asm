.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_539860
public loc_539870
public loc_5398ce
public loc_53992e
public loc_53998e
public loc_5399ee
public loc_539a63
public loc_539ad8
public loc_539b4d
public loc_539bc2
public loc_539c37
public loc_539cac
.text segment byte public use32 'CODE'
sub_539860:
push esi
xor edx, edx
add ecx, 8
mov esi, 6
jmp short loc_539870
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_539870:
mov al, byte ptr [ecx - 8]
test al, 1
je short loc_5398ce
test al, 2
jne short loc_5398ce
fld dword ptr [ecx - 4]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_5398ce
fld dword ptr [ecx - 4]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_5398ce
fld dword ptr [ecx]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_5398ce
fld dword ptr [ecx]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_5398ce
fld dword ptr [ecx + 4]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_5398ce
fld dword ptr [ecx + 4]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_5398ce
inc edx
loc_5398ce:
mov al, byte ptr [ecx + 020h]
test al, 1
je short loc_53992e
test al, 2
jne short loc_53992e
fld dword ptr [ecx + 024h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_53992e
fld dword ptr [ecx + 024h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_53992e
fld dword ptr [ecx + 028h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_53992e
fld dword ptr [ecx + 028h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_53992e
fld dword ptr [ecx + 02Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_53992e
fld dword ptr [ecx + 02Ch]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_53992e
inc edx
loc_53992e:
mov al, byte ptr [ecx + 048h]
test al, 1
je short loc_53998e
test al, 2
jne short loc_53998e
fld dword ptr [ecx + 04Ch]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_53998e
fld dword ptr [ecx + 04Ch]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_53998e
fld dword ptr [ecx + 050h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_53998e
fld dword ptr [ecx + 050h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_53998e
fld dword ptr [ecx + 054h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_53998e
fld dword ptr [ecx + 054h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_53998e
inc edx
loc_53998e:
mov al, byte ptr [ecx + 070h]
test al, 1
je short loc_5399ee
test al, 2
jne short loc_5399ee
fld dword ptr [ecx + 074h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_5399ee
fld dword ptr [ecx + 074h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_5399ee
fld dword ptr [ecx + 078h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_5399ee
fld dword ptr [ecx + 078h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_5399ee
fld dword ptr [ecx + 07Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_5399ee
fld dword ptr [ecx + 07Ch]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_5399ee
inc edx
loc_5399ee:
mov al, byte ptr [ecx + 098h]
test al, 1
je short loc_539a63
test al, 2
jne short loc_539a63
fld dword ptr [ecx + 09Ch]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_539a63
fld dword ptr [ecx + 09Ch]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_539a63
fld dword ptr [ecx + 0A0h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_539a63
fld dword ptr [ecx + 0A0h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_539a63
fld dword ptr [ecx + 0A4h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_539a63
fld dword ptr [ecx + 0A4h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_539a63
inc edx
loc_539a63:
mov al, byte ptr [ecx + 0C0h]
test al, 1
je short loc_539ad8
test al, 2
jne short loc_539ad8
fld dword ptr [ecx + 0C4h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_539ad8
fld dword ptr [ecx + 0C4h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_539ad8
fld dword ptr [ecx + 0C8h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_539ad8
fld dword ptr [ecx + 0C8h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_539ad8
fld dword ptr [ecx + 0CCh]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_539ad8
fld dword ptr [ecx + 0CCh]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_539ad8
inc edx
loc_539ad8:
mov al, byte ptr [ecx + 0E8h]
test al, 1
je short loc_539b4d
test al, 2
jne short loc_539b4d
fld dword ptr [ecx + 0ECh]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_539b4d
fld dword ptr [ecx + 0ECh]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_539b4d
fld dword ptr [ecx + 0F0h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_539b4d
fld dword ptr [ecx + 0F0h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_539b4d
fld dword ptr [ecx + 0F4h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_539b4d
fld dword ptr [ecx + 0F4h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_539b4d
inc edx
loc_539b4d:
mov al, byte ptr [ecx + 0110h]
test al, 1
je short loc_539bc2
test al, 2
jne short loc_539bc2
fld dword ptr [ecx + 0114h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_539bc2
fld dword ptr [ecx + 0114h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_539bc2
fld dword ptr [ecx + 0118h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_539bc2
fld dword ptr [ecx + 0118h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_539bc2
fld dword ptr [ecx + 011Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_539bc2
fld dword ptr [ecx + 011Ch]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_539bc2
inc edx
loc_539bc2:
mov al, byte ptr [ecx + 0138h]
test al, 1
je short loc_539c37
test al, 2
jne short loc_539c37
fld dword ptr [ecx + 013Ch]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_539c37
fld dword ptr [ecx + 013Ch]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_539c37
fld dword ptr [ecx + 0140h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_539c37
fld dword ptr [ecx + 0140h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_539c37
fld dword ptr [ecx + 0144h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_539c37
fld dword ptr [ecx + 0144h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_539c37
inc edx
loc_539c37:
mov al, byte ptr [ecx + 0160h]
test al, 1
je short loc_539cac
test al, 2
jne short loc_539cac
fld dword ptr [ecx + 0164h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_539cac
fld dword ptr [ecx + 0164h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_539cac
fld dword ptr [ecx + 0168h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_539cac
fld dword ptr [ecx + 0168h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jp short loc_539cac
fld dword ptr [ecx + 016Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_539cac
fld dword ptr [ecx + 016Ch]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_539cac
inc edx
loc_539cac:
add ecx, 0190h
dec esi
jne near ptr loc_539870
mov eax, edx
pop esi
ret 018h
db 090h
.text ends
end
