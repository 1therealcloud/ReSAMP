.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6c26f0
public loc_6c2703
public loc_6c2709
public loc_6c270f
public loc_6c2715
public loc_6c271b
public loc_6c2721
public loc_6c2726
public loc_6c2728
.text segment byte public use32 'CODE'
sub_6c26f0:
mov ecx, dword ptr [esp + 4]
or eax, 0FFFFFFFFh
cmp ecx, 5
db 077h,02Ah ; ja 0x6c2726
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6c2728]
dd offset loc_6c2728
loc_6c2703:
mov eax, 010h
ret
loc_6c2709:
mov eax, 011h
ret
loc_6c270f:
mov eax, 0Ah
ret
loc_6c2715:
mov eax, 8
ret
loc_6c271b:
mov eax, 0Bh
ret
loc_6c2721:
mov eax, 9
loc_6c2726:
ret
nop
loc_6c2728:
dd offset loc_6c2703
dd offset loc_6c2709
dd offset loc_6c270f
dd offset loc_6c2715
dd offset loc_6c271b
dd offset loc_6c2721
.text ends
end
