.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d58a0
public loc_4d58b4
public loc_4d58ba
public loc_4d58c0
public loc_4d58c6
public loc_4d58cc
public loc_4d58d2
public loc_4d58d8
public loc_4d58de
public loc_4d58e4
public loc_4d58ea
public loc_4d58f0
public loc_4d58f6
public loc_4d58fc
public loc_4d5902
public loc_4d5908
public loc_4d590e
public loc_4d5914
public loc_4d591a
public loc_4d591f
public loc_4d5920
.text segment byte public use32 'CODE'
sub_4d58a0:
mov ecx, dword ptr [esp + 4]
or eax, 0FFFFFFFFh
dec ecx
cmp ecx, 011h
db 077h,072h ; ja 0x4d591f
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4d5920]
dd offset loc_4d5920
loc_4d58b4:
mov eax, 3
ret
loc_4d58ba:
mov eax, 5
ret
loc_4d58c0:
mov eax, 020h
ret
loc_4d58c6:
mov eax, 016h
ret
loc_4d58cc:
mov eax, 022h
ret
loc_4d58d2:
mov eax, 018h
ret
loc_4d58d8:
mov eax, 029h
ret
loc_4d58de:
mov eax, 033h
ret
loc_4d58e4:
mov eax, 02Bh
ret
loc_4d58ea:
mov eax, 035h
ret
loc_4d58f0:
mov eax, 02Ah
ret
loc_4d58f6:
mov eax, 034h
ret
loc_4d58fc:
mov eax, 021h
ret
loc_4d5902:
mov eax, 017h
ret
loc_4d5908:
mov eax, 01Fh
ret
loc_4d590e:
mov eax, 015h
ret
loc_4d5914:
mov eax, 4
ret
loc_4d591a:
mov eax, 8
loc_4d591f:
ret
loc_4d5920:
dd offset loc_4d58b4
dd offset loc_4d58ba
dd offset loc_4d58c0
dd offset loc_4d58c6
dd offset loc_4d58cc
dd offset loc_4d58d2
dd offset loc_4d58d8
dd offset loc_4d58de
dd offset loc_4d58e4
dd offset loc_4d58ea
dd offset loc_4d58f6
dd offset loc_4d58f0
dd offset loc_4d58fc
dd offset loc_4d5902
dd offset loc_4d5908
dd offset loc_4d590e
dd offset loc_4d5914
dd offset loc_4d591a
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
