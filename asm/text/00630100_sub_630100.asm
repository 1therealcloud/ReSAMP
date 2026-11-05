.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CLocalisation5BloodEv:near
extern _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij:near
extern _ZN4CPed3SayEtjfhhh:near
public sub_630100
public loc_630117
public loc_630136
public loc_630155
public loc_63019a
public loc_6301b5
public loc_6301bc
.text segment byte public use32 'CODE'
sub_630100:
mov ecx, dword ptr [ecx + 0Ch]
lea eax, [ecx - 031h]
cmp eax, 5
push esi
db 0Fh,087h,08Ah,00h,00h,00h ; ja 0x63019a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6301bc]
dd offset loc_6301bc
loc_630117:
mov ecx, dword ptr [esp + 8]
push 0
push 0
push 0
push 03F800000h
push 0
push 0155h
call near ptr _ZN4CPed3SayEtjfhhh
pop esi
ret 4
loc_630136:
mov ecx, dword ptr [esp + 8]
push 0
push 0
push 0
push 03F800000h
push 0
push 0156h
call near ptr _ZN4CPed3SayEtjfhhh
pop esi
ret 4
loc_630155:
mov esi, dword ptr [esp + 8]
push 0
push 0
push 0
push 03F800000h
push 0
push 0156h
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
call near ptr _ZN13CLocalisation5BloodEv
test al, al
je short loc_6301b5
push 0
push 0
push 0
push esi
push 03F800000h
push 0
push 077h
lea ecx, [esi + 0138h]
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
pop esi
ret 4
loc_63019a:
mov ecx, dword ptr [esp + 8]
push 0
push 0
push 0
push 03F800000h
push 0
push 0157h
call near ptr _ZN4CPed3SayEtjfhhh
loc_6301b5:
pop esi
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6301bc:
dd offset loc_630136
dd offset loc_630136
dd offset loc_6301b5
dd offset loc_63019a
dd offset loc_630117
dd offset loc_630155
nop
nop
nop
nop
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
