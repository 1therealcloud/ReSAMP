.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming24GetDefaultCabDriverModelEv:near
extern random:near
public _ZN11CPopulation35FindSpecificDriverModelForCar_ToUseEi
public loc_61191c
public loc_611922
public loc_611928
public loc_61192d
public loc_611947
public loc_61194d
public loc_611953
public loc_611959
public loc_61195f
public loc_611964
public loc_611984
.text segment byte public use32 'CODE'
_ZN11CPopulation35FindSpecificDriverModelForCar_ToUseEi:
mov eax, dword ptr [esp + 4]
add eax, 0FFFFFE67h
cmp eax, 048h
db 077h,051h ; ja 0x61195f
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x611984]
dd offset loc_611984
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x611964]
dd offset loc_611964
loc_61191c:
mov eax, 017h
ret
loc_611922:
mov eax, 09Bh
ret
loc_611928:
jmp near ptr _ZN10CStreaming24GetDefaultCabDriverModelEv
loc_61192d:
push 3
push 0
call near ptr random
add esp, 8
sub eax, 0
je short loc_611947
dec eax
jne short loc_61195f
mov eax, 0F8h
ret
loc_611947:
mov eax, 0F7h
ret
loc_61194d:
mov eax, 0FFh
ret
loc_611953:
mov eax, 0108h
ret
loc_611959:
mov eax, 047h
ret
loc_61195f:
or eax, 0FFFFFFFFh
ret
nop
loc_611964:
dd offset loc_61194d
dd offset loc_611928
dd offset loc_611953
dd offset loc_611959
dd offset loc_611922
dd offset loc_61192d
dd offset loc_61191c
dd offset loc_61195f
loc_611984:
db 00h,07h,07h,07h,07h,07h,07h,07h,07h,07h,07h,01h,07h,07h,02h,07h
db 07h,07h,07h,03h,07h,07h,07h,07h,07h,07h,07h,07h,07h,01h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,04h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,05h,07h,07h,07h,07h,07h,07h,07h,07h,07h
db 07h,07h,07h,07h,07h,07h,07h,07h,06h,090h,090h,090h
.text ends
end
