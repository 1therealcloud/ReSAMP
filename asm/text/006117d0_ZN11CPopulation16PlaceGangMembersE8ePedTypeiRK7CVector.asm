.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK15CPedGroupPlacer10PlaceGroupE8ePedTypeiRK7CVectori:near
public _ZN11CPopulation16PlaceGangMembersE8ePedTypeiRK7CVector
.text segment byte public use32 'CODE'
_ZN11CPopulation16PlaceGangMembersE8ePedTypeiRK7CVector:
push ecx
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push 5
push eax
push ecx
push edx
lea ecx, [esp + 010h]
call near ptr _ZNK15CPedGroupPlacer10PlaceGroupE8ePedTypeiRK7CVectori
pop ecx
ret
db 090h,090h,090h
.text ends
end
