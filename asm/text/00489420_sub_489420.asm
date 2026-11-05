.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_489420
public loc_489435
public loc_489442
public loc_48944f
public loc_48945c
public loc_489469
public loc_489470
.text segment byte public use32 'CODE'
_sub_489420:
mov eax, dword ptr [esp + 4]
add eax, 0FFFFFEE8h
cmp eax, 7
db 077h,03Bh ; ja 0x489469
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x489470]
dd offset loc_489470
loc_489435:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_489469
mov al, 1
ret 018h
loc_489442:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_489469
mov al, 1
ret 018h
loc_48944f:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_489469
mov al, 1
ret 018h
loc_48945c:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_489469
mov al, 1
ret 018h
loc_489469:
xor al, al
ret 018h
mov edi, edi
loc_489470:
dd offset loc_489435
dd offset loc_489435
dd offset loc_489435
dd offset loc_489469
dd offset loc_489435
dd offset loc_489442
dd offset loc_48944f
dd offset loc_48945c
.text ends
end
