.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern sub_4d6a70:near
extern sub_4d6ad0:near
extern sub_5dec10:near
extern sub_5def20:near
extern sub_5e1950:near
extern sub_5f7f10:near
extern unk_858c58:byte
extern unk_86c310:byte
public _ZN4CPed11SetMoveAnimEv
public loc_5e4a7a
public loc_5e4a88
public loc_5e4a92
public loc_5e4abe
public loc_5e4aca
public loc_5e4ae6
public loc_5e4af8
public loc_5e4b20
public loc_5e4b2f
public loc_5e4b3d
public loc_5e4b54
public loc_5e4b65
public loc_5e4b76
public loc_5e4b8b
public loc_5e4b99
public loc_5e4bab
public loc_5e4bb9
public loc_5e4c04
public loc_5e4c0b
public loc_5e4c0c
public loc_5e4c10
public loc_5e4c2d
public loc_5e4c2e
public loc_5e4c30
.text segment byte public use32 'CODE'
_ZN4CPed11SetMoveAnimEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0530h]
cmp eax, 036h
db 0Fh,084h,01Ch,02h,00h,00h ; je 0x5e4c2e
cmp eax, 037h
db 0Fh,084h,013h,02h,00h,00h ; je 0x5e4c2e
test dword ptr [esi + 046Ch], 04000000h
db 0Fh,085h,03h,02h,00h,00h ; jne 0x5e4c2e
mov eax, dword ptr [esi + 0FCh]
test eax, eax
db 0Fh,085h,0F5h,01h,00h,00h ; jne 0x5e4c2e
mov ecx, dword ptr [esi + 0534h]
cmp dword ptr [esi + 0538h], ecx
jne short loc_5e4abe
cmp ecx, 4
db 0Fh,08Ch,0DEh,01h,00h,00h ; jl 0x5e4c2e
fld dword ptr [esi + 0518h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_5e4a7a
fld dword ptr [esi + 0518h]
fcomp dword ptr ds:[unk_86c310]
fnstsw ax
test ah, 5
db 0Fh,08Ah,0B4h,01h,00h,00h ; jp 0x5e4c2e
loc_5e4a7a:
xor eax, eax
cmp ecx, 6
jne short loc_5e4a88
mov eax, 1
jmp short loc_5e4a92
loc_5e4a88:
cmp ecx, 7
jne short loc_5e4a92
mov eax, 2
loc_5e4a92:
push eax
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
db 0Fh,084h,087h,01h,00h,00h ; je 0x5e4c2e
test byte ptr [esi + 047Ah], 1
db 0Fh,085h,07Ah,01h,00h,00h ; jne 0x5e4c2e
push eax
mov ecx, esi
call near ptr sub_5dec10
pop esi
ret
loc_5e4abe:
test ecx, ecx
jne short loc_5e4aca
mov dword ptr [esi + 0538h], ecx
pop esi
ret
loc_5e4aca:
cmp ecx, 4
push edi
mov edi, dword ptr [esi + 04D4h]
mov dword ptr [esi + 0538h], ecx
je short loc_5e4ae6
cmp ecx, 6
je short loc_5e4ae6
cmp ecx, 7
jne short loc_5e4b3d
loc_5e4ae6:
mov ecx, dword ptr [esi + 018h]
push 010h
push ecx
call near ptr sub_4d6a70
add esp, 8
test eax, eax
je short loc_5e4b2f
loc_5e4af8:
xor ecx, ecx
mov cx, word ptr [eax + 02Eh]
mov dl, cl
shr dl, 3
test dl, 1
jne short loc_5e4b20
mov edx, ecx
shr edx, 0Ah
test dl, 1
jne short loc_5e4b20
or ecx, 4
mov dword ptr [eax + 01Ch], 0C0000000h
mov word ptr [eax + 02Eh], cx
loc_5e4b20:
push 010h
push eax
call near ptr sub_4d6ad0
add esp, 8
test eax, eax
jne short loc_5e4af8
loc_5e4b2f:
mov ecx, esi
call near ptr sub_5def20
mov ecx, esi
call near ptr sub_5e1950
loc_5e4b3d:
mov eax, dword ptr [esi + 0534h]
dec eax
cmp eax, 6
db 0Fh,087h,0E0h,00h,00h,00h ; ja 0x5e4c2d
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5e4c30]
dd offset loc_5e4c30
loc_5e4b54:
mov eax, dword ptr [esi + 018h]
push 040800000h
push 3
push edi
push eax
jmp near ptr loc_5e4c10
loc_5e4b65:
push 041800000h
push 089h
push 0
jmp near ptr loc_5e4c0c
loc_5e4b76:
mov edx, dword ptr [esi + 018h]
push 041800000h
push 08Ah
push 0
push edx
jmp near ptr loc_5e4c10
loc_5e4b8b:
mov eax, dword ptr [esi + 018h]
push 03F800000h
push 0
push edi
push eax
jmp short loc_5e4c10
loc_5e4b99:
cmp dword ptr [esi + 0530h], 9
jne short loc_5e4bab
push 040400000h
push 1
jmp short loc_5e4c0b
loc_5e4bab:
mov edx, dword ptr [esi + 018h]
push 03F800000h
push 1
push edi
push edx
jmp short loc_5e4c10
loc_5e4bb9:
push esi
call near ptr sub_5f7f10
add esp, 4
test al, al
je short loc_5e4c04
push esi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
test eax, eax
je short loc_5e4c04
push esi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
cmp dword ptr [eax + 0534h], 6
jl short loc_5e4c04
mov eax, dword ptr [esi + 018h]
push 03F800000h
push 2
push 036h
push eax
jmp short loc_5e4c10
loc_5e4c04:
push 03F800000h
push 2
loc_5e4c0b:
push edi
loc_5e4c0c:
mov ecx, dword ptr [esi + 018h]
push ecx
loc_5e4c10:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
test eax, eax
je short loc_5e4c2d
test byte ptr [esi + 047Ah], 1
jne short loc_5e4c2d
push eax
mov ecx, esi
call near ptr sub_5dec10
loc_5e4c2d:
pop edi
loc_5e4c2e:
pop esi
ret
loc_5e4c30:
dd offset loc_5e4b54
dd offset loc_5e4b65
dd offset loc_5e4b76
dd offset loc_5e4b8b
dd offset loc_5e4c2d
dd offset loc_5e4b99
dd offset loc_5e4bb9
nop
nop
nop
nop
.text ends
end
