.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_50cb60:near
public sub_50cca0
public loc_50ccb0
public loc_50ccc1
public loc_50ccd2
public loc_50cce3
public loc_50ccf4
public loc_50cd05
public loc_50cd13
public loc_50cd14
.text segment byte public use32 'CODE'
sub_50cca0:
mov eax, dword ptr [esp + 4]
cmp eax, 6
db 077h,06Ah ; ja 0x50cd13
db 0FFh,024h,085h,014h,0CDh,050h,00h ; jmp dword ptr [eax*4 + 0x50cd14]
loc_50ccb0:
mov eax, dword ptr [esp + 8]
add eax, 9
push eax
call near ptr sub_50cb60
add esp, 4
ret
loc_50ccc1:
mov ecx, dword ptr [esp + 8]
add ecx, 0Ch
push ecx
call near ptr sub_50cb60
add esp, 4
ret
loc_50ccd2:
mov edx, dword ptr [esp + 8]
add edx, 0Fh
push edx
call near ptr sub_50cb60
add esp, 4
ret
loc_50cce3:
mov eax, dword ptr [esp + 8]
add eax, 012h
push eax
call near ptr sub_50cb60
add esp, 4
ret
loc_50ccf4:
mov ecx, dword ptr [esp + 8]
add ecx, 015h
push ecx
call near ptr sub_50cb60
add esp, 4
ret
loc_50cd05:
mov edx, dword ptr [esp + 8]
add edx, 018h
push edx
call near ptr sub_50cb60
pop ecx
loc_50cd13:
ret
loc_50cd14:
dd offset loc_50ccb0
db 0C1h,0CCh,050h,00h,0D2h,0CCh,050h,00h,0E3h,0CCh,050h,00h,0B0h,0CCh,050h,00h
db 0F4h,0CCh,050h,00h,05h,0CDh,050h,00h
.text ends
end
