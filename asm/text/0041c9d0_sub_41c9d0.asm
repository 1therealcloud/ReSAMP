.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _rand:near
public sub_41c9d0
public loc_41c9e9
public loc_41c9fa
public loc_41ca0b
public loc_41ca1c
public loc_41ca20
.text segment byte public use32 'CODE'
sub_41c9d0:
push -1
call near ptr _Z16FindPlayerWantedi
mov eax, dword ptr [eax + 02Ch]
add esp, 4
cmp eax, 6
db 077h,03Ah ; ja 0x41ca1c
db 0FFh,024h,085h,020h,0CAh,041h,00h ; jmp dword ptr [eax*4 + 0x41ca20]
loc_41c9e9:
call near ptr _rand
and al, 3
cmp al, 3
setl al
lea eax, [eax + eax*1 + 2]
ret
loc_41c9fa:
call near ptr _rand
and al, 3
cmp al, 2
setl al
lea eax, [eax + eax*1 + 2]
ret
loc_41ca0b:
call near ptr _rand
and al, 3
cmp al, 1
setl al
lea eax, [eax + eax*1 + 2]
ret
loc_41ca1c:
mov al, 4
ret
db 090h
loc_41ca20:
dd offset loc_41ca1c
db 01Ch,0CAh,041h,00h,0E9h,0C9h,041h,00h,0FAh,0C9h,041h,00h,0Bh,0CAh,041h,00h
db 0Bh,0CAh,041h,00h,0Bh,0CAh,041h,00h,090h,090h,090h,090h
.text ends
end
