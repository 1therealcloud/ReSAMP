.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK15CPedGroupPlacer14PlaceChatGroupE8ePedTypeiRK7CVectori:near
extern _ZNK15CPedGroupPlacer16PlaceRandomGroupE8ePedTypeiRK7CVectori:near
extern _ZNK15CPedGroupPlacer19PlaceFormationGroupE8ePedTypeiRK7CVectori:near
public _ZNK15CPedGroupPlacer10PlaceGroupE8ePedTypeiRK7CVectori
public loc_5fd820
public loc_5fd829
public loc_5fd832
public loc_5fd83f
public loc_5fd848
.text segment byte public use32 'CODE'
_ZNK15CPedGroupPlacer10PlaceGroupE8ePedTypeiRK7CVectori:
mov eax, dword ptr [esp + 010h]
cmp eax, 5
db 077h,026h ; ja 0x5fd83f
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5fd848]
dd offset loc_5fd848
loc_5fd820:
mov dword ptr [esp + 010h], eax
jmp near ptr _ZNK15CPedGroupPlacer19PlaceFormationGroupE8ePedTypeiRK7CVectori
loc_5fd829:
mov dword ptr [esp + 010h], eax
jmp near ptr _ZNK15CPedGroupPlacer14PlaceChatGroupE8ePedTypeiRK7CVectori
loc_5fd832:
mov dword ptr [esp + 010h], 5
jmp near ptr _ZNK15CPedGroupPlacer16PlaceRandomGroupE8ePedTypeiRK7CVectori
loc_5fd83f:
mov al, byte ptr [esp + 0Ch]
ret 010h
mov edi, edi
loc_5fd848:
dd offset loc_5fd820
dd offset loc_5fd820
dd offset loc_5fd829
dd offset loc_5fd829
dd offset loc_5fd83f
dd offset loc_5fd832
.text ends
end
